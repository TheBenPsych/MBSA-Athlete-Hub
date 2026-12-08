import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/database.dart';
import '../../skills/grading.dart';
import '../../skills/sessions.dart';
import '../../skills/skill_library.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import 'skill_grade_screen.dart';
import 'skill_result_screen.dart';

/// Opens the grading page, with the last grades shown as hints.
Future<void> openSkillGrading(
  BuildContext context,
  Athlete athlete,
  SkillGrading? last,
) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => SkillGradeScreen(
        athlete: athlete,
        previous: last == null
            ? null
            : {
                for (final g in last.values)
                  g.skillId: '${g.value} (${gradeLabel(g.scale, g.value)})',
              },
      ),
    ),
  );
}

/// Profile card: latest skill grading, its focus, and past gradings.
class SkillsCard extends StatelessWidget {
  const SkillsCard({super.key, required this.athlete});

  final Athlete athlete;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    return StreamBuilder<List<SkillGrade>>(
      stream: db.watchSkillGradesForAthlete(athlete.id),
      builder: (context, snap) {
        final sessions = groupGradings(snap.data ?? const []);
        final last = sessions.isEmpty ? null : sessions.first;
        final program = last == null ? null : buildSkillProgram(last.values);
        return SectionCard(
          icon: Icons.grade_outlined,
          title: 'Skill grades',
          subtitle: last == null
              ? 'Grade hitting, throwing, fielding and more to build a '
                    'development program.'
              : 'Tap a grading to see the program and changes.',
          trailing: FilledButton.tonalIcon(
            key: const Key('grade-skills'),
            onPressed: () => openSkillGrading(context, athlete, last),
            icon: const Icon(Icons.add),
            label: const Text('Grade'),
          ),
          child: last == null
              ? null
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (program != null && !program.isEmpty) ...[
                      const Text(
                        'Working on',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: Space.xs),
                      Wrap(
                        spacing: Space.sm,
                        runSpacing: Space.sm,
                        children: [
                          for (final g in program.focus)
                            Pill(
                              text: skillById(g.skillId)!.name,
                              color: AppColors.warning,
                            ),
                        ],
                      ),
                      const SizedBox(height: Space.sm),
                    ],
                    for (var i = 0; i < sessions.length && i < 6; i++)
                      _GradingRow(
                        athlete: athlete,
                        grading: sessions[i],
                        previous: i + 1 < sessions.length
                            ? sessions[i + 1]
                            : null,
                      ),
                  ],
                ),
        );
      },
    );
  }
}

class _GradingRow extends StatelessWidget {
  const _GradingRow({
    required this.athlete,
    required this.grading,
    this.previous,
  });

  final Athlete athlete;
  final SkillGrading grading;
  final SkillGrading? previous;

  @override
  Widget build(BuildContext context) {
    final scale = grading.scale;
    final delta = previous == null ? null : grading.average - previous!.average;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(formatDate(grading.gradedOn)),
      subtitle: Text(
        '${grading.rows.length} skills · ${scale.code}',
        style: const TextStyle(color: AppColors.textSecondary),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (delta != null && delta.round() != 0)
            Padding(
              padding: const EdgeInsets.only(right: Space.sm),
              child: Pill(
                text:
                    (delta > 0 ? '+' : '') +
                    (scale == GradeScale.scout
                        ? delta.round().toString()
                        : (delta / 15).toStringAsFixed(1)),
                color: delta > 0 ? AppColors.success : AppColors.danger,
              ),
            ),
          Text(
            showOnScale(scale, grading.average),
            style: const TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        ],
      ),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => SkillResultScreen(
            athleteId: athlete.id,
            sessionId: grading.sessionId,
          ),
        ),
      ),
    );
  }
}
