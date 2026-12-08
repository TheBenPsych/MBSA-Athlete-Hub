import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/today/today.dart';

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('re-tests, personal bests and who is left out', () async {
    final db = memoryDb();
    addTearDown(db.close);
    final ava = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    final sam = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Sam', lastName: 'Rivera'),
    );
    final kai = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Kai', lastName: 'Ng'),
    );
    await db.setClientStatus(kai, 'former');
    TestResultsCompanion r(int a, String t, double v, DateTime d) =>
        TestResultsCompanion.insert(
          athleteId: a,
          testId: t,
          value: v,
          testedOn: d,
        );
    await db.addTestResults([
      // Ava: 60-yd last done 8 weeks ago -> due. Height never counts.
      r(ava, 'sprint_60yd', 7.4, DateTime(2026, 10, 13)),
      r(ava, 'height', 64, DateTime(2026, 1, 1)),
      // Sam: tested 2 weeks ago -> not due; new best this week.
      r(sam, 'exit_velo', 70, DateTime(2026, 11, 24)),
      r(sam, 'exit_velo', 74, DateTime(2026, 12, 6)),
      // Kai is a former client: never due.
      r(kai, 'sprint_60yd', 7.9, DateTime(2026, 1, 1)),
    ]);
    final d = await loadToday(db, DateTime(2026, 12, 8));
    expect(d.retests.map((x) => x.athlete.firstName), ['Ava']);
    expect(d.retests.single.items.single.label, '60-yd sprint');
    expect(d.personalBests.single.athlete.firstName, 'Sam');
    expect(d.personalBests.single.previous, 70);

    // With a 12-week setting, Ava is not due yet.
    await saveRetestWeeks(db, 12);
    final d2 = await loadToday(db, DateTime(2026, 12, 8));
    expect(d2.retests, isEmpty);
    expect(await loadRetestWeeks(db), 12);
  });

  testWidgets('the app opens on Today and shows a due follow-up', (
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
      await db.addFollowUp(
        FollowUpsCompanion.insert(
          athleteId: id,
          dueOn: DateTime.now().subtract(const Duration(days: 2)),
          reason: 'Send schedule',
        ),
      );
    });
    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    await settle();
    await settle();
    expect(find.text('Follow-ups due'), findsWidgets);
    expect(find.text('Ava Lopez: Send schedule'), findsOneWidget);

    // Ticking it done clears it from Today.
    await tester.tap(find.byType(Checkbox).first);
    await settle();
    await settle();
    expect(find.text('Ava Lopez: Send schedule'), findsNothing);
    expect(find.text('All clear'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await tester.runAsync(db.close);
  });
}
