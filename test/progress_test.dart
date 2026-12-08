import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/config/test_library.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/fms/fms.dart';
import 'package:mbsa_athlete_hub/fms/fms_guide.dart';
import 'package:mbsa_athlete_hub/progress/progress.dart';

var _id = 0;
TestResult r(int athlete, String test, double v, DateTime d) => TestResult(
  id: ++_id,
  athleteId: athlete,
  testId: test,
  value: v,
  testedOn: d,
  note: '',
  syncId: 'r$_id',
  changedAt: 0,
  deleted: false,
);

void main() {
  final sprint = testById('sprint_30yd')!;
  final velo = testById('exit_velo')!;
  final d1 = DateTime(2026, 9, 1);
  final d2 = DateTime(2026, 10, 1);
  final d3 = DateTime(2026, 11, 1);

  test('series keeps best per day and marks personal bests', () {
    final s = athleteSeries(sprint, [
      r(1, 'sprint_30yd', 4.30, d1),
      r(1, 'sprint_30yd', 4.25, d1), // better same day
      r(1, 'sprint_30yd', 4.10, d2), // PB
      r(1, 'sprint_30yd', 4.20, d3), // not a PB
    ]);
    expect(s.map((p) => p.value), [4.25, 4.10, 4.20]);
    expect(s.map((p) => p.isPersonalBest), [false, true, false]);
  });

  test('improvement is positive when better, for times and speeds', () {
    expect(improvementPercent(sprint, 4.0, 3.8)!, closeTo(5, 0.001));
    expect(improvementPercent(velo, 70, 77)!, closeTo(10, 0.001));
    expect(improvementPercent(velo, 70, 63)!, closeTo(-10, 0.001));
  });

  test('ranking puts fastest time first and respects filter', () {
    final results = [
      r(1, 'sprint_30yd', 4.2, d1),
      r(2, 'sprint_30yd', 3.9, d1),
      r(3, 'sprint_30yd', 4.0, d1),
      r(1, 'sprint_30yd', 4.1, d2),
    ];
    expect(rankAthletes(sprint, results).map((e) => e.$1), [2, 3, 1]);
    expect(
      rankAthletes(sprint, results, onlyAthletes: {1, 3}).map((e) => e.$1),
      [3, 1],
    );
  });

  test('before/after only includes athletes tested on both days', () {
    final results = [
      r(1, 'exit_velo', 70, d1),
      r(1, 'exit_velo', 75, d3),
      r(2, 'exit_velo', 65, d1),
      r(3, 'exit_velo', 60, d3),
    ];
    expect(testDays(results), [d1, d3]);
    final rows = beforeAfter(velo, results, d1, d3);
    expect(rows, hasLength(1));
    expect(rows.single.athleteId, 1);
    expect(rows.single.after, 75);
  });

  test('every FMS test has a full plain-language explanation', () {
    for (final t in FmsTest.values) {
      final info = kFmsGuide[t];
      expect(info, isNotNull, reason: t.label);
      for (final text in [
        info!.checks,
        info.howTo,
        info.score3,
        info.score2,
        info.score1,
        info.whyItMatters,
      ]) {
        expect(text.length, greaterThan(20), reason: t.label);
      }
    }
    expect(kClearingTests, hasLength(3));
  });
}
