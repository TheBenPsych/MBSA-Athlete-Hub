import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/data/app_scope.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/screens/testing/fms_entry_screen.dart';
import 'package:mbsa_athlete_hub/security/pin_service.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  // Remove the app so database streams close cleanly before the test ends.
  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
  }

  testWidgets('phone layout shows bottom tabs and switches screens', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));

    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );

    await tester.pump();
    expect(find.byType(NavigationBar), findsOneWidget);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
    // The app opens on Today.
    expect(find.text('All clear'), findsOneWidget);
    await tester.tap(find.text('Athletes'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
    expect(find.text('No athletes yet'), findsOneWidget);

    await tester.tap(find.text('Programs'));
    await tester.pumpAndSettle();
    expect(find.text('No programs running'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('desktop layout shows side menu', (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));

    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );

    await tester.pump();
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('MBSA'), findsOneWidget);
    await finish(tester);
  });
  testWidgets('wide desktop menu shows the app name', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));

    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );

    await tester.pump();
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('Athlete Hub'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('settings shows sport switches', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));

    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );

    await tester.pump();
    await tester.tap(find.byTooltip('Settings'));
    await tester.pump();
    // Let the real database finish loading the saved settings.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Baseball'), findsOneWidget);
    expect(find.text('Softball'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('add an athlete and record a 30-yd sprint', (tester) async {
    tester.view.physicalSize = const Size(500, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    Future<void> settle() async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));

    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );

    await tester.pump();
    await settle();

    // Add athlete
    await tester.tap(find.text('Athletes'));
    await settle();
    await tester.tap(find.text('Add athlete').first);
    await settle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'First name *'),
      'Ava',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Last name *'),
      'Lopez',
    );
    await tester.tap(find.text('SS'));
    await tester.tap(find.text('Save'));
    await settle();
    expect(find.text('Ava Lopez'), findsOneWidget);

    // Record a test from the Testing tab
    await tester.tap(find.text('Testing'));
    await settle();
    await tester.scrollUntilVisible(
      find.text('30-yd sprint'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('30-yd sprint'));
    await settle();
    final athletes = await tester.runAsync(db.activeAthletes);
    await tester.enterText(
      find.byKey(ValueKey('value-${athletes!.first.id}')),
      '4.05',
    );
    await tester.tap(find.text('Save'));
    await settle();
    final saved = await tester.runAsync(() => db.resultsForTest('sprint_30yd'));
    expect(saved!.single.value, 4.05);
    await finish(tester);
  });

  testWidgets('log an injury and add a coach note', (tester) async {
    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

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

    // Injury on the profile.
    await tester.tap(find.text('Athletes'));
    await settle();
    await tester.tap(find.text('Ava Lopez'));
    await settle();
    await tester.tap(find.byKey(const Key('log-injury')));
    await settle();
    await tester.enterText(
      find.byKey(const Key('injury-body-part')),
      'Right elbow',
    );
    await tester.tap(find.byKey(const Key('injury-save')));
    await settle();
    expect(find.text('Right elbow'), findsOneWidget);
    expect(find.text('Limited'), findsWidgets);

    // Coach note.
    await tester.scrollUntilVisible(
      find.byKey(const Key('add-note')),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.byKey(const Key('add-note')));
    await settle();
    await tester.enterText(find.byKey(const Key('note-body')), 'Stay closed');
    await tester.tap(find.byKey(const Key('note-save')));
    await settle();
    expect(find.text('Stay closed'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('grade skills and see the development program', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    Future<void> settle() async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
    }

    await tester.runAsync(
      () => db.addAthlete(
        AthletesCompanion.insert(
          firstName: 'Ava',
          lastName: 'Lopez',
          birthDate: Value(DateTime(2008, 1, 1)),
        ),
      ),
    );
    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    await settle();
    await tester.tap(find.text('Athletes'));
    await settle();
    await tester.tap(find.text('Ava Lopez'));
    await settle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('grade-skills')),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.byKey(const Key('grade-skills')));
    await settle();
    // 18 years old: the 20 to 80 scale is picked.
    expect(
      find.textContaining('20 to 80 scout scale is suggested'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('grade-hit_bat_path-35')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('grade-hit_timing-60')));
    await tester.pump();
    await tester.tap(find.text('Save'));
    await settle();
    expect(find.text('Development program'), findsOneWidget);
    expect(find.text('Bat path 35'), findsOneWidget);
    expect(find.textContaining('Two-tee line'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('desktop: result box is visible and the whole row is tappable', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    Future<void> settle() async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
    }

    await tester.runAsync(
      () => db.addAthlete(
        AthletesCompanion.insert(firstName: 'Guest', lastName: 'Johnson'),
      ),
    );
    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    await settle();
    await tester.tap(find.text('Testing'));
    await settle();
    await tester.scrollUntilVisible(
      find.text('30-yd sprint'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('30-yd sprint'));
    await settle();

    // The empty box shows an example so it is easy to spot.
    expect(find.text('0.00'), findsOneWidget);
    // Click the athlete's name, not the box, then type.
    await tester.tap(find.text('No result yet'));
    await tester.pump();
    tester.testTextInput.enterText('4.12');
    await tester.pump();
    expect(find.text('4.12'), findsOneWidget);
    await tester.tap(find.text('Save results'));
    await settle();
    final saved = await tester.runAsync(() => db.resultsForTest('sprint_30yd'));
    expect(saved!.single.value, 4.12);
    await finish(tester);
  });

  testWidgets('progress shows chart, ranking and before/after', (tester) async {
    tester.view.physicalSize = const Size(500, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    Future<void> settle() async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
    }

    await tester.runAsync(() async {
      final a = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      final b = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ben', lastName: 'Ruiz'),
      );
      await db.addTestResults([
        for (final (id, day, v) in [
          (a, 1, 4.3),
          (a, 20, 4.1),
          (b, 1, 4.0),
          (b, 20, 3.9),
        ])
          TestResultsCompanion.insert(
            athleteId: id,
            testId: 'sprint_30yd',
            value: v,
            testedOn: DateTime(2026, 11, day),
          ),
      ]);
    });

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));

    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );

    await tester.pump();
    await settle();
    await tester.tap(find.text('Progress'));
    await settle();
    expect(find.textContaining('Gold dots are personal bests'), findsOneWidget);

    await tester.tap(find.text('Compare'));
    await settle();
    expect(find.text('Ben Ruiz'), findsOneWidget);

    await tester.tap(find.text('Before/after'));
    await settle();
    expect(find.text('2/2'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('FMS info card explains a test', (tester) async {
    tester.view.physicalSize = const Size(500, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final athlete = await tester.runAsync(() async {
      final id = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      return (await db.activeAthletes()).firstWhere((a) => a.id == id);
    });
    await tester.pumpWidget(
      AppScope(
        db: db,
        child: MaterialApp(home: FmsEntryScreen(athlete: athlete!)),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('info-deepSquat')));
    await tester.pumpAndSettle();
    expect(find.text('What it checks'), findsOneWidget);
    expect(find.text('Open the full FMS guide'), findsOneWidget);
    await tester.tap(find.text('Open the full FMS guide'));
    await tester.pumpAndSettle();
    expect(find.text('How the movement screen works'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('tablet landscape shows list and profile side by side', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(
      () => db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      ),
    );
    await tester.pumpWidget(MbsaAthleteHubApp(db: db, checkForUpdates: false));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Athletes'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Pick an athlete'), findsOneWidget);
    await tester.tap(find.text('Ava Lopez'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Record test'), findsOneWidget);
    // Still on the same page: the list is visible too.
    expect(find.text('Add athlete'), findsWidgets);
    await finish(tester);
  });

  testWidgets('PIN screen blocks the app until the PIN is entered', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(() => PinService(db).setPin('2468'));
    await tester.pumpWidget(MbsaAthleteHubApp(db: db, checkForUpdates: false));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Enter PIN'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    for (final d in ['2', '4', '6', '8']) {
      await tester.tap(find.text(d));
      await tester.pump();
    }
    await tester.tap(find.byIcon(Icons.check));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
    await finish(tester);
  });
}
