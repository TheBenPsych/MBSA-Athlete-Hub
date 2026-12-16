import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart' show TableUpdateQuery;
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../data/database.dart';
import 'drive_store.dart';
import 'google_auth.dart';
import 'sync_crypto.dart';
import 'sync_data.dart';

/// Settings keys (saved on this device only).
const kSyncOnKey = 'sync_on'; // 'on' when sync is set up
const kSyncKeyKey = 'sync_key'; // key made from the passphrase
const kSyncEmailKey = 'sync_email';
const kSyncLastKey = 'sync_last'; // ISO date-time of last good sync
const kSyncHighWaterKey = 'sync_high_water'; // newest changedAt synced

enum SyncState {
  /// Sync is not set up on this device.
  off,

  /// Set up and nothing is happening.
  idle,

  /// Copying data right now.
  syncing,

  /// The passphrase was changed on the other device; type the new one.
  needsPassphrase,

  /// Google sign-in expired or was removed; sign in again.
  needsSignIn,

  /// The last try failed (for example no internet). Will try again.
  error,
}

/// What the first sign-in found in Google Drive.
enum SetupFound { nothing, existingData }

/// Keeps this device's data and the encrypted copy in the coach's Google
/// Drive the same. Everything is merged record by record: the newest change
/// wins, and records only on one side are copied to the other.
class SyncService extends ChangeNotifier {
  SyncService(this.db, {GoogleAuth? auth, this.onlineChanges})
    : auth = auth ?? GoogleAuth.forPlatform(db);

  final AppDatabase db;
  final GoogleAuth auth;

  /// True/false as the internet connection comes and goes. Defaults to the
  /// phone's or computer's own network status.
  Stream<bool>? onlineChanges;
  StreamSubscription<bool>? _online;
  Timer? _retry;
  int _failures = 0;

  /// Waits between tries after a failed sync (for example no internet).
  static const retryDelays = [
    Duration(minutes: 1),
    Duration(minutes: 2),
    Duration(minutes: 5),
    Duration(minutes: 15),
  ];

  /// True when this device has changes that have not reached Google Drive.
  bool pending = false;

  SyncState state = SyncState.off;
  String? email;
  DateTime? lastSync;
  String? message;
  MergeResult? lastResult;

  http.Client? _client;
  SyncKey? _key;
  StreamSubscription<void>? _changes;
  Timer? _debounce;

  bool get isOn => state != SyncState.off;
  bool get configured => auth.configured;

  /// Loads saved settings. Call once when the app opens.
  Future<void> load() async {
    final on = await db.getSetting(kSyncOnKey) == 'on';
    _key = SyncKey.decode(await db.getSetting(kSyncKeyKey));
    email = await db.getSetting(kSyncEmailKey);
    final last = await db.getSetting(kSyncLastKey);
    lastSync = last == null ? null : DateTime.tryParse(last);
    state = on && _key != null ? SyncState.idle : SyncState.off;
    notifyListeners();
  }

  /// Syncs when the app opens and a short while after each change.
  Future<void> startAutoSync() async {
    await load();
    if (!isOn) return;
    _watchChanges();
    unawaited(syncNow(quiet: true));
  }

  void _watchChanges() {
    // When the internet comes back, upload anything saved while offline.
    _online ??=
        (onlineChanges ??= Connectivity().onConnectivityChanged.map(
          (r) => r.any((c) => c != ConnectivityResult.none),
        )).listen((online) {
          if (online && isOn && (pending || state == SyncState.error)) {
            unawaited(syncNow(quiet: true));
          }
        });
    _changes ??= db
        .tableUpdates(
          TableUpdateQuery.onAllTables([
            db.athletes,
            db.testResults,
            db.fmsScreens,
            db.injuries,
            db.coachNotes,
            db.skillGrades,
            db.clientContacts,
            db.followUps,
            db.contactLogs,
            db.assignedPrograms,
            db.goals,
            db.athletePhotos,
          ]),
        )
        .listen((_) {
          _debounce?.cancel();
          _debounce = Timer(const Duration(seconds: 20), () async {
            if (await _hasLocalChanges()) {
              pending = true;
              notifyListeners();
              unawaited(syncNow(quiet: true));
            }
          });
        });
  }

  Future<bool> _hasLocalChanges() async {
    final high = int.tryParse(await db.getSetting(kSyncHighWaterKey) ?? '');
    if (high == null) return true;
    return await _newestChange() > high;
  }

  Future<int> _newestChange() async {
    final row = await db
        .customSelect(
          'SELECT MAX(m) AS m FROM ('
          'SELECT MAX(changed_at) AS m FROM athletes UNION ALL '
          'SELECT MAX(changed_at) FROM test_results UNION ALL '
          'SELECT MAX(changed_at) FROM fms_screens UNION ALL '
          'SELECT MAX(changed_at) FROM injuries UNION ALL '
          'SELECT MAX(changed_at) FROM coach_notes UNION ALL '
          'SELECT MAX(changed_at) FROM skill_grades UNION ALL '
          'SELECT MAX(changed_at) FROM client_contacts UNION ALL '
          'SELECT MAX(changed_at) FROM follow_ups UNION ALL '
          'SELECT MAX(changed_at) FROM contact_logs UNION ALL '
          'SELECT MAX(changed_at) FROM assigned_programs UNION ALL '
          'SELECT MAX(changed_at) FROM goals UNION ALL '
          'SELECT MAX(changed_at) FROM athlete_photos)',
        )
        .getSingle();
    return row.read<int?>('m') ?? 0;
  }

  // ---------------- First-time setup ----------------

  /// Step 1: sign in to Google and look for data from the other device.
  Future<SetupFound> beginSetup() async {
    _client = await auth.signIn();
    final drive = DriveStore(_client!);
    email = await drive.accountEmail();
    final fileId = await drive.findFile();
    notifyListeners();
    return fileId == null ? SetupFound.nothing : SetupFound.existingData;
  }

  /// Step 2: the passphrase. For a first device it makes a new key; for a
  /// second device it must match the one used on the first device.
  /// Throws [WrongPassphraseException] if it does not match.
  Future<void> finishSetup(String passphrase, {bool startFresh = false}) async {
    final drive = DriveStore(_client!);
    final fileId = await drive.findFile();
    SyncKey key;
    if (fileId != null && !startFresh) {
      final bytes = await drive.download(fileId);
      final header = readHeader(bytes);
      key = await SyncKey.fromPassphrase(
        passphrase,
        salt: header.salt,
        iterations: header.iterations,
      );
      await decryptSnapshot(bytes, key); // checks the passphrase
    } else {
      key = await SyncKey.fromPassphrase(passphrase);
    }
    _key = key;
    await db.setSetting(kSyncKeyKey, key.encode());
    await db.setSetting(kSyncEmailKey, email ?? '');
    await db.setSetting(kSyncOnKey, 'on');
    state = SyncState.idle;
    _watchChanges();
    notifyListeners();
    await syncNow(overwriteCloud: startFresh);
  }

  /// The passphrase was changed on the other device: unlock with the new one.
  Future<void> unlock(String passphrase) async {
    final client = _client ?? await auth.restore();
    if (client == null) {
      state = SyncState.needsSignIn;
      notifyListeners();
      return;
    }
    _client = client;
    final drive = DriveStore(client);
    final fileId = await drive.findFile();
    if (fileId == null) return syncNow();
    final bytes = await drive.download(fileId);
    final header = readHeader(bytes);
    final key = await SyncKey.fromPassphrase(
      passphrase,
      salt: header.salt,
      iterations: header.iterations,
    );
    await decryptSnapshot(bytes, key);
    _key = key;
    await db.setSetting(kSyncKeyKey, key.encode());
    await syncNow();
  }

  /// Signs in again after Google sign-in expired.
  Future<void> signInAgain() async {
    _client = await auth.signIn();
    email = await DriveStore(_client!).accountEmail();
    await db.setSetting(kSyncEmailKey, email ?? '');
    await syncNow();
  }

  // ---------------- Syncing ----------------

  /// Downloads the other device's changes, merges them, and uploads the
  /// combined data. With [quiet], problems are shown only on the Sync card.
  Future<void> syncNow({
    bool quiet = false,
    bool overwriteCloud = false,
  }) async {
    if (state == SyncState.syncing || _key == null) return;
    _retry?.cancel();
    state = SyncState.syncing;
    message = null;
    notifyListeners();
    try {
      final client = _client ??= await auth.restore();
      if (client == null) {
        state = SyncState.needsSignIn;
        message = 'Sign in to Google again to keep syncing.';
        notifyListeners();
        return;
      }
      final drive = DriveStore(client);
      var fileId = await drive.findFile();
      MergeResult result = const MergeResult();
      if (fileId != null && !overwriteCloud) {
        final bytes = await drive.download(fileId);
        final header = readHeader(bytes);
        if (!_key!.sameSaltAs(header)) {
          state = SyncState.needsPassphrase;
          message =
              'The sync passphrase was changed on another device. '
              'Type the new one to keep syncing.';
          notifyListeners();
          return;
        }
        result = await mergeSnapshot(db, await decryptSnapshot(bytes, _key!));
      }
      final snapshot = await exportSnapshot(db);
      final locked = await encryptSnapshot(snapshot, _key!);
      fileId = await drive.upload(locked, fileId: fileId);

      lastSync = DateTime.now();
      lastResult = result;
      await db.setSetting(kSyncLastKey, lastSync!.toIso8601String());
      await db.setSetting(kSyncHighWaterKey, '${await _newestChange()}');
      state = SyncState.idle;
      pending = false;
      _failures = 0;
    } on WrongPassphraseException {
      state = SyncState.needsPassphrase;
      message = 'The sync passphrase no longer matches. Type it again.';
    } on DriveException catch (e) {
      if (e.statusCode == 401 || e.statusCode == 403) {
        _client = null;
        state = SyncState.needsSignIn;
      } else {
        state = SyncState.error;
      }
      message = e.message;
    } on NotASyncFileException catch (e) {
      state = SyncState.error;
      message = e.toString();
    } on FormatException catch (e) {
      state = SyncState.error;
      message = e.message;
    } catch (e) {
      state = SyncState.error;
      message = _friendly(e);
    }
    if (state == SyncState.error) {
      pending = await _hasLocalChanges();
      _scheduleRetry();
    }
    notifyListeners();
  }

  /// After a failed sync, tries again by itself: 1, 2, 5, then every 15
  /// minutes, and straight away when the internet comes back.
  void _scheduleRetry() {
    _retry?.cancel();
    final wait = retryDelays[_failures.clamp(0, retryDelays.length - 1)];
    _failures++;
    _retry = Timer(wait, () {
      if (isOn) unawaited(syncNow(quiet: true));
    });
  }

  static String _friendly(Object e) {
    final s = e.toString();
    if (s.contains('SocketException') ||
        s.contains('ClientException') ||
        s.contains('Failed host lookup')) {
      return 'No internet right now. Your changes are saved on this device '
          'and will upload to Google Drive by themselves when you are back '
          'online.';
    }
    if (e is SignInCancelled) return e.toString();
    return 'Sync did not finish: $s';
  }

  /// Turns sync off on this device. Data on this device is kept.
  /// With [deleteCloudCopy], the encrypted copy in Google Drive is removed.
  Future<void> turnOff({bool deleteCloudCopy = false}) async {
    if (deleteCloudCopy) {
      final client = _client ?? await auth.restore();
      if (client != null) {
        final drive = DriveStore(client);
        final id = await drive.findFile();
        if (id != null) await drive.delete(id);
      }
    }
    await auth.signOut();
    _client = null;
    _key = null;
    await _changes?.cancel();
    _changes = null;
    await _online?.cancel();
    _online = null;
    _debounce?.cancel();
    _retry?.cancel();
    pending = false;
    for (final k in [kSyncOnKey, kSyncKeyKey, kSyncEmailKey, kSyncLastKey]) {
      await db.setSetting(k, '');
    }
    await db.setSetting(kSyncHighWaterKey, '');
    email = null;
    lastSync = null;
    message = null;
    state = SyncState.off;
    notifyListeners();
  }

  @override
  void dispose() {
    _changes?.cancel();
    _online?.cancel();
    _debounce?.cancel();
    _retry?.cancel();
    super.dispose();
  }
}
