import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/security/lock_gate.dart';
import 'package:mbsa_athlete_hub/security/pin_service.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 4; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump(const Duration(milliseconds: 400));
    }
  }

  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
  }

  /// Opens the app on a phone with one athlete, on the Hitting test day.
  Future<void> openTestDay(WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(
      () => db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      ),
    );
    await tester.pumpWidget(MbsaAthleteHubApp(db: db, checkForUpdates: false));
    await settle(tester);
    await tester.tap(find.text('Testing'));
    await settle(tester);
    final hitting = find.byKey(const Key('battery-preset_hitting'));
    await tester.ensureVisible(hitting);
    await tester.pump();
    await tester.tap(hitting);
    await settle(tester);
  }

  final exitVelo = find.byKey(const ValueKey('cell-1-exit_velo'));

  testWidgets('the PIN covers an open page and keeps what was typed', (
    tester,
  ) async {
    addTearDown(() => LockGate.now = DateTime.now);
    await openTestDay(tester);
    await tester.enterText(exitVelo, '71.5');
    await tester.runAsync(() => PinService(db).setPin('2468'));

    // Away for 3 minutes.
    final left = DateTime(2026, 12, 21, 10);
    LockGate.now = () => left;
    for (final s in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    LockGate.now = () => left.add(const Duration(minutes: 3));
    for (final s in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await settle(tester);
    expect(find.text('Enter PIN').hitTestable(), findsOneWidget);
    expect(exitVelo.hitTestable(), findsNothing);
    expect(find.text('Ava Lopez').hitTestable(), findsNothing);

    // Android's back button does not reach the page behind the lock.
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.text('Enter PIN').hitTestable(), findsOneWidget);

    for (final d in ['2', '4', '6', '8']) {
      await tester.tap(find.text(d).hitTestable());
      await tester.pump();
    }
    await tester.tap(find.byIcon(Icons.check).hitTestable());
    await settle(tester);
    expect(find.text('Enter PIN'), findsNothing);
    expect(find.text('71.5').hitTestable(), findsOneWidget);
    await finish(tester);
  });

  testWidgets('going back with unsaved results asks first', (tester) async {
    await openTestDay(tester);
    await tester.enterText(exitVelo, '71.5');
    await tester.pump();
    expect(find.text('Save all (1)'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text('Leave without saving?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await settle(tester);
    expect(find.text('71.5'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await settle(tester);
    await tester.tap(find.text('Leave'));
    await settle(tester);
    expect(exitVelo, findsNothing);
    expect(await tester.runAsync(db.allResults), isEmpty);
    await finish(tester);
  });

  testWidgets('going back with nothing typed just goes back', (tester) async {
    await openTestDay(tester);
    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text('Leave without saving?'), findsNothing);
    expect(exitVelo, findsNothing);
    await finish(tester);
  });

  testWidgets('a test day does not save zero', (tester) async {
    await openTestDay(tester);
    await tester.enterText(exitVelo, '0');
    await tester.pump();
    await tester.tap(find.byKey(const Key('save-battery')));
    await settle(tester);
    expect(await tester.runAsync(db.allResults), isEmpty);
    await finish(tester);
  });

  testWidgets('a new athlete form only asks after a change', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(() => db.setEnabledSportIds(['softball']));
    await tester.pumpWidget(MbsaAthleteHubApp(db: db, checkForUpdates: false));
    await settle(tester);
    await tester.tap(find.text('Athletes'));
    await settle(tester);
    await tester.tap(find.text('Add athlete').last);
    await settle(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Ava');
    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text('Leave without saving?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await settle(tester);
    await tester.enterText(find.byType(TextFormField).first, '');
    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text('Leave without saving?'), findsNothing);
    await finish(tester);
  });
}
