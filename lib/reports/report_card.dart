import '../config/test_library.dart';
import '../data/athlete_ext.dart';
import '../data/database.dart';
import '../progress/progress.dart';

/// Tests shown first on a player card, when the athlete has them.
const kHeadlineTests = [
  'sprint_60yd',
  'sprint_30yd',
  'pro_agility',
  'home_to_first',
  'exit_velo',
  'bat_speed',
  'velo_infield',
  'velo_outfield',
  'velo_mound',
  'pop_time',
  'vertical_jump',
  'broad_jump',
];

/// Fewest athletes in an age group before a "top X%" is shown, so a rank
/// among two kids is never printed.
const kMinGroupForRank = 5;

/// One test's story for a report: where they started, where they are now.
class TestStory {
  const TestStory({
    required this.test,
    required this.best,
    required this.latest,
    required this.latestOn,
    this.baseline,
    this.baselineOn,
    this.topPercent,
    this.groupSize,
  });

  final TestDef test;
  final double best;
  final double latest;
  final DateTime latestOn;

  /// The result the period is compared with (null when it is all new).
  final double? baseline;
  final DateTime? baselineOn;

  /// "Top 20%" of the age group at MBSA (by best result), when big enough.
  final int? topPercent;
  final int? groupSize;

  /// Positive always means better.
  double? get changePercent =>
      baseline == null ? null : improvementPercent(test, baseline!, latest);

  bool get improved =>
      baseline != null &&
      test.isBetter(latest, baseline!) &&
      latest != baseline;

  /// Plain words for parents, for example "0.15 s faster".
  String get changeWords {
    if (baseline == null) return 'First test';
    final diff = (latest - baseline!).abs();
    if (diff == 0) return 'Same as before';
    final amount = '${diff.toStringAsFixed(test.decimals)} ${test.unit}';
    final better = test.isBetter(latest, baseline!);
    if (isBodyMeasurement(test)) {
      return latest > baseline! ? '$amount more' : '$amount less';
    }
    if (test.unit == 's') return better ? '$amount faster' : '$amount slower';
    return better ? '$amount better' : '$amount lower';
  }
}

/// Builds a story for every test the athlete has, headline tests first.
/// The period starts at [since]; the baseline is the last result before it,
/// or the first result in it.
List<TestStory> testStories({
  required Athlete athlete,
  required List<TestResult> mine,
  required List<TestResult> everyone,
  required List<Athlete> athletes,
  DateTime? since,
}) {
  final group = athlete.ageGroup;
  final sameGroup = {
    for (final a in athletes)
      if (!a.archived && group != null && a.ageGroup == group) a.id,
  };
  final byTest = <String, List<TestResult>>{};
  for (final r in mine) {
    if (r.deleted) continue;
    byTest.putIfAbsent(r.testId, () => []).add(r);
  }
  final ordered = [
    ...kHeadlineTests,
    for (final t in kTests)
      if (!kHeadlineTests.contains(t.id)) t.id,
  ];
  final out = <TestStory>[];
  for (final id in ordered) {
    final list = byTest[id];
    final t = testById(id);
    if (list == null || t == null) continue;
    list.sort((a, b) => a.testedOn.compareTo(b.testedOn));
    final best = list
        .map((r) => r.value)
        .reduce((a, b) => t.isBetter(b, a) ? b : a);
    final latest = list.last;
    TestResult? base;
    if (since == null) {
      base = list.length > 1 ? list.first : null;
    } else {
      final before = list.where((r) => r.testedOn.isBefore(since)).toList();
      if (before.isNotEmpty) {
        base = before.last;
      } else {
        final inside = list.where((r) => !r.testedOn.isBefore(since)).toList();
        base = inside.length > 1 ? inside.first : null;
      }
    }
    if (base != null && identical(base, latest)) base = null;

    int? top;
    int? size;
    if (!isBodyMeasurement(t) && sameGroup.length >= kMinGroupForRank) {
      final ranked = rankAthletes(t, [
        for (final r in everyone)
          if (r.testId == id && !r.deleted) r,
      ], onlyAthletes: sameGroup);
      if (ranked.length >= kMinGroupForRank) {
        final i = ranked.indexWhere((e) => e.$1 == athlete.id);
        if (i >= 0) {
          size = ranked.length;
          // Round up to the next 5%, so first of 10 is "Top 10%".
          final pct = ((i + 1) / ranked.length * 100).ceil();
          top = ((pct + 4) ~/ 5) * 5;
        }
      }
    }
    out.add(
      TestStory(
        test: t,
        best: best,
        latest: latest.value,
        latestOn: latest.testedOn,
        baseline: base?.value,
        baselineOn: base?.testedOn,
        topPercent: top,
        groupSize: size,
      ),
    );
  }
  return out;
}

/// Report periods offered to the coach.
enum ReportPeriod {
  days30('Last 30 days', 30),
  days60('Last 60 days', 60),
  days90('Last 90 days', 90),
  all('Since the start', null);

  const ReportPeriod(this.label, this.days);
  final String label;
  final int? days;

  DateTime? since(DateTime now) => days == null
      ? null
      : DateTime(now.year, now.month, now.day).subtract(Duration(days: days!));
}
