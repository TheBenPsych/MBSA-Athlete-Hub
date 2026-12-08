import '../config/test_library.dart';
import '../data/database.dart';
import '../util/format.dart';

/// One point on an athlete's chart.
class ChartPoint {
  const ChartPoint(this.date, this.value, {required this.isPersonalBest});
  final DateTime date;
  final double value;

  /// True when this result beat every earlier one.
  final bool isPersonalBest;
}

/// An athlete's results for one test, oldest first, with PBs marked.
/// Several results on the same day keep only the best of that day.
List<ChartPoint> athleteSeries(TestDef test, List<TestResult> results) {
  final byDay = <DateTime, double>{};
  for (final r in results) {
    final d = dateOnly(r.testedOn);
    final cur = byDay[d];
    if (cur == null || test.isBetter(r.value, cur)) byDay[d] = r.value;
  }
  final days = byDay.keys.toList()..sort();
  final points = <ChartPoint>[];
  double? best;
  for (final d in days) {
    final v = byDay[d]!;
    final pb =
        !isBodyMeasurement(test) && (best == null || test.isBetter(v, best));
    if (best == null || test.isBetter(v, best)) best = v;
    points.add(ChartPoint(d, v, isPersonalBest: pb && points.isNotEmpty));
  }
  return points;
}

/// Change from [from] to [to] where a positive number always means better.
/// Returns percent, or null when [from] is 0.
double? improvementPercent(TestDef test, double from, double to) {
  if (from == 0) return null;
  final raw = (to - from) / from * 100;
  return test.lowerIsBetter ? -raw : raw;
}

/// Best result for each athlete, best first.
List<(int athleteId, double value)> rankAthletes(
  TestDef test,
  List<TestResult> results, {
  Set<int>? onlyAthletes,
}) {
  final best = <int, double>{};
  for (final r in results) {
    if (onlyAthletes != null && !onlyAthletes.contains(r.athleteId)) continue;
    final cur = best[r.athleteId];
    if (cur == null || test.isBetter(r.value, cur)) best[r.athleteId] = r.value;
  }
  final list = best.entries.map((e) => (e.key, e.value)).toList()
    ..sort((a, b) {
      if (a.$2 == b.$2) return 0;
      return test.isBetter(a.$2, b.$2) ? -1 : 1;
    });
  return list;
}

/// Distinct test days for a set of results, oldest first.
List<DateTime> testDays(List<TestResult> results) {
  final set = {for (final r in results) dateOnly(r.testedOn)};
  return set.toList()..sort();
}

class BeforeAfterRow {
  const BeforeAfterRow(this.athleteId, this.before, this.after);
  final int athleteId;
  final double before;
  final double after;
}

/// Athletes tested on both [before] and [after] days (best of each day).
List<BeforeAfterRow> beforeAfter(
  TestDef test,
  List<TestResult> results,
  DateTime before,
  DateTime after, {
  Set<int>? onlyAthletes,
}) {
  Map<int, double> bestOn(DateTime day) {
    final m = <int, double>{};
    for (final r in results) {
      if (dateOnly(r.testedOn) != day) continue;
      if (onlyAthletes != null && !onlyAthletes.contains(r.athleteId)) {
        continue;
      }
      final cur = m[r.athleteId];
      if (cur == null || test.isBetter(r.value, cur)) m[r.athleteId] = r.value;
    }
    return m;
  }

  final b = bestOn(dateOnly(before));
  final a = bestOn(dateOnly(after));
  final rows = [
    for (final id in b.keys)
      if (a.containsKey(id)) BeforeAfterRow(id, b[id]!, a[id]!),
  ];
  rows.sort((x, y) {
    final px = improvementPercent(test, x.before, x.after) ?? 0;
    final py = improvementPercent(test, y.before, y.after) ?? 0;
    return py.compareTo(px);
  });
  return rows;
}
