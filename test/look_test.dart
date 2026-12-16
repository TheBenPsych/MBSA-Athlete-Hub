import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/progress/rank.dart';
import 'package:mbsa_athlete_hub/sync/sync_data.dart';
import 'package:mbsa_athlete_hub/widgets/pb_celebration.dart';
import 'package:sqlite3/sqlite3.dart';

import 'batch2_test.dart' show dropVersion8;

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group('goals', () {
    test('set, change and remove a goal', () async {
      final db = memoryDb();
      final ava = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.setGoal(ava, 'exit_velo', 85);
      var goals = await db.watchGoalsForAthlete(ava).first;
      expect(goals['exit_velo']!.target, 85);

      await db.setGoal(ava, 'exit_velo', 88);
      goals = await db.watchGoalsForAthlete(ava).first;
      expect(goals['exit_velo']!.target, 88);
      expect(await db.allGoals(), hasLength(1));

      await db.clearGoal(ava, 'exit_velo');
      expect(await db.watchGoalsForAthlete(ava).first, isEmpty);
      await db.close();
    });

    test('goals sync to another device', () async {
      final pc = memoryDb();
      final phone = memoryDb();
      final ava = await pc.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await pc.setGoal(ava, 'sprint_30yd', 4.0);
      await mergeSnapshot(phone, await exportSnapshot(pc));
      final a = (await phone.allAthletes()).single;
      expect(
        (await phone.watchGoalsForAthlete(a.id).first)['sprint_30yd']!.target,
        4.0,
      );

      // A removed goal goes away on the other device too.
      await pc.clearGoal(ava, 'sprint_30yd');
      await mergeSnapshot(phone, await exportSnapshot(pc));
      expect(await phone.watchGoalsForAthlete(a.id).first, isEmpty);
      await pc.close();
      await phone.close();
    });

    test('upgrading from version 7 keeps athletes and adds goals', () async {
      final dir = await Directory.systemTemp.createTemp('mbsa');
      final file = File('${dir.path}/v7.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.close();
      final raw = sqlite3.open(file.path);
      dropVersion8(raw);
      raw.execute('PRAGMA user_version = 7;');
      raw.close();
      db = AppDatabase(NativeDatabase(file));
      final a = (await db.allAthletes()).single;
      expect(a.firstName, 'Ava');
      await db.setGoal(a.id, 'exit_velo', 85);
      expect(await db.allGoals(), hasLength(1));
      await db.close();
      await dir.delete(recursive: true);
    });
  });

  test('rank tiers split in thirds with words', () {
    expect(rankTier(10), RankTier.top);
    expect(rankTier(33), RankTier.top);
    expect(rankTier(50), RankTier.middle);
    expect(rankTier(90), RankTier.lower);
    expect(rankWords(20, '15U'), 'Top 20% · 15U');
    expect(rankWords(60, '15U'), 'Middle · 15U');
    expect(rankWords(90, '15U'), 'Lower third · 15U');
  });

  testWidgets('personal-best celebration shows and goes away', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => celebratePersonalBests(context, [
                  (athlete: 'Ava Lopez', test: 'Exit velo', value: '82.4 mph'),
                ]),
                child: const Text('Save'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Save'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('New personal best!'), findsOneWidget);
    expect(find.text('82.4 mph'), findsOneWidget);
    await tester.pump(kPbCelebrationTime);
    await tester.pump();
    expect(find.byKey(const Key('pb-celebration')), findsNothing);
  });
}
