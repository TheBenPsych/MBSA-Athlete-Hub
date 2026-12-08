import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/update/update_info.dart';
import 'package:mbsa_athlete_hub/update/updater.dart';

Map<String, dynamic> _release({
  String tag = 'v0.3.0',
  bool prerelease = false,
  String host = 'https://github.com/$kUpdateRepo/releases/download/v0.3.0/',
}) => {
  'tag_name': tag,
  'draft': false,
  'prerelease': prerelease,
  'html_url': 'https://github.com/$kUpdateRepo/releases/tag/$tag',
  'body':
      "## What's new\n### Added\n- **Updater**\n\n"
      '## Which file do I download?\n- Windows: setup',
  'assets': [
    {
      'name': 'MBSA-Athlete-Hub-Setup-0.3.0.exe',
      'browser_download_url': '${host}MBSA-Athlete-Hub-Setup-0.3.0.exe',
      'size': 100,
      'digest': 'sha256:ABC123',
    },
    {
      'name': 'MBSA-Athlete-Hub-Windows-Portable-0.3.0.zip',
      'browser_download_url':
          '${host}MBSA-Athlete-Hub-Windows-Portable-0.3.0.zip',
      'size': 100,
    },
    {
      'name': 'MBSA-Athlete-Hub-0.3.0.apk',
      'browser_download_url': '${host}MBSA-Athlete-Hub-0.3.0.apk',
      'size': 200,
    },
  ],
};

void main() {
  group('versions', () {
    test('newer, older and equal', () {
      expect(isNewerVersion('0.3.0', '0.2.0'), isTrue);
      expect(isNewerVersion('v0.10.0', '0.9.9'), isTrue);
      expect(isNewerVersion('1.0.0', '0.99.99'), isTrue);
      expect(isNewerVersion('0.2.0', '0.2.0'), isFalse);
      expect(isNewerVersion('0.2.0', '0.3.0'), isFalse);
      expect(isNewerVersion('0.2.1', '0.2.0+5'), isTrue);
      expect(isNewerVersion('nonsense', '0.2.0'), isFalse);
    });
  });

  group('release parsing', () {
    test('reads version, notes and assets', () {
      final r = ReleaseInfo.fromGitHubJson(_release())!;
      expect(r.version, '0.3.0');
      expect(r.notes, contains('Updater'));
      expect(r.notes, isNot(contains('Which file')));
      expect(r.notes, isNot(contains("What's new")));
      final exe = r.assetFor(UpdateTarget.windowsInstaller)!;
      expect(exe.name, 'MBSA-Athlete-Hub-Setup-0.3.0.exe');
      expect(exe.sha256, 'abc123');
      expect(r.assetFor(UpdateTarget.androidApk)!.name, endsWith('.apk'));
    });

    test('skips pre-releases', () {
      expect(ReleaseInfo.fromGitHubJson(_release(prerelease: true)), isNull);
    });

    test('ignores downloads from anywhere else', () {
      final r = ReleaseInfo.fromGitHubJson(
        _release(host: 'https://example.com/'),
      )!;
      expect(r.assetFor(UpdateTarget.windowsInstaller), isNull);
      expect(r.assetFor(UpdateTarget.androidApk), isNull);
    });
  });

  group('screens', () {
    late AppDatabase db;
    setUp(() => db = AppDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    Future<void> finish(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(Duration.zero);
    }

    Future<void> settle(WidgetTester tester) async {
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('asks once at start-up and saves the answer', (tester) async {
      tester.view.physicalSize = const Size(1000, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(MbsaAthleteHubApp(db: db, checkForUpdates: true));
      await settle(tester);
      expect(find.text('Check for updates automatically?'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('auto-update-no')));
      await settle(tester);
      expect(find.text('Check for updates automatically?'), findsNothing);
      final saved = await tester.runAsync(() => db.getSetting(kAutoUpdateKey));
      expect(saved, 'off');
      await finish(tester);

      // Already answered: no question the next time the app opens.
      await tester.pumpWidget(MbsaAthleteHubApp(db: db, checkForUpdates: true));
      await settle(tester);
      expect(find.text('Check for updates automatically?'), findsNothing);
      await finish(tester);
    });

    testWidgets('Settings has the switch and a manual check button', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1000, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(MbsaAthleteHubApp(db: db));
      await settle(tester);
      await tester.tap(find.text('Settings'));
      await settle(tester);
      expect(find.text('App updates'), findsOneWidget);
      expect(find.text('Never checked'), findsOneWidget);
      expect(find.byKey(const ValueKey('check-updates-now')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('auto-update-switch')));
      await settle(tester);
      final saved = await tester.runAsync(() => db.getSetting(kAutoUpdateKey));
      expect(saved, 'on');
      await finish(tester);
    });
  });
}
