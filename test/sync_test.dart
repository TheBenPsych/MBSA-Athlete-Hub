import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/fms/fms.dart';
import 'package:mbsa_athlete_hub/sync/google_auth.dart';
import 'package:mbsa_athlete_hub/sync/sync_crypto.dart';
import 'package:mbsa_athlete_hub/sync/sync_data.dart';
import 'package:mbsa_athlete_hub/sync/sync_service.dart';
import 'package:sqlite3/sqlite3.dart';

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

const _scores = FmsScores(
  deepSquat: 2,
  hurdleStepL: 2,
  hurdleStepR: 2,
  inlineLungeL: 2,
  inlineLungeR: 2,
  shoulderMobilityL: 3,
  shoulderMobilityR: 2,
  aslrL: 2,
  aslrR: 2,
  trunkStabilityPushUp: 2,
  rotaryStabilityL: 2,
  rotaryStabilityR: 2,
);

/// Pretends to be Google Drive's hidden app folder, in memory.
class FakeDrive {
  final files = <String, Uint8List>{};
  int _next = 1;
  bool offline = false;

  late final http.Client client = MockClient((req) async {
    if (offline) throw http.ClientException('Failed host lookup');
    final path = req.url.path;
    if (path.endsWith('/about')) {
      return http.Response(
        jsonEncode({
          'user': {'emailAddress': 'coach@example.com'},
        }),
        200,
      );
    }
    if (req.method == 'GET' && path.endsWith('/drive/v3/files')) {
      return http.Response(
        jsonEncode({
          'files': [
            for (final id in files.keys) {'id': id},
          ],
        }),
        200,
      );
    }
    if (req.method == 'POST' && path.endsWith('/upload/drive/v3/files')) {
      final body = req.bodyBytes;
      // Pull the file bytes out of the multipart body.
      final start = _indexOf(body, utf8.encode('octet-stream\r\n\r\n')) + 16;
      final end = _indexOf(body, utf8.encode('\r\n--mbsa-sync-boundary--'));
      final id = 'f${_next++}';
      files[id] = Uint8List.fromList(body.sublist(start, end));
      return http.Response(jsonEncode({'id': id}), 200);
    }
    final id = req.url.pathSegments.last;
    if (req.method == 'PATCH') {
      files[id] = req.bodyBytes;
      return http.Response('{}', 200);
    }
    if (req.method == 'GET' && files.containsKey(id)) {
      return http.Response.bytes(files[id]!, 200);
    }
    if (req.method == 'DELETE') {
      files.remove(id);
      return http.Response('', 204);
    }
    return http.Response('not found', 404);
  });

  static int _indexOf(List<int> haystack, List<int> needle) {
    for (var i = 0; i <= haystack.length - needle.length; i++) {
      var ok = true;
      for (var j = 0; j < needle.length; j++) {
        if (haystack[i + j] != needle[j]) {
          ok = false;
          break;
        }
      }
      if (ok) return i;
    }
    return -1;
  }
}

class FakeAuth implements GoogleAuth {
  FakeAuth(this.drive);
  final FakeDrive drive;
  @override
  bool get configured => true;
  @override
  Future<http.Client> signIn() async => drive.client;
  @override
  Future<http.Client?> restore() async => drive.client;
  @override
  Future<void> signOut() async {}
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group('database version 3', () {
    test(
      'upgrading from version 0.2/0.3 keeps data and adds sync ids',
      () async {
        final dir = await Directory.systemTemp.createTemp('mbsa');
        final file = File('${dir.path}/v2.sqlite');
        final raw = sqlite3.open(file.path);
        raw.execute('''
        CREATE TABLE app_settings (key TEXT NOT NULL, value TEXT NOT NULL, PRIMARY KEY (key));
        CREATE TABLE athletes (id INTEGER PRIMARY KEY AUTOINCREMENT, first_name TEXT NOT NULL,
          last_name TEXT NOT NULL, birth_date INTEGER NULL, sport_id TEXT NOT NULL DEFAULT 'baseball',
          positions TEXT NOT NULL DEFAULT '', bats TEXT NULL, throws TEXT NULL,
          team TEXT NOT NULL DEFAULT '', school TEXT NOT NULL DEFAULT '', phone TEXT NOT NULL DEFAULT '',
          email TEXT NOT NULL DEFAULT '', guardian_name TEXT NOT NULL DEFAULT '',
          guardian_phone TEXT NOT NULL DEFAULT '', guardian_email TEXT NOT NULL DEFAULT '',
          notes TEXT NOT NULL DEFAULT '', archived INTEGER NOT NULL DEFAULT 0,
          created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)));
        CREATE TABLE test_results (id INTEGER PRIMARY KEY AUTOINCREMENT,
          athlete_id INTEGER NOT NULL REFERENCES athletes (id) ON DELETE CASCADE,
          test_id TEXT NOT NULL, value REAL NOT NULL, tested_on INTEGER NOT NULL,
          note TEXT NOT NULL DEFAULT '');
        CREATE TABLE fms_screens (id INTEGER PRIMARY KEY AUTOINCREMENT,
          athlete_id INTEGER NOT NULL REFERENCES athletes (id) ON DELETE CASCADE,
          screened_on INTEGER NOT NULL, deep_squat INTEGER NOT NULL, hurdle_step_l INTEGER NOT NULL,
          hurdle_step_r INTEGER NOT NULL, inline_lunge_l INTEGER NOT NULL, inline_lunge_r INTEGER NOT NULL,
          shoulder_mobility_l INTEGER NOT NULL, shoulder_mobility_r INTEGER NOT NULL,
          aslr_l INTEGER NOT NULL, aslr_r INTEGER NOT NULL, trunk_stability_push_up INTEGER NOT NULL,
          rotary_stability_l INTEGER NOT NULL, rotary_stability_r INTEGER NOT NULL,
          shoulder_clearing_pain INTEGER NOT NULL DEFAULT 0, extension_clearing_pain INTEGER NOT NULL DEFAULT 0,
          flexion_clearing_pain INTEGER NOT NULL DEFAULT 0, notes TEXT NOT NULL DEFAULT '');
        INSERT INTO athletes (first_name, last_name) VALUES ('Ava', 'Lopez'), ('Sam', 'Rivera');
        INSERT INTO test_results (athlete_id, test_id, value, tested_on) VALUES (1, 'sprint_30yd', 4.1, 1765000000);
        PRAGMA user_version = 2;
      ''');
        raw.close();

        final db = AppDatabase(NativeDatabase(file));
        final athletes = await db.select(db.athletes).get();
        expect(athletes.map((a) => a.firstName), ['Ava', 'Sam']);
        expect(athletes.map((a) => a.syncId).toSet(), hasLength(2));
        expect(athletes.first.syncId, hasLength(32));
        expect(athletes.first.deleted, isFalse);
        final results = await db.select(db.testResults).get();
        expect(results.single.value, 4.1);
        expect(results.single.syncId, hasLength(32));
        // New records still get their own ids.
        final id = await db.addAthlete(
          AthletesCompanion.insert(firstName: 'Kai', lastName: 'Ng'),
        );
        final kai = await db.watchAthlete(id).first;
        expect(kai!.syncId, isNot(athletes.first.syncId));
        await db.close();
        await dir.delete(recursive: true);
      },
    );

    test('deleting a result hides it but keeps it for sync', () async {
      final db = memoryDb();
      final id = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.addTestResults([
        TestResultsCompanion.insert(
          athleteId: id,
          testId: 'sprint_30yd',
          value: 4.2,
          testedOn: DateTime(2026, 12, 1),
        ),
      ]);
      final r = (await db.watchResultsForAthlete(id).first).single;
      await db.deleteTestResult(r.id);
      expect(await db.watchResultsForAthlete(id).first, isEmpty);
      expect(await db.resultsForTest('sprint_30yd'), isEmpty);
      final kept = await db.select(db.testResults).getSingle();
      expect(kept.deleted, isTrue);
      expect(kept.changedAt, greaterThanOrEqualTo(r.changedAt));
      await db.close();
    });
  });

  group('merging two devices', () {
    test(
      'new records, newer edits and deletes reach the other device',
      () async {
        final pc = memoryDb();
        final phone = memoryDb();

        final ava = await pc.addAthlete(
          AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
        );
        await pc.addTestResults([
          TestResultsCompanion.insert(
            athleteId: ava,
            testId: 'sprint_30yd',
            value: 4.2,
            testedOn: DateTime(2026, 12, 1),
          ),
        ]);
        await pc.addFmsScreen(
          fmsCompanion(
            athleteId: ava,
            screenedOn: DateTime(2026, 12, 2),
            s: _scores,
          ),
        );
        // The phone has its own athlete already.
        await phone.addAthlete(
          AthletesCompanion.insert(firstName: 'Sam', lastName: 'Rivera'),
        );

        var res = await mergeSnapshot(phone, await exportSnapshot(pc));
        expect(res.added, 3);
        final phoneAthletes = await phone.activeAthletes();
        expect(phoneAthletes.map((a) => a.firstName), ['Ava', 'Sam']);
        final phoneAva = phoneAthletes.firstWhere((a) => a.firstName == 'Ava');
        expect(
          (await phone.watchResultsForAthlete(phoneAva.id).first).single.value,
          4.2,
        );
        expect(await phone.watchFmsForAthlete(phoneAva.id).first, hasLength(1));

        // Edit on the phone later, then delete the result there.
        await Future<void>.delayed(const Duration(milliseconds: 5));
        await phone.updateAthlete(
          phoneAva.id,
          const AthletesCompanion(team: Value('14U Gold')),
        );
        final phoneResult =
            (await phone.watchResultsForAthlete(phoneAva.id).first).single;
        await phone.deleteTestResult(phoneResult.id);

        res = await mergeSnapshot(pc, await exportSnapshot(phone));
        expect(res.added, 1); // Sam
        expect(res.updated, 2); // Ava's team, the deleted result
        final pcAva = await pc.watchAthlete(ava).first;
        expect(pcAva!.team, '14U Gold');
        expect(await pc.watchResultsForAthlete(ava).first, isEmpty);
        expect(
          (await pc.activeAthletes()).map((a) => a.firstName),
          containsAll(['Ava', 'Sam']),
        );

        // Merging the same data again changes nothing.
        res = await mergeSnapshot(pc, await exportSnapshot(phone));
        expect(res.changed, 0);
        await pc.close();
        await phone.close();
      },
    );

    test('a newer change on this device is not overwritten', () async {
      final a = memoryDb();
      final b = memoryDb();
      final id = await a.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      final old = await exportSnapshot(a);
      await mergeSnapshot(b, old);
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await a.updateAthlete(id, const AthletesCompanion(notes: Value('newer')));
      final res = await mergeSnapshot(a, old);
      expect(res.changed, 0);
      expect((await a.watchAthlete(id).first)!.notes, 'newer');
      await a.close();
      await b.close();
    });

    test('data from a newer app version is refused', () async {
      final db = memoryDb();
      expect(
        () => mergeSnapshot(db, {'format': kSnapshotFormat + 1}),
        throwsA(isA<FormatException>()),
      );
      await db.close();
    });
  });

  group('encryption', () {
    test('locks and unlocks with the same passphrase only', () async {
      final key = await SyncKey.fromPassphrase(
        'pitch-count-42',
        iterations: 1000,
      );
      final file = await encryptSnapshot({'hello': 'coach'}, key);
      expect(utf8.decode(file, allowMalformed: true), isNot(contains('coach')));
      expect(await decryptSnapshot(file, key), {'hello': 'coach'});

      final header = readHeader(file);
      final again = await SyncKey.fromPassphrase(
        'pitch-count-42',
        salt: header.salt,
        iterations: header.iterations,
      );
      expect(await decryptSnapshot(file, again), {'hello': 'coach'});

      final wrong = await SyncKey.fromPassphrase(
        'wrong-passphrase',
        salt: header.salt,
        iterations: header.iterations,
      );
      expect(
        () => decryptSnapshot(file, wrong),
        throwsA(isA<WrongPassphraseException>()),
      );
      expect(SyncKey.decode(key.encode())!.sameSaltAs(header), isTrue);
    });

    test('rejects files that are not ours', () {
      expect(
        () => readHeader(utf8.encode('hello')),
        throwsA(isA<NotASyncFileException>()),
      );
    });
  });

  group('sync service with a pretend Google Drive', () {
    test('computer and phone end up with the same data', () async {
      final drive = FakeDrive();
      final pc = memoryDb();
      final phone = memoryDb();
      await pc.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await phone.addAthlete(
        AthletesCompanion.insert(firstName: 'Sam', lastName: 'Rivera'),
      );

      final pcSync = SyncService(
        pc,
        auth: FakeAuth(drive),
        onlineChanges: const Stream.empty(),
      );
      expect(await pcSync.beginSetup(), SetupFound.nothing);
      expect(pcSync.email, 'coach@example.com');
      await pcSync.finishSetup('pitch-count-42');
      expect(pcSync.state, SyncState.idle, reason: pcSync.message);
      expect(drive.files, hasLength(1));

      final phoneSync = SyncService(
        phone,
        auth: FakeAuth(drive),
        onlineChanges: const Stream.empty(),
      );
      expect(await phoneSync.beginSetup(), SetupFound.existingData);
      await expectLater(
        phoneSync.finishSetup('not-the-passphrase'),
        throwsA(isA<WrongPassphraseException>()),
      );
      await phoneSync.finishSetup('pitch-count-42');
      expect(phoneSync.state, SyncState.idle, reason: phoneSync.message);
      expect(phoneSync.lastResult!.added, 1);
      expect((await phone.activeAthletes()).map((a) => a.firstName).toSet(), {
        'Ava',
        'Sam',
      });

      await pcSync.syncNow();
      expect((await pc.activeAthletes()).map((a) => a.firstName).toSet(), {
        'Ava',
        'Sam',
      });
      expect(drive.files, hasLength(1));

      // Settings survive a restart.
      final reopened = SyncService(pc, auth: FakeAuth(drive));
      await reopened.load();
      expect(reopened.state, SyncState.idle);
      expect(reopened.lastSync, isNotNull);

      await pcSync.turnOff(deleteCloudCopy: true);
      expect(pcSync.state, SyncState.off);
      expect(drive.files, isEmpty);
      expect(await pc.activeAthletes(), hasLength(2)); // local data kept

      pcSync.dispose();
      phoneSync.dispose();
      reopened.dispose();
      await pc.close();
      await phone.close();
    });

    test('changes made offline upload when the internet comes back', () async {
      final drive = FakeDrive();
      final phone = memoryDb();
      final online = StreamController<bool>();
      final sync = SyncService(
        phone,
        auth: FakeAuth(drive),
        onlineChanges: online.stream,
      );
      await sync.beginSetup();
      await sync.finishSetup('pitch-count-42');
      expect(sync.state, SyncState.idle);

      // At the field with no signal: the coach adds an athlete.
      drive.offline = true;
      await phone.addAthlete(
        AthletesCompanion.insert(firstName: 'Kai', lastName: 'Ng'),
      );
      await sync.syncNow(quiet: true);
      expect(sync.state, SyncState.error);
      expect(sync.pending, isTrue);
      expect(sync.message, contains('back online'));

      // Signal returns: the phone notices and uploads by itself.
      drive.offline = false;
      online.add(true);
      for (var i = 0; i < 50 && sync.pending; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      expect(sync.pending, isFalse);
      expect(sync.state, SyncState.idle);

      final pc = memoryDb();
      final pcSync = SyncService(
        pc,
        auth: FakeAuth(drive),
        onlineChanges: const Stream.empty(),
      );
      await pcSync.beginSetup();
      await pcSync.finishSetup('pitch-count-42');
      expect((await pc.activeAthletes()).single.firstName, 'Kai');

      sync.dispose();
      pcSync.dispose();
      await online.close();
      await phone.close();
      await pc.close();
    });
  });
}
