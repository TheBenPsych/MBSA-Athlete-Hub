import 'skill_library.dart';

/// The two grading scales. Saved in the database by [code].
enum GradeScale {
  /// Scout scale for athletes 15 and older: 20 to 80 in steps of 5.
  scout('20-80', '20 to 80 scout scale'),

  /// For athletes under 15: 1 to 5 with words.
  five('1-5', '1 to 5 scale');

  const GradeScale(this.code, this.label);
  final String code;
  final String label;

  static GradeScale fromCode(String code) => code == five.code ? five : scout;

  List<int> get grades => this == scout
      ? [for (var v = 20; v <= 80; v += 5) v]
      : const [1, 2, 3, 4, 5];

  int get min => grades.first;
  int get max => grades.last;
  int get middle => this == scout ? 50 : 3;
}

/// Age from which the 20 to 80 scale is used (Ben, 2026-12-08).
const kScoutScaleAge = 15;

/// The scale for an athlete of [age] (1 to 5 when the age is unknown).
GradeScale scaleForAge(int? age) =>
    age != null && age >= kScoutScaleAge ? GradeScale.scout : GradeScale.five;

/// Words for a grade.
String gradeLabel(GradeScale scale, int value) {
  if (scale == GradeScale.five) {
    return switch (value) {
      1 => 'Beginner',
      2 => 'Developing',
      3 => 'Solid',
      4 => 'Advanced',
      _ => 'Elite',
    };
  }
  if (value >= 80) return 'Elite';
  if (value >= 70) return 'Plus-plus';
  if (value >= 60) return 'Plus';
  if (value >= 55) return 'Above average';
  if (value >= 50) return 'Average';
  if (value >= 45) return 'Fringe average';
  if (value >= 40) return 'Below average';
  if (value >= 30) return 'Well below average';
  return 'Poor';
}

/// Any grade on the 20 to 80 scale, so grades from both scales can share a
/// chart. 1 to 5 maps to 20, 35, 50, 65, 80. The saved grade never changes.
double toScout(GradeScale scale, num value) =>
    scale == GradeScale.scout ? value.toDouble() : 20 + (value - 1) * 15.0;

/// One grade, independent of the database.
class SkillGradeValue {
  const SkillGradeValue({
    required this.skillId,
    required this.scale,
    required this.value,
  });

  final String skillId;
  final GradeScale scale;
  final int value;

  double get normalized => toScout(scale, value);
}

/// A drill planned for some weeks of the program.
class PlannedDrill {
  const PlannedDrill({
    required this.skill,
    required this.drill,
    required this.weeks,
    required this.phase,
  });

  final SkillDef skill;
  final Drill drill;

  /// For example "Weeks 1-2".
  final String weeks;

  /// "Build the skill" or "Game speed".
  final String phase;
}

/// A 4-week development program from one grading.
class SkillProgram {
  const SkillProgram({
    required this.focus,
    required this.strengths,
    required this.drills,
  });

  /// The skills to work on, weakest first.
  final List<SkillGradeValue> focus;

  /// The best skills, to keep sharp.
  final List<SkillGradeValue> strengths;
  final List<PlannedDrill> drills;

  bool get isEmpty => focus.isEmpty;
}

/// Builds the program: the lowest grades become the focus (at most 4, and at
/// most 2 from the same area so the plan stays balanced). Weeks 1-2 use each
/// skill's technique drill, weeks 3-4 its game-speed drill.
SkillProgram buildSkillProgram(
  List<SkillGradeValue> grades, {
  int focusCount = 4,
}) {
  final order = [
    for (final a in kSkillAreas)
      for (final s in a.skills) s.id,
  ];
  final known = grades.where((g) => skillById(g.skillId) != null).toList()
    ..sort((a, b) {
      final c = a.normalized.compareTo(b.normalized);
      return c != 0
          ? c
          : order.indexOf(a.skillId).compareTo(order.indexOf(b.skillId));
    });
  final focus = <SkillGradeValue>[];
  final perArea = <String, int>{};
  for (final g in known) {
    if (focus.length >= focusCount) break;
    final area = areaOfSkill(g.skillId)!.id;
    if ((perArea[area] ?? 0) >= 2) continue;
    // Skip skills already graded at the top of the scale.
    if (g.value >= g.scale.max) continue;
    focus.add(g);
    perArea[area] = (perArea[area] ?? 0) + 1;
  }
  final strengths = known.reversed
      .where((g) => !focus.contains(g) && g.normalized >= 50)
      .take(2)
      .toList();
  final drills = <PlannedDrill>[];
  for (final (i, phase, weeks) in const [
    (0, 'Build the skill', 'Weeks 1-2'),
    (1, 'Game speed', 'Weeks 3-4'),
  ]) {
    for (final g in focus) {
      final s = skillById(g.skillId)!;
      if (s.drills.length <= i) continue;
      drills.add(
        PlannedDrill(skill: s, drill: s.drills[i], weeks: weeks, phase: phase),
      );
    }
  }
  return SkillProgram(focus: focus, strengths: strengths, drills: drills);
}

/// Change in one skill between two gradings, on the 20 to 80 scale.
double? skillChange(
  List<SkillGradeValue> now,
  List<SkillGradeValue> before,
  String skillId,
) {
  SkillGradeValue? find(List<SkillGradeValue> l) {
    for (final g in l) {
      if (g.skillId == skillId) return g;
    }
    return null;
  }

  final a = find(now), b = find(before);
  if (a == null || b == null) return null;
  return a.normalized - b.normalized;
}

/// Average of the grades in each area, on the 20 to 80 scale.
Map<String, double> areaAverages(List<SkillGradeValue> grades) {
  final sums = <String, (double, int)>{};
  for (final g in grades) {
    final area = areaOfSkill(g.skillId)?.id;
    if (area == null) continue;
    final (s, n) = sums[area] ?? (0.0, 0);
    sums[area] = (s + g.normalized, n + 1);
  }
  return {for (final e in sums.entries) e.key: e.value.$1 / e.value.$2};
}

/// Shows a 20 to 80 number on [scale], for example 65 -> "4.0" on 1 to 5.
String showOnScale(GradeScale scale, double scout) => scale == GradeScale.scout
    ? scout.round().toString()
    : (1 + (scout - 20) / 15).toStringAsFixed(1);
