import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/database.dart';
import '../../export/export_actions.dart';
import '../../export/pdf_reports.dart';
import '../../fms/fms.dart';
import '../../photos/photos.dart';
import '../../programs/programs.dart';
import '../../reports/report_card.dart';
import '../../skills/grading.dart';
import '../../skills/sessions.dart';
import '../../skills/skill_library.dart';
import '../../theme/app_theme.dart';
import '../../today/today.dart';

String _file(Athlete a, String what) =>
    'MBSA-${a.firstName}-${a.lastName}-$what.pdf'.replaceAll(' ', '-');

Future<List<TestStory>> _stories(
  AppDatabase db,
  Athlete a, {
  DateTime? since,
}) async => testStories(
  athlete: a,
  mine: await db.resultsForAthlete(a.id),
  everyone: await db.allResults(),
  athletes: await db.allAthletes(),
  since: since,
);

String? _skillLine(List<SkillGrading> gradings) {
  if (gradings.isEmpty) return null;
  final now = gradings.first;
  return 'Skill grade ${showOnScale(now.scale, now.average)} on the '
      '${now.scale.code} scale (${now.gradedOn.month}/${now.gradedOn.day}/'
      '${now.gradedOn.year})';
}

/// Opens print / save / share for the player card.
Future<void> openPlayerCard(BuildContext context, Athlete a) async {
  final db = AppScope.of(context);
  await showPdfActions(
    context,
    title: '${a.firstName} player card',
    fileName: _file(a, 'player-card'),
    build: () async {
      final screens = await db.fmsForAthlete(a.id);
      final gradings = groupGradings(
        await db.watchSkillGradesForAthlete(a.id).first,
      );
      return playerCardPdf(
        athlete: a,
        stories: await _stories(db, a),
        latestFms: screens.isEmpty ? null : screens.first,
        skillSummary: _skillLine(gradings),
        photo: photoBytes(await db.photoFor(a.id)),
      );
    },
  );
}

/// Asks for the period and a message, then opens the parent report.
Future<void> openParentReport(BuildContext context, Athlete a) async {
  final db = AppScope.of(context);
  final choice = await showDialog<(ReportPeriod, String)>(
    context: context,
    builder: (_) => _ReportDialog(athlete: a),
  );
  if (choice == null || !context.mounted) return;
  final (period, message) = choice;
  await showPdfActions(
    context,
    title: '${a.firstName} progress report',
    fileName: _file(a, 'progress-report'),
    build: () async {
      final now = DateTime.now();
      final since = period.since(now);
      final stories = await _stories(db, a, since: since);
      final screens = await db.fmsForAthlete(a.id);
      final gradings = groupGradings(
        await db.watchSkillGradesForAthlete(a.id).first,
      );
      final programs = (await db.allPrograms())
          .where((p) => p.athleteId == a.id && p.finishedOn == null)
          .toList();
      final steps = <String>[
        if (gradings.isNotEmpty)
          for (final f in buildSkillProgram(gradings.first.values).focus)
            if (skillById(f.skillId) != null)
              '${skillById(f.skillId)!.name} (skill)',
        if (screens.isNotEmpty)
          for (final t in fmsFocus(screens.first.toScores()))
            '${t.label} (movement)',
      ];
      String? skillsLine = _skillLine(gradings);
      if (skillsLine != null && gradings.length > 1) {
        final change = gradings.first.average - gradings[1].average;
        skillsLine +=
            '. ${change >= 0 ? 'Up' : 'Down'} '
            '${showOnScale(gradings.first.scale, change.abs())} since the '
            'grading before.';
      }
      String? programLine;
      if (programs.isNotEmpty) {
        final p = programs.first;
        final prog = programProgress(p, now);
        programLine =
            '${p.title}: ${prog.done} of ${prog.total} sessions done '
            '(week ${prog.week} of ${p.weeks}).';
      }
      DateTime? nextRetest;
      if (stories.isNotEmpty) {
        final last = stories
            .map((s) => s.latestOn)
            .reduce((x, y) => x.isAfter(y) ? x : y);
        nextRetest = last.add(Duration(days: 7 * await loadRetestWeeks(db)));
      }
      return parentReportPdf(
        athlete: a,
        periodLabel: period.label,
        stories: stories,
        coachMessage: message,
        fmsNow: screens.isEmpty ? null : screens.first,
        fmsBefore: screens.length > 1 ? screens[1] : null,
        skillsLine: skillsLine,
        nextSteps: steps,
        programLine: programLine,
        nextRetest: nextRetest,
      );
    },
  );
}

class _ReportDialog extends StatefulWidget {
  const _ReportDialog({required this.athlete});

  final Athlete athlete;

  @override
  State<_ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends State<_ReportDialog> {
  ReportPeriod _period = ReportPeriod.days90;
  final _message = TextEditingController();

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Progress report for ${widget.athlete.firstName}\'s family'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Compare with'),
              const SizedBox(height: Space.xs),
              Wrap(
                spacing: Space.sm,
                runSpacing: Space.sm,
                children: [
                  for (final p in ReportPeriod.values)
                    ChoiceChip(
                      key: Key('period-${p.name}'),
                      label: Text(p.label),
                      selected: _period == p,
                      onSelected: (_) => setState(() => _period = p),
                    ),
                ],
              ),
              const SizedBox(height: Space.md),
              TextField(
                key: const Key('coach-message'),
                controller: _message,
                minLines: 3,
                maxLines: 8,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Message to the family (optional)',
                  hintText:
                      'For example: Great work ethic this month. Keep doing '
                      'the band routine at home.',
                ),
              ),
              const SizedBox(height: Space.sm),
              const Text(
                'Injuries, coach notes and contact details are never put on '
                'this report.',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('make-report'),
          onPressed: () => Navigator.pop(context, (_period, _message.text)),
          child: const Text('Make report'),
        ),
      ],
    );
  }
}
