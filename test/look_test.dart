import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'dart:convert';

import 'package:image/image.dart' as img;
import 'package:mbsa_athlete_hub/app.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/photos/photos.dart';
import 'package:mbsa_athlete_hub/theme/app_colors.dart';
import 'package:mbsa_athlete_hub/progress/rank.dart';
import 'package:mbsa_athlete_hub/sync/sync_data.dart';
import 'package:mbsa_athlete_hub/widgets/pb_celebration.dart';
import 'package:sqlite3/sqlite3.dart';

import 'batch2_test.dart' show dropVersion8, dropVersion9;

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

  group('photos', () {
    test('a big picture is cropped square and shrunk', () {
      final big = img.Image(width: 1200, height: 800);
      img.fill(big, color: img.ColorRgb8(245, 183, 0));
      final out = shrinkPhoto(img.encodePng(big))!;
      final back = img.decodeJpg(base64Decode(out))!;
      expect(back.width, kPhotoSize);
      expect(back.height, kPhotoSize);
      expect(shrinkPhoto(utf8.encode('not a picture')), isNull);
    });

    test('set, replace, remove and sync a photo', () async {
      final pc = memoryDb();
      final phone = memoryDb();
      final ava = await pc.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await pc.setPhoto(ava, 'AAAA');
      await pc.setPhoto(ava, 'BBBB');
      expect((await pc.watchPhotos().first)[ava]!.jpegBase64, 'BBBB');

      await mergeSnapshot(phone, await exportSnapshot(pc));
      final a = (await phone.allAthletes()).single;
      expect((await phone.photoFor(a.id))!.jpegBase64, 'BBBB');

      await pc.clearPhoto(ava);
      expect(await pc.photoFor(ava), isNull);
      await mergeSnapshot(phone, await exportSnapshot(pc));
      expect(await phone.photoFor(a.id), isNull);
      await pc.close();
      await phone.close();
    });

    test('upgrading from version 8 adds the photos table', () async {
      final dir = await Directory.systemTemp.createTemp('mbsa');
      final file = File('${dir.path}/v8.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      final id = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.setGoal(id, 'exit_velo', 85);
      await db.close();
      final raw = sqlite3.open(file.path);
      dropVersion9(raw);
      raw.execute('PRAGMA user_version = 8;');
      raw.close();
      db = AppDatabase(NativeDatabase(file));
      expect(await db.allGoals(), hasLength(1));
      await db.setPhoto(id, 'AAAA');
      expect(await db.photoFor(id), isNotNull);
      await db.close();
      await dir.delete(recursive: true);
    });
  });

  testWidgets('Settings switches to the light look and saves it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(() => AppColors.palette = kDugoutDark);
    final db = memoryDb();
    Future<void> settle() async {
      for (var i = 0; i < 4; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 60)),
        );
        await tester.pump(const Duration(milliseconds: 300));
      }
    }

    await tester.pumpWidget(MbsaAthleteHubApp(db: db, checkForUpdates: false));
    await settle();
    await tester.tap(find.text('Settings').first);
    await settle();
    await tester.tap(find.text('Light'));
    await settle();
    expect(AppColors.palette.isDark, isFalse);
    final theme = Theme.of(tester.element(find.text('Look')));
    expect(theme.brightness, Brightness.light);
    expect(await tester.runAsync(() => db.getSetting('app_look')), 'light');

    await tester.tap(find.text('Dark'));
    await settle();
    expect(AppColors.palette.isDark, isTrue);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await tester.runAsync(db.close);
  });
}
