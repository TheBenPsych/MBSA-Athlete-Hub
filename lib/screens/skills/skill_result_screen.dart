import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../export/export_actions.dart';
import '../../export/pdf_reports.dart';
import '../../skills/grading.dart';
import '../../skills/sessions.dart';
import '../../skills/skill_library.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../programs/start_program.dart';

/// Grades from one session, change since the last one, and the program.
class SkillResultScreen extends StatelessWidget {
  const SkillResultScreen({
    super.key,
    required this.athleteId,
    required this.sessionId,
  });

  final int athleteId;
  final String sessionId;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    return StreamBuilder<Athlete?>(
      stream: db.watchAthlete(athleteId),
      builder: (context, aSnap) => StreamBuilder<List<SkillGrade>>(
        stream: db.watchSkillGradesForAthlete(athleteId),
        builder: (context, snap) {
          final athlete = aSnap.data;
          if (athlete == null || !snap.hasData) {
            return Scaffold(
              appBar: AppBar(title: const Text('Skill grades')),
              body: const Center(child: CircularProgressIndicator()),
            );
          }
          final sessions = groupGradings(snap.data!);
          final i = sessions.indexWhere((s) => s.sessionId == sessionId);
          if (i < 0) {
            return Scaffold(
              appBar: AppBar(title: const Text('Skill grades')),
              body: const EmptyState(
                icon: Icons.delete_outline,
                title: 'Grading deleted',
                message: 'This grading is no longer saved.',
              ),
            );
          }
          final now = sessions[i];
          final before = i + 1 < sessions.length ? sessions[i + 1] : null;
          return _Result(athlete: athlete, now: now, before: before);
        },
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result({required this.athlete, required this.now, this.before});

  final Athlete athlete;
  final SkillGrading now;
  final SkillGrading? before;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    final program = buildSkillProgram(now.values);
    final scale = now.scale;
    final areas = areasFor(athlete.sportId);
    final grades = {for (final g in now.values) g.skillId: g};
    final avgNow = areaAverages(now.values);
    final avgBefore = before == null
        ? const <String, double>{}
        : areaAverages(before!.values);
    return Scaffold(
      appBar: AppBar(
        title: Text('${athlete.firstName}: skill grades'),
        actions: [
          if (program.drills.isNotEmpty)
            StartProgramButton(
              athleteId: athlete.id,
              kind: 'skill',
              sourceRef: now.sessionId,
              title: 'Skill development program',
            ),
          IconButton(
            tooltip: 'Print or save program',
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: () => showPdfActions(
              context,
              title: '${athlete.fullName} development program',
              fileName:
                  'MBSA-${athlete.firstName}-${athlete.lastName}-'
                          'development.pdf'
                      .replaceAll(' ', '-'),
              build: () async => skillProgramPdf(athlete, now, before, program),
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (v) async {
              if (v != 'delete') return;
              final ok = await showDialog<bool>(
                context: context,
                builder: (c) => AlertDialog(
                  title: const Text('Delete this grading?'),
                  content: Text(
                    'All ${now.rows.length} grades from '
                    '${formatDate(now.gradedOn)} are removed.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(c, false),
                      child: const Text('Keep'),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.danger,
                      ),
                      onPressed: () => Navigator.pop(c, true),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );
              if (ok == true) {
                await db.deleteSkillGrading(now.sessionId);
                if (context.mounted) Navigator.of(context).pop();
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'delete', child: Text('Delete grading')),
            ],
          ),
        ],
      ),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            Text(
              '${formatDate(now.gradedOn)} · ${scale.label}',
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: Space.sm),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    value: showOnScale(scale, now.average),
                    label: 'Overall (${now.rows.length} skills)',
                  ),
                ),
                if (before != null)
                  Expanded(
                    child: StatTile(
                      value: _signed(scale, now.average - before!.average),
                      label: 'Since ${formatDate(before!.gradedOn)}',
                    ),
                  ),
              ],
            ),
            if (before != null && before!.scale != scale)
              Padding(
                padding: const EdgeInsets.only(top: Space.sm),
                child: Text(
                  'The last grading used the ${before!.scale.label}. It is '
                  'converted for this comparison; the saved grades are not '
                  'changed.',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ),
            const SizedBox(height: Space.lg),
            SectionCard(
              icon: Icons.flag_outlined,
              title: 'Development program',
              subtitle: program.isEmpty
                  ? 'Every graded skill is at the top of the scale.'
                  : '4 weeks, 3 short sessions a week. Weeks 1-2 build the '
                        'skill, weeks 3-4 take it to game speed. Grade again '
                        'after week 4.',
              child: program.isEmpty
                  ? null
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Focus', style: text.titleSmall),
                        const SizedBox(height: Space.xs),
                        Wrap(
                          spacing: Space.sm,
                          runSpacing: Space.sm,
                          children: [
                            for (final g in program.focus)
                              Pill(
                                text:
                                    '${skillById(g.skillId)!.name} '
                                    '${g.value}',
                                color: AppColors.warning,
                              ),
                          ],
                        ),
                        if (program.strengths.isNotEmpty) ...[
                          const SizedBox(height: Space.md),
                          Text('Strengths to keep', style: text.titleSmall),
                          const SizedBox(height: Space.xs),
                          Wrap(
                            spacing: Space.sm,
                            runSpacing: Space.sm,
                            children: [
                              for (final g in program.strengths)
                                Pill(
                                  text:
                                      '${skillById(g.skillId)!.name} '
                                      '${g.value}',
                                  color: AppColors.success,
                                ),
                            ],
                          ),
                        ],
                        for (final phase in const [
                          'Weeks 1-2',
                          'Weeks 3-4',
                        ]) ...[
                          const SizedBox(height: Space.md),
                          Text(
                            '$phase: ${phase == 'Weeks 1-2' ? 'Build the skill' : 'Game speed'}',
                            style: text.titleSmall?.copyWith(
                              color: AppColors.accentAlt,
                            ),
                          ),
                          for (final d in program.drills.where(
                            (d) => d.weeks == phase,
                          ))
                            Padding(
                              padding: const EdgeInsets.only(top: Space.sm),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${d.drill.name} (${d.skill.name})',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    d.drill.how,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ],
                    ),
            ),
            const SizedBox(height: Space.md),
            for (final area in areas)
              if (area.skills.any((s) => grades.containsKey(s.id))) ...[
                SectionCard(
                  icon: Icons.sports_baseball_outlined,
                  title: area.name,
                  subtitle: avgBefore[area.id] == null
                      ? 'Average ${showOnScale(scale, avgNow[area.id]!)}'
                      : 'Average ${showOnScale(scale, avgNow[area.id]!)} '
                            '(${_signed(scale, avgNow[area.id]! - avgBefore[area.id]!)})',
                  child: Column(
                    children: [
                      for (final s in area.skills)
                        if (grades[s.id] != null)
                          _SkillRow(
                            skill: s,
                            grade: grades[s.id]!,
                            change: before == null
                                ? null
                                : skillChange(now.values, before!.values, s.id),
                          ),
                    ],
                  ),
                ),
                const SizedBox(height: Space.md),
              ],
            if (now.note.isNotEmpty)
              SectionCard(
                icon: Icons.sticky_note_2_outlined,
                title: 'Note',
                child: Text(now.note),
              ),
            const SizedBox(height: Space.xl),
          ],
        ),
      ),
    );
  }
}

/// A change on the 20 to 80 scale, shown on [scale] with a sign.
String _signed(GradeScale scale, double scoutDelta) {
  final v = scale == GradeScale.scout
      ? scoutDelta.round().toString()
      : (scoutDelta / 15).toStringAsFixed(1);
  return scoutDelta > 0 ? '+$v' : v;
}

class _SkillRow extends StatelessWidget {
  const _SkillRow({required this.skill, required this.grade, this.change});

  final SkillDef skill;
  final SkillGradeValue grade;
  final double? change;

  @override
  Widget build(BuildContext context) {
    final up = (change ?? 0) > 0, down = (change ?? 0) < 0;
    // Bar shows the grade on the 20 to 80 range.
    final fill = ((grade.normalized - 20) / 60).clamp(0.04, 1.0);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.xs + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(skill.name)),
              if (change != null && change != 0)
                Padding(
                  padding: const EdgeInsets.only(right: Space.sm),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        up ? Icons.arrow_upward : Icons.arrow_downward,
                        size: 14,
                        color: up ? AppColors.success : AppColors.danger,
                      ),
                      Text(
                        _signed(grade.scale, change!),
                        style: TextStyle(
                          fontSize: 12,
                          color: up ? AppColors.success : AppColors.danger,
                        ),
                      ),
                    ],
                  ),
                ),
              if (!up && !down && change != null)
                const Padding(
                  padding: EdgeInsets.only(right: Space.sm),
                  child: Text(
                    'same',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              Text(
                '${grade.value}',
                style: const TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(Radii.pill),
            child: LinearProgressIndicator(
              value: fill,
              minHeight: 6,
              color: AppColors.accent,
              backgroundColor: AppColors.surfaceRaised,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            gradeLabel(grade.scale, grade.value),
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
