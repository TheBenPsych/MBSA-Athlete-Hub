import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/config/test_library.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/testday/test_day.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('every preset battery uses real tests', () {
    for (final b in kPresetBatteries) {
      expect(b.tests, hasLength(b.testIds.length), reason: b.name);
    }
    for (final id in kPlausibleRange.keys) {
      expect(testById(id), isNotNull, reason: id);
    }
  });

  test('typo warnings: out of range and big jumps', () {
    final sprint = testById('sprint_60yd')!;
    expect(typoWarning(sprint, 7.1), isNull);
    expect(typoWarning(sprint, 71), contains('Unusual'));
    // 7.1 -> 6.0 is a 15% drop in time: flag it.
    expect(typoWarning(sprint, 6.0, best: 7.1), contains('Big jump'));
    // Slower than their best is never a typo warning.
    expect(typoWarning(sprint, 7.6, best: 7.1), isNull);
    final velo = testById('exit_velo')!;
    expect(typoWarning(velo, 80, best: 70), isNull);
    expect(typoWarning(velo, 95, best: 70), contains('Big jump'));
  });

  test('stopwatch value is rounded to the test decimals', () {
    expect(stopwatchValue(const Duration(milliseconds: 4071), 2), '4.07');
  });

  test('custom batteries save and load from settings', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    expect(await loadCustomBatteries(db), isEmpty);
    await saveCustomBatteries(db, [
      const TestBattery(
        id: 'custom_1',
        name: 'Spring check',
        testIds: ['sprint_30yd', 'not_a_test', 'exit_velo'],
      ),
    ]);
    final list = await loadCustomBatteries(db);
    expect(list.single.name, 'Spring check');
    expect(list.single.testIds, ['sprint_30yd', 'exit_velo']);
    expect(await allBatteries(db), hasLength(kPresetBatteries.length + 1));
  });

  testWidgets('Fall Combine: enter results, confirm a typo, save all', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase(NativeDatabase.memory());

    Future<void> settle() async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
    }

    final id = (await tester.runAsync(
      () => db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      ),
    ))!;
    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    await settle();

    await tester.tap(find.text('Testing'));
    await settle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('battery-preset_fall_combine')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const Key('battery-preset_fall_combine')));
    await settle();
    expect(find.text('Ava Lopez'), findsOneWidget);

    await tester.enterText(find.byKey(Key('cell-$id-sprint_60yd')), '7.05');
    await tester.enterText(find.byKey(Key('cell-$id-exit_velo')), '850');
    await tester.pump();
    expect(find.textContaining('Unusual for Exit velocity'), findsOneWidget);

    await tester.tap(find.byKey(const Key('save-battery')));
    await settle();
    expect(find.textContaining('Check this result'), findsOneWidget);
    await tester.tap(find.byKey(const Key('save-anyway')));
    await settle();

    final results = (await tester.runAsync(db.allResults))!;
    expect(
      results.map((r) => r.testId),
      containsAll(['sprint_60yd', 'exit_velo']),
    );
    expect(results.every((r) => r.note == 'Fall Combine'), isTrue);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await tester.runAsync(db.close);
  });
}
