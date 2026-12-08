import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/data/database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  testWidgets('phone layout shows bottom tabs and switches screens', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(
      find.text('Add athletes, their positions, teams and guardian contacts.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Programs'));
    await tester.pumpAndSettle();
    expect(find.text('Coming in Phase 5'), findsOneWidget);
  });

  testWidgets('desktop layout shows side menu', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MbsaAthleteHubApp(db: db));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('MBSA'), findsOneWidget);
  });
}
