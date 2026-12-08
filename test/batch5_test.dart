import 'dart:io';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/backup/backup.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/fms/fms.dart';
import 'package:mbsa_athlete_hub/programs/programs.dart';
import 'package:mbsa_athlete_hub/testday/test_day.dart';
import 'package:sqlite3/sqlite3.dart';

import 'batch2_test.dart' show dropVersion7;

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

const scores = FmsScores(
  deepSquat: 2,
  hurdleStepL: 2,
  hurdleStepR: 2,
  inlineLungeL: 2,
  inlineLungeR: 2,
  shoulderMobilityL: 1,
  shoulderMobilityR: 2,
  aslrL: 2,
  aslrR: 2,
  trunkStabilityPushUp: 3,
  rotaryStabilityL: 2,
  rotaryStabilityR: 2,
);

AssignedProgram prog({
  required DateTime started,
  int done = 0,
  DateTime? finished,
}) => AssignedProgram(
  id: 1,
  athleteId: 1,
  kind: 'fms',
  sourceRef: 'x',
  title: 'FMS corrective program',
  startedOn: started,
  weeks: 4,
  sessionsPerWeek: 3,
  sessionsDone: done,
  finishedOn: finished,
  coachDrills: '',
  notes: '',
  syncId: 's',
  changedAt: 0,
  deleted: false,
);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group('backup', () {
    test('a backup restores everything into an empty device', () async {
      final pc = memoryDb();
      final fresh = memoryDb();
      addTearDown(pc.close);
      addTearDown(fresh.close);
      final id = await pc.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await pc.addFmsScreen(
        fmsCompanion(
          athleteId: id,
          screenedOn: DateTime(2026, 12, 2),
          s: scores,
        ),
      );
      await pc.addFollowUp(
        FollowUpsCompanion.insert(
          athleteId: id,
          dueOn: DateTime(2026, 12, 9),
          reason: 'Call',
        ),
      );
      await pc.addProgram(
        AssignedProgramsCompanion.insert(
          athleteId: id,
          kind: 'fms',
          sourceRef: 'abc',
          title: 'FMS corrective program',
          startedOn: DateTime(2026, 12, 2),
          sessionsDone: const Value(4),
        ),
      );
      await saveCustomBatteries(pc, [
        const TestBattery(
          id: 'custom_1',
          name: 'Spring check',
          testIds: ['sprint_30yd'],
        ),
      ]);
      expect(await lastBackup(pc), isNull);

      final file = await buildBackup(pc, 'correct horse', iterations: 1000);
      expect(await lastBackup(pc), isNotNull);
      // The athlete's name is not readable in the file.
      expect(String.fromCharCodes(file), isNot(contains('Lopez')));

      final r = await restoreBackup(fresh, file, 'correct horse');
      expect(r.added, greaterThanOrEqualTo(4));
      expect((await fresh.allAthletes()).single.lastName, 'Lopez');
      expect(await fresh.allFmsScreens(), hasLength(1));
      expect(await fresh.allFollowUps(), hasLength(1));
      expect((await fresh.allPrograms()).single.sessionsDone, 4);
      expect((await loadCustomBatteries(fresh)).single.name, 'Spring check');

      // Restoring again changes nothing.
      final again = await restoreBackup(fresh, file, 'correct horse');
      expect(again.changed, 0);
      expect(await loadCustomBatteries(fresh), hasLength(1));
    });

    test('wrong password and other files are refused', () async {
      final db = memoryDb();
      addTearDown(db.close);
      final file = await buildBackup(db, 'correct horse', iterations: 1000);
      expect(
        () => restoreBackup(db, file, 'wrong horse'),
        throwsA(isA<WrongBackupPasswordException>()),
      );
      expect(
        () => restoreBackup(db, 'hello'.codeUnits, 'x'),
        throwsA(isA<NotABackupException>()),
      );
    });

    test('reminder after two weeks without a backup', () {
      final now = DateTime(2026, 12, 20);
      expect(backupReminderDue(null, now), isTrue);
      expect(backupReminderDue(DateTime(2026, 12, 10), now), isFalse);
      expect(backupReminderDue(DateTime(2026, 12, 6), now), isTrue);
      expect(
        backupFileName(DateTime(2026, 1, 5)),
        'MBSA-backup-2026-01-05.mbsa',
      );
    });
  });

  group('programs', () {
    test('progress: week, sessions and when to re-check', () {
      final today = DateTime(2026, 12, 15);
      var p = programProgress(
        prog(started: DateTime(2026, 12, 1), done: 5),
        today,
      );
      expect(p.week, 3);
      expect(p.total, 12);
      expect(p.fraction, closeTo(5 / 12, 1e-9));
      expect(p.recheckDue, isFalse);
      p = programProgress(
        prog(started: DateTime(2026, 12, 1), done: 12),
        today,
      );
      expect(p.recheckDue, isTrue);
      p = programProgress(prog(started: DateTime(2026, 11, 1)), today);
      expect(p.week, 4);
      expect(p.recheckDue, isTrue, reason: 'four weeks are over');
      p = programProgress(
        prog(started: DateTime(2026, 11, 1), finished: DateTime(2026, 12, 1)),
        today,
      );
      expect(p.recheckDue, isFalse);
      expect(coachDrillLines('Tee work\n\n  Band pulls  \n'), [
        'Tee work',
        'Band pulls',
      ]);
    });

    test('upgrading from version 6 adds the programs table', () async {
      final dir = await Directory.systemTemp.createTemp('mbsa');
      final file = File('${dir.path}/v6.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.close();
      final raw = sqlite3.open(file.path);
      dropVersion7(raw);
      raw.execute('PRAGMA user_version = 6;');
      raw.close();
      db = AppDatabase(NativeDatabase(file));
      final a = (await db.allAthletes()).single;
      await db.addProgram(
        AssignedProgramsCompanion.insert(
          athleteId: a.id,
          kind: 'skill',
          sourceRef: 's1',
          title: 'Skill development program',
          startedOn: DateTime(2026, 12, 8),
        ),
      );
      expect(await db.allPrograms(), hasLength(1));
      await db.close();
      await dir.delete(recursive: true);
    });

    testWidgets('start a program from the Programs tab and log a session', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(420, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final db = memoryDb();

      Future<void> settle() async {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 100)),
        );
        await tester.pumpAndSettle();
      }

      await tester.runAsync(() async {
        final id = await db.addAthlete(
          AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
        );
        await db.addFmsScreen(
          fmsCompanion(
            athleteId: id,
            screenedOn: DateTime(2026, 12, 2),
            s: scores,
          ),
        );
      });
      await tester.pumpWidget(MbsaAthleteHubApp(db: db));
      await settle();

      await tester.tap(find.text('Programs'));
      await settle();
      expect(find.text('No programs running'), findsOneWidget);
      await tester.tap(find.text('Start a program').last);
      await settle();
      await tester.tap(find.text('Ava Lopez').last);
      await settle();
      await tester.tap(find.byKey(const Key('start-fms')));
      await settle();
      await tester.tap(find.byKey(const Key('session-plus')));
      await settle();
      expect(
        tester.widget<Text>(find.byKey(const Key('sessions-done'))).data,
        '1',
      );
      await tester.enterText(find.byKey(const Key('coach-drills')), 'Tee work');
      await tester.pump();
      await tester.ensureVisible(find.byKey(const Key('save-program-text')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('save-program-text')));
      await settle();
      final p = (await tester.runAsync(db.allPrograms))!.single;
      expect(p.sessionsDone, 1);
      expect(p.coachDrills, 'Tee work');

      await tester.pageBack();
      await settle();
      expect(find.text('1/12 sessions'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(Duration.zero);
      await tester.runAsync(db.close);
    });
  });
}
