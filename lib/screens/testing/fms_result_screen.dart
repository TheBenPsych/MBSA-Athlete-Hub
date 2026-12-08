import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../export/export_actions.dart';
import '../../export/pdf_reports.dart';
import '../../fms/fms.dart';
import '../../fms/fms_program.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../athletes/athlete_detail_screen.dart' show confirmDelete;
import '../programs/start_program.dart';
import 'fms_guide_screen.dart';

/// Scores, flags and the corrective program for one screen.
class FmsResultScreen extends StatelessWidget {
  const FmsResultScreen({
    super.key,
    required this.athlete,
    required this.screen,
    this.previous,
  });

  final Athlete athlete;
  final FmsScreen screen;
  final FmsScreen? previous;

  Color _scoreColor(int v) => switch (v) {
    0 => AppColors.danger,
    1 => AppColors.warning,
    2 => AppColors.textPrimary,
    _ => AppColors.success,
  };

  @override
  Widget build(BuildContext context) {
    final s = screen.toScores();
    final prev = previous?.toScores();
    final flags = fmsFlags(s);
    final program = buildFmsProgram(s);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('FMS · ${athlete.fullName}'),
        actions: [
          StartProgramButton(
            athleteId: athlete.id,
            kind: 'fms',
            sourceRef: screen.syncId,
            title: 'FMS corrective program',
          ),
          IconButton(
            tooltip: 'Print or save program',
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: () => showPdfActions(
              context,
              title: 'FMS program for ${athlete.fullName}',
              fileName:
                  'MBSA-${athlete.firstName}-${athlete.lastName}-FMS-program.pdf'
                      .replaceAll(' ', '-'),
              build: () => fmsProgramPdf(athlete, screen),
            ),
          ),
          IconButton(
            tooltip: 'Delete screen',
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final ok = await confirmDelete(context, 'this screen');
              if (!ok || !context.mounted) return;
              await AppScope.of(context).deleteFmsScreen(screen.id);
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Space.lg),
                child: Row(
                  children: [
                    Text(
                      '${s.total}',
                      style: kStatNumberStyle.copyWith(fontSize: 56),
                    ),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('out of 21', style: text.titleMedium),
                          Text(
                            [
                              formatDate(screen.screenedOn),
                              if (prev != null)
                                '${s.total - prev.total >= 0 ? '+' : ''}'
                                    '${s.total - prev.total} since '
                                    '${formatDate(previous!.screenedOn)}',
                            ].join(' · '),
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: Space.md),
            for (final f in flags)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.sm),
                child: _FlagBanner(flag: f),
              ),
            const SizedBox(height: Space.sm),
            SectionCard(
              icon: Icons.format_list_numbered,
              title: 'Scores',
              subtitle: 'Tap a test to see what it checks and how to fix it.',
              child: Column(
                children: [
                  for (final t in FmsTest.values)
                    InkWell(
                      onTap: () => showFmsInfo(context, t),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(right: Space.sm),
                                  child: Icon(
                                    Icons.info_outline,
                                    size: 18,
                                    color: AppColors.accentAlt,
                                  ),
                                ),
                                Expanded(child: Text(t.label)),
                                if (t.bilateral)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      right: Space.md,
                                    ),
                                    child: Text(
                                      'R ${s.sides(t).$2} · L ${s.sides(t).$1}',
                                      style: TextStyle(
                                        color: s.isAsymmetric(t)
                                            ? AppColors.warning
                                            : AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                if (s.clearingPain(t))
                                  const Padding(
                                    padding: EdgeInsets.only(right: Space.sm),
                                    child: Pill(
                                      text: 'clearing pain',
                                      color: AppColors.danger,
                                    ),
                                  ),
                                SizedBox(
                                  width: 28,
                                  child: Text(
                                    '${s.score(t)}',
                                    textAlign: TextAlign.end,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 18,
                                      color: _scoreColor(s.score(t)),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (screen.comment(t).isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 26,
                                  top: 2,
                                ),
                                child: Text(
                                  screen.comment(t),
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  if (screen.ankleMobilityL != null ||
                      screen.ankleMobilityR != null ||
                      screen.tibiaHeight != null ||
                      screen.handLength != null)
                    Padding(
                      padding: const EdgeInsets.only(top: Space.sm),
                      child: Text(
                        [
                          if (screen.ankleMobilityR != null ||
                              screen.ankleMobilityL != null)
                            'Ankle mobility: R ${screen.ankleMobilityR ?? '-'}, '
                                'L ${screen.ankleMobilityL ?? '-'}',
                          if (screen.tibiaHeight != null)
                            'Tibia ${screen.tibiaHeight} in',
                          if (screen.handLength != null)
                            'Hand ${screen.handLength} in',
                        ].join(' · '),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            _ProgramView(program: program),
            if (screen.notes.isNotEmpty) ...[
              const SizedBox(height: Space.md),
              SectionCard(
                icon: Icons.sticky_note_2_outlined,
                title: 'Notes',
                child: Text(screen.notes),
              ),
            ],
            const SizedBox(height: Space.md),
            const Text(
              'This program is a coaching guide, not medical advice. '
              'Anyone with pain should see a medical professional.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: Space.xl),
          ],
        ),
      ),
    );
  }
}

class _FlagBanner extends StatelessWidget {
  const _FlagBanner({required this.flag});
  final FmsFlag flag;

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (flag.level) {
      FlagLevel.stop => (AppColors.danger, Icons.report_outlined),
      FlagLevel.caution => (AppColors.warning, Icons.warning_amber_rounded),
      FlagLevel.info => (AppColors.success, Icons.check_circle_outline),
    };
    return Container(
      padding: const EdgeInsets.all(Space.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(Radii.md),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: Space.sm + 4),
          Expanded(child: Text(flag.message)),
        ],
      ),
    );
  }
}

class _ProgramView extends StatelessWidget {
  const _ProgramView({required this.program});
  final FmsProgram program;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SectionCard(
      icon: Icons.fitness_center,
      title: 'Program from this screen',
      subtitle: program.summary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (program.swaps.isNotEmpty) ...[
            Text(
              'Lift swaps',
              style: text.titleSmall?.copyWith(color: AppColors.accent),
            ),
            const SizedBox(height: Space.xs),
            for (final w in program.swaps)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: w.avoid,
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const TextSpan(text: '  →  '),
                      TextSpan(
                        text: w.instead,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(
                        text: '  (${w.reason})',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: Space.md),
          ],
          for (final week in program.weeks)
            Theme(
              data: Theme.of(context)
                  .copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                initiallyExpanded: week.week == 1,
                title: Text(
                  'Week ${week.week}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  week.focus,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
                children: [
                  for (final b in week.blocks)
                    Padding(
                      padding: const EdgeInsets.only(bottom: Space.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            b.title,
                            style: const TextStyle(
                              color: AppColors.accentAlt,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (b.note != null)
                            Text(
                              b.note!,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          for (final e in b.exercises)
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      e.note == null
                                          ? e.name
                                          : '${e.name} (${e.note})',
                                    ),
                                  ),
                                  const SizedBox(width: Space.sm),
                                  Text(
                                    e.dose,
                                    style: const TextStyle(
                                      color: AppColors.accent,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
