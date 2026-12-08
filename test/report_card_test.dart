import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/export/pdf_reports.dart';
import 'package:mbsa_athlete_hub/reports/report_card.dart';

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  Future<(AppDatabase, int)> seed({int groupSize = 6}) async {
    final db = memoryDb();
    final born = DateTime(DateTime.now().year - 13, 3, 1);
    final ids = <int>[];
    for (var i = 0; i < groupSize; i++) {
      ids.add(
        await db.addAthlete(
          AthletesCompanion.insert(
            firstName: 'Kid$i',
            lastName: 'Test',
            birthDate: Value(born),
          ),
        ),
      );
    }
    final ava = ids.first;
    await db.addTestResults([
      TestResultsCompanion.insert(
        athleteId: ava,
        testId: 'sprint_60yd',
        value: 7.60,
        testedOn: DateTime(2026, 6, 1),
      ),
      TestResultsCompanion.insert(
        athleteId: ava,
        testId: 'sprint_60yd',
        value: 7.45,
        testedOn: DateTime(2026, 10, 1),
      ),
      TestResultsCompanion.insert(
        athleteId: ava,
        testId: 'sprint_60yd',
        value: 7.30,
        testedOn: DateTime(2026, 12, 1),
      ),
      TestResultsCompanion.insert(
        athleteId: ava,
        testId: 'exit_velo',
        value: 72,
        testedOn: DateTime(2026, 12, 1),
      ),
      for (var i = 1; i < ids.length; i++)
        TestResultsCompanion.insert(
          athleteId: ids[i],
          testId: 'sprint_60yd',
          value: 7.4 + i / 10,
          testedOn: DateTime(2026, 12, 1),
        ),
    ]);
    return (db, ava);
  }

  test('stories compare with the last result before the period', () async {
    final (db, ava) = await seed();
    addTearDown(db.close);
    final a = (await db.allAthletes()).firstWhere((x) => x.id == ava);
    final stories = testStories(
      athlete: a,
      mine: await db.resultsForAthlete(ava),
      everyone: await db.allResults(),
      athletes: await db.allAthletes(),
      since: DateTime(2026, 11, 1),
    );
    final sprint = stories.first;
    expect(sprint.test.id, 'sprint_60yd', reason: 'headline tests first');
    expect(sprint.baseline, 7.45);
    expect(sprint.latest, 7.30);
    expect(sprint.best, 7.30);
    expect(sprint.improved, isTrue);
    expect(sprint.changeWords, '0.15 s faster');
    // Fastest of 6 in the age group.
    expect(sprint.topPercent, 20);
    expect(sprint.groupSize, 6);
    final velo = stories.firstWhere((s) => s.test.id == 'exit_velo');
    expect(velo.baseline, isNull);
    expect(velo.changeWords, 'First test');
    expect(velo.topPercent, isNull, reason: 'only one athlete has a result');

    // All time: compared with the very first result.
    final all = testStories(
      athlete: a,
      mine: await db.resultsForAthlete(ava),
      everyone: await db.allResults(),
      athletes: await db.allAthletes(),
    );
    expect(all.first.baseline, 7.60);
  });

  test('no rank in a small age group', () async {
    final (db, ava) = await seed(groupSize: 3);
    addTearDown(db.close);
    final a = (await db.allAthletes()).firstWhere((x) => x.id == ava);
    final stories = testStories(
      athlete: a,
      mine: await db.resultsForAthlete(ava),
      everyone: await db.allResults(),
      athletes: await db.allAthletes(),
    );
    expect(stories.first.topPercent, isNull);
  });

  test('player card and parent report PDFs build', () async {
    final (db, ava) = await seed();
    addTearDown(db.close);
    final a = (await db.allAthletes()).firstWhere((x) => x.id == ava);
    final stories = testStories(
      athlete: a,
      mine: await db.resultsForAthlete(ava),
      everyone: await db.allResults(),
      athletes: await db.allAthletes(),
    );
    final card = await playerCardPdf(athlete: a, stories: stories);
    final report = await parentReportPdf(
      athlete: a,
      periodLabel: 'Last 90 days',
      stories: stories,
      coachMessage: 'Great month.',
      nextSteps: const ['Bat path (skill)'],
    );
    expect(String.fromCharCodes(card.take(4)), '%PDF');
    expect(String.fromCharCodes(report.take(4)), '%PDF');
  });

  testWidgets('parent report: pick a period, add a message, get the PDF', (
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

    await tester.runAsync(
      () => db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      ),
    );
    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    await settle();
    await tester.tap(find.text('Athletes'));
    await settle();
    await tester.tap(find.text('Ava Lopez'));
    await settle();
    await tester.tap(find.byKey(const Key('parent-report')));
    await settle();
    await tester.tap(find.byKey(const Key('period-days30')));
    await tester.enterText(find.byKey(const Key('coach-message')), 'Nice!');
    await tester.tap(find.byKey(const Key('make-report')));
    await settle();
    expect(find.text('Ava progress report'), findsOneWidget);
    expect(find.text('Print or preview'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await tester.runAsync(db.close);
  });
}
