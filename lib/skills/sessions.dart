import '../data/database.dart';
import 'grading.dart';

/// All grades given to one athlete at one time.
class SkillGrading {
  SkillGrading(this.rows)
    : assert(rows.isNotEmpty),
      sessionId = rows.first.sessionId,
      gradedOn = rows.first.gradedOn,
      scale = GradeScale.fromCode(rows.first.scale);

  final List<SkillGrade> rows;
  final String sessionId;
  final DateTime gradedOn;
  final GradeScale scale;

  List<SkillGradeValue> get values => [
    for (final r in rows)
      SkillGradeValue(
        skillId: r.skillId,
        scale: GradeScale.fromCode(r.scale),
        value: r.value,
      ),
  ];

  /// Average of all grades on the 20 to 80 scale.
  double get average =>
      values.map((v) => v.normalized).reduce((a, b) => a + b) / values.length;

  String get note => rows.first.note;
}

/// Groups grade rows into sessions, newest first.
List<SkillGrading> groupGradings(List<SkillGrade> rows) {
  final bySession = <String, List<SkillGrade>>{};
  for (final r in rows) {
    bySession.putIfAbsent(r.sessionId, () => []).add(r);
  }
  final list = [for (final l in bySession.values) SkillGrading(l)]
    ..sort((a, b) {
      final c = b.gradedOn.compareTo(a.gradedOn);
      return c != 0 ? c : b.rows.first.id.compareTo(a.rows.first.id);
    });
  return list;
}
