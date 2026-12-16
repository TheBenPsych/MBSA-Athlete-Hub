import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../programs/programs.dart';
import '../../skills/sessions.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../testing/test_picker.dart';
import 'program_detail_screen.dart';
import 'start_program.dart';

/// Programs tab: every started program, running ones first.
class ProgramsScreen extends StatefulWidget {
  const ProgramsScreen({super.key});

  @override
  State<ProgramsScreen> createState() => _ProgramsScreenState();
}

class _ProgramsScreenState extends State<ProgramsScreen> {
  bool _showFinished = false;

  Future<void> _start() async {
    final db = AppScope.of(context);
    final athlete = await pickAthlete(context);
    if (athlete == null || !mounted) return;
    final screens = await db.fmsForAthlete(athlete.id);
    final gradings = groupGradings(
      await db.watchSkillGradesForAthlete(athlete.id).first,
    );
    if (!mounted) return;
    final options = <(String, String, String, String)>[
      // kind, sourceRef, title, subtitle
      if (screens.isNotEmpty)
        (
          'fms',
          screens.first.syncId,
          'FMS corrective program',
          'From the screen on ${formatDate(screens.first.screenedOn)} '
              '(total ${screens.first.toScores().total})',
        ),
      if (gradings.isNotEmpty)
        (
          'skill',
          gradings.first.sessionId,
          'Skill development program',
          'From the grading on ${formatDate(gradings.first.gradedOn)}',
        ),
    ];
    if (options.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${athlete.firstName} needs an FMS screen or a skill grading '
            'first. Open their page to add one.',
          ),
        ),
      );
      return;
    }
    final pick = await showModalBottomSheet<(String, String, String, String)>(
      context: context,
      showDragHandle: true,
      builder: (c) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                'Start a program for ${athlete.fullName}',
                style: Theme.of(c).textTheme.titleMedium,
              ),
            ),
            for (final o in options)
              ListTile(
                key: Key('start-${o.$1}'),
                leading: Icon(
                  o.$1 == 'fms'
                      ? Icons.accessibility_new
                      : Icons.sports_baseball_outlined,
                  color: AppColors.accentAlt,
                ),
                title: Text(o.$3),
                subtitle: Text(o.$4),
                onTap: () => Navigator.pop(c, o),
              ),
          ],
        ),
      ),
    );
    if (pick == null || !mounted) return;
    await startProgram(
      context,
      athleteId: athlete.id,
      kind: pick.$1,
      sourceRef: pick.$2,
      title: pick.$3,
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'start-program',
        onPressed: _start,
        icon: const Icon(Icons.play_arrow),
        label: const Text('Start a program'),
      ),
      body: StreamBuilder<List<Athlete>>(
        stream: db.watchAthletes(includeArchived: true),
        builder: (context, aSnap) => StreamBuilder<List<AssignedProgram>>(
          stream: db.watchPrograms(),
          builder: (context, snap) {
            if (!snap.hasData || !aSnap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final names = {for (final a in aSnap.data!) a.id: a};
            final all = snap.data!
                .where((p) => names[p.athleteId] != null)
                .toList();
            if (all.isEmpty) {
              return EmptyState(
                icon: Icons.fitness_center_outlined,
                title: 'No programs running',
                message:
                    'Start one from an FMS screen or a skill grading. '
                    'Then tap + after each session to track it.',
                actionLabel: 'Start a program',
                onAction: _start,
              );
            }
            final today = DateTime.now();
            final running = all.where((p) => p.finishedOn == null).toList()
              ..sort((a, b) {
                final da = programProgress(a, today).recheckDue ? 0 : 1;
                final dbb = programProgress(b, today).recheckDue ? 0 : 1;
                return da != dbb
                    ? da - dbb
                    : a.startedOn.compareTo(b.startedOn);
              });
            final finished = all.where((p) => p.finishedOn != null).toList();
            final due = running
                .where((p) => programProgress(p, today).recheckDue)
                .length;
            return PageBody(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  Space.lg,
                  Space.lg,
                  Space.lg,
                  96,
                ),
                children: [
                  Text('Programs', style: text.headlineSmall),
                  const SizedBox(height: Space.xs),
                  Text(
                    '${running.length} running'
                    '${due > 0 ? ' · $due ready to re-check' : ''}',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: Space.md),
                  for (final p in running)
                    _ProgramTile(program: p, athlete: names[p.athleteId]!),
                  if (finished.isNotEmpty)
                    TextButton(
                      onPressed: () =>
                          setState(() => _showFinished = !_showFinished),
                      child: Text(
                        _showFinished
                            ? 'Hide finished'
                            : 'Show finished (${finished.length})',
                      ),
                    ),
                  if (_showFinished)
                    for (final p in finished)
                      _ProgramTile(program: p, athlete: names[p.athleteId]!),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProgramTile extends StatelessWidget {
  const _ProgramTile({required this.program, required this.athlete});

  final AssignedProgram program;
  final Athlete athlete;

  @override
  Widget build(BuildContext context) {
    final p = program;
    final prog = programProgress(p, DateTime.now());
    return Card(
      margin: const EdgeInsets.only(bottom: Space.sm),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: Key('program-${p.id}'),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ProgramDetailScreen(programId: p.id),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Space.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AthleteAvatar(
                    initials: athlete.initials,
                    athleteId: athlete.id,
                    size: 36,
                  ),
                  const SizedBox(width: Space.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          athlete.fullName,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          p.title,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (prog.finished)
                    Pill(text: 'Finished', color: AppColors.success)
                  else if (prog.recheckDue)
                    Pill(text: recheckLabel(p.kind), color: AppColors.accent)
                  else
                    Pill(
                      text: 'Week ${prog.week} of ${p.weeks}',
                      color: AppColors.accentAlt,
                    ),
                ],
              ),
              const SizedBox(height: Space.sm),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: prog.fraction,
                        minHeight: 6,
                        color: AppColors.accent,
                        backgroundColor: AppColors.surfaceRaised,
                      ),
                    ),
                  ),
                  const SizedBox(width: Space.sm),
                  Text(
                    '${prog.done}/${prog.total} sessions',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
