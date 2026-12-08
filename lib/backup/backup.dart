import 'dart:typed_data';

import '../data/database.dart';
import '../sync/sync_crypto.dart';
import '../sync/sync_data.dart';
import '../testday/test_day.dart';

/// Settings key for when the last backup was made (milliseconds).
const kLastBackupKey = 'last_backup_ms';

/// Days after which the Settings page reminds the coach to back up.
const kBackupReminderDays = 14;

/// Shortest backup password the app accepts.
const kMinBackupPassword = 8;

/// Builds a locked backup file of everything on this device: athletes,
/// results, screens, grades, notes, clients, programs and your test
/// batteries. Only someone with [password] can open it.
Future<Uint8List> buildBackup(
  AppDatabase db,
  String password, {
  int iterations = kDefaultKdfIterations,
}) async {
  final snapshot = await exportSnapshot(db);
  snapshot['backup'] = true;
  snapshot['settings'] = {
    'test_batteries': [
      for (final b in await loadCustomBatteries(db)) b.toJson(),
    ],
  };
  final key = await SyncKey.fromPassphrase(password, iterations: iterations);
  final bytes = await encryptSnapshot(snapshot, key);
  await db.setSetting(
    kLastBackupKey,
    DateTime.now().millisecondsSinceEpoch.toString(),
  );
  return bytes;
}

class NotABackupException implements Exception {
  const NotABackupException();
  @override
  String toString() => 'This file is not an MBSA Athlete Hub backup.';
}

class WrongBackupPasswordException implements Exception {
  const WrongBackupPasswordException();
  @override
  String toString() => 'That password does not open this backup.';
}

/// Opens a backup and merges it into this device. Nothing here is deleted:
/// new records are added and, where both have the same record, the newer
/// change is kept.
Future<MergeResult> restoreBackup(
  AppDatabase db,
  List<int> file,
  String password,
) async {
  final SyncFileHeader header;
  try {
    header = readHeader(file);
  } on NotASyncFileException {
    throw const NotABackupException();
  }
  final key = await SyncKey.fromPassphrase(
    password,
    salt: header.salt,
    iterations: header.iterations,
  );
  final Map<String, dynamic> data;
  try {
    data = await decryptSnapshot(file, key);
  } on WrongPassphraseException {
    throw const WrongBackupPasswordException();
  } on FormatException {
    throw const NotABackupException();
  }
  if (data['app'] != 'mbsa_athlete_hub') throw const NotABackupException();
  final result = await mergeSnapshot(db, data);

  // Test batteries: add any this device does not have yet.
  final settings = data['settings'];
  if (settings is Map && settings['test_batteries'] is List) {
    final mine = await loadCustomBatteries(db);
    final ids = {for (final b in mine) b.id};
    final incoming = [
      for (final raw in settings['test_batteries'] as List)
        ?TestBattery.fromJson(raw),
    ].where((b) => !ids.contains(b.id) && b.testIds.isNotEmpty);
    if (incoming.isNotEmpty) {
      await saveCustomBatteries(db, [...mine, ...incoming]);
    }
  }
  return result;
}

/// When the last backup was made on this device, or null if never.
Future<DateTime?> lastBackup(AppDatabase db) async {
  final raw = int.tryParse(await db.getSetting(kLastBackupKey) ?? '');
  return raw == null ? null : DateTime.fromMillisecondsSinceEpoch(raw);
}

/// File name like MBSA-backup-2026-12-08.mbsa
String backupFileName(DateTime now) =>
    'MBSA-backup-${now.year}-${now.month.toString().padLeft(2, '0')}-'
    '${now.day.toString().padLeft(2, '0')}.mbsa';

/// Is it time to remind the coach to make a backup?
bool backupReminderDue(DateTime? last, DateTime now) =>
    last == null || now.difference(last).inDays >= kBackupReminderDays;
