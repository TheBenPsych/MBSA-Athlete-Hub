import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mbsa_athlete_hub/data/app_scope.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/import/csv_import.dart';
import 'package:mbsa_athlete_hub/screens/testing/import_screen.dart';
import 'package:mbsa_athlete_hub/theme/app_theme.dart';

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

// Sample files shaped like each device's export (made-up numbers).
const blastCsv =
    'Date,Equipment,Handedness,Swing Details,Plane Score,Connection Score,'
    'Rotation Score,Bat Speed (mph),Rotational Acceleration (g),'
    'On Plane Efficiency (%),Attack Angle (deg),Early Connection (deg),'
    'Connection at Impact (deg),Vertical Bat Angle (deg),Power (kW),'
    'Time to Contact (sec),Peak Hand Speed (mph)\n'
    '2026-12-01 16:02:11,Bat,Right,Tee,50,60,55,61.2,12.1,70,8,90,92,-30,2.1,0.16,20.1\n'
    '2026-12-01 16:03:40,Bat,Right,Tee,52,58,55,63.8,12.5,72,9,88,90,-29,2.3,0.15,21.0\n'
    '2026-12-05 15:00:02,Bat,Right,Tee,52,58,55,62.0,12.5,72,9,88,90,-29,2.3,0.15,21.0\n';

const hittraxCsv =
    '#,Date,User,AB,Pitch,Strike Zone,P. Type,Velo,LA,Dist,Res,Type,Horiz. Angle,Pts\n'
    '1,12/01/2026 4:05 PM,"Lopez, Ava",1,55,5,FB,71.4,12,180,1B,LD,3,2\n'
    '2,12/01/2026 4:06 PM,"Lopez, Ava",2,55,5,FB,74.9,15,220,2B,LD,-5,4\n'
    '3,12/01/2026 4:07 PM,Sam Rivera,1,55,5,FB,68.0,25,150,F,FB,10,0\n'
    '4,12/01/2026 4:08 PM,Unknown Kid,1,55,5,FB,60.0,25,150,F,FB,10,0\n';

const rapsodoPitchingCsv =
    'Player Name,Date,Pitch Type,Velocity,Total Spin,Spin Efficiency (release),'
    'Strike\n'
    'Ava Lopez,2026-12-02,Fastball,58.2,1800,90,Yes\n'
    'Ava Lopez,2026-12-02,Fastball,59.5,1820,91,No\n';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('reads quotes, semicolons and the Excel byte-order mark', () {
    expect(parseCsv('﻿a,b\r\n"x, y",2\n'), [
      ['a', 'b'],
      ['x, y', '2'],
    ]);
    expect(parseCsv('a;b\n1,5;2\n'), [
      ['a', 'b'],
      ['1,5', '2'],
    ]);
  });

  test('reads common date styles', () {
    expect(parseFlexibleDate('2026-12-01 16:02:11'), DateTime(2026, 12, 1));
    expect(parseFlexibleDate('12/01/2026 4:05 PM'), DateTime(2026, 12, 1));
    expect(parseFlexibleDate('3/7/26'), DateTime(2026, 3, 7));
    expect(parseFlexibleDate('yesterday'), isNull);
  });

  test('detects each source and its columns', () {
    final blast = guessMapping(parseCsv(blastCsv).first);
    expect(blast.source, ImportSource.blast);
    expect(blast.metrics.values, ['bat_speed']);
    expect(blast.playerCol, -1);
    final hx = guessMapping(parseCsv(hittraxCsv).first);
    expect(hx.source, ImportSource.hittrax);
    expect(hx.metrics.values, ['exit_velo']);
    expect(hx.playerCol, 2);
    final rp = guessMapping(parseCsv(rapsodoPitchingCsv).first);
    expect(rp.source, ImportSource.rapsodoPitching);
    expect(rp.metrics.values, ['velo_mound']);
  });

  test('best of each day, names matched, saved results not doubled', () async {
    final db = memoryDb();
    addTearDown(db.close);
    final ava = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    final sam = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Sam', lastName: 'Rivera'),
    );
    final athletes = await db.allAthletes();
    expect(matchAthlete('Lopez, Ava', athletes)?.id, ava);
    expect(matchAthlete('sam rivera', athletes)?.id, sam);
    expect(matchAthlete('Unknown Kid', athletes), isNull);

    final rows = parseCsv(hittraxCsv);
    final map = guessMapping(rows.first);
    final names = {
      for (final n in ['Lopez, Ava', 'Sam Rivera', 'Unknown Kid'])
        n: matchAthlete(n, athletes)?.id,
    };
    var plan = buildImportPlan(
      dataRows: rows.sublist(1),
      mapping: map,
      athleteForName: names,
    );
    expect(plan.rows, hasLength(2));
    final avaRow = plan.rows.firstWhere((r) => r.athleteId == ava);
    expect(avaRow.value, 74.9);
    expect(avaRow.count, 2);
    expect(plan.skippedNoAthlete, 1);

    await db.addTestResults([
      TestResultsCompanion.insert(
        athleteId: ava,
        testId: 'exit_velo',
        value: 74.9,
        testedOn: DateTime(2026, 12, 1),
      ),
    ]);
    plan = buildImportPlan(
      dataRows: rows.sublist(1),
      mapping: map,
      athleteForName: names,
      existing: await db.allResults(),
    );
    expect(plan.rows, hasLength(1));
    expect(plan.alreadySaved, 1);

    // Blast: one athlete per file, two days.
    final b = parseCsv(blastCsv);
    final bp = buildImportPlan(
      dataRows: b.sublist(1),
      mapping: guessMapping(b.first),
      athleteForName: const {},
      singleAthleteId: sam,
    );
    expect(bp.rows.map((r) => r.value), [63.8, 62.0]);
  });

  testWidgets('import screen: pick the athlete and add the results', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 1400);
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
        AthletesCompanion.insert(firstName: 'Sam', lastName: 'Rivera'),
      ),
    );
    await tester.pumpWidget(
      AppScope(
        db: db,
        child: MaterialApp(
          theme: buildDugoutDarkTheme(),
          home: const ImportScreen(fileName: 'blast.csv', csvText: blastCsv),
        ),
      ),
    );
    await settle();
    expect(find.textContaining('looks like Blast Motion'), findsOneWidget);
    expect(find.text('Nothing to add yet'), findsOneWidget);
    await tester.tap(find.byKey(const Key('single-athlete')));
    await settle();
    await tester.tap(find.text('Sam Rivera').last);
    await settle();
    expect(find.text('Add 2 results'), findsOneWidget);
    await tester.tap(find.byKey(const Key('do-import')));
    await settle();
    final saved = (await tester.runAsync(db.allResults))!;
    expect(saved.map((r) => r.value), containsAll([63.8, 62.0]));
    expect(saved.first.note, contains('Imported from Blast Motion'));

    await tester.pumpWidget(const SizedBox());
    await tester.pump(Duration.zero);
    await tester.runAsync(db.close);
  });
}
