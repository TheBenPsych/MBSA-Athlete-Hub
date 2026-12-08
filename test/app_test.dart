import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/data/database.dart';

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
    expect(find.byType(NavigationBar), findsOneWidget);
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
    expect(find.text('No athletes yet'), findsOneWidget);

    await tester.tap(find.text('Programs'));
    await tester.pumpAndSettle();
    expect(find.text('Coming in Phase 5'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('desktop layout shows side menu', (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('MBSA'), findsOneWidget);
    await finish(tester);
  });
  testWidgets('wide desktop menu shows the app name', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('Athlete Hub'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('settings shows sport switches', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    await tester.tap(find.text('Settings'));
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
    await settle();

    // Add athlete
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
}
