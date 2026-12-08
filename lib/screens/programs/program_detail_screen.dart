import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../programs/programs.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../athletes/athlete_detail_screen.dart' show confirmDelete;
import '../skills/skill_grade_screen.dart';
import '../skills/skill_result_screen.dart';
import '../testing/fms_entry_screen.dart';
import '../testing/fms_result_screen.dart';

/// One started program: sessions done, the coach's own drills and notes.
class ProgramDetailScreen extends StatelessWidget {
  const ProgramDetailScreen({super.key, required this.programId});

  final int programId;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    return StreamBuilder<AssignedProgram?>(
      stream: db.watchProgram(programId),
      builder: (context, snap) {
        final p = snap.data;
        if (p == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Program')),
            body: Center(
              child: snap.connectionState == ConnectionState.waiting
                  ? const CircularProgressIndicator()
                  : const Text('This program was deleted.'),
            ),
          );
        }
        return StreamBuilder<Athlete?>(
          stream: db.watchAthlete(p.athleteId),
          builder: (context, aSnap) {
            final a = aSnap.data;
            if (a == null) {
              return Scaffold(
                appBar: AppBar(title: Text(p.title)),
                body: const Center(child: CircularProgressIndicator()),
              );
            }
            return _Body(program: p, athlete: a);
          },
        );
      },
    );
  }
}

class _Body extends StatefulWidget {
  const _Body({required this.program, required this.athlete});

  final AssignedProgram program;
  final Athlete athlete;

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  late final _drills = TextEditingController(text: widget.program.coachDrills);
  late final _notes = TextEditingController(text: widget.program.notes);
  bool _dirty = false;

  AssignedProgram get p => widget.program;

  @override
  void dispose() {
    _drills.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _sessions(int delta) async {
    final total = p.weeks * p.sessionsPerWeek;
    final v = (p.sessionsDone + delta).clamp(0, total);
    await AppScope.of(context)
        .updateProgram(p.id, AssignedProgramsCompanion(sessionsDone: Value(v)));
  }

  Future<void> _saveText() async {
    await AppScope.of(context).updateProgram(
      p.id,
      AssignedProgramsCompanion(
        coachDrills: Value(_drills.text.trim()),
        notes: Value(_notes.text.trim()),
      ),
    );
    if (!mounted) return;
    setState(() => _dirty = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Saved')));
  }

  Future<void> _openPlan() async {
    final db = AppScope.of(context);
    final nav = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (p.kind == 'fms') {
      final screen = await db.fmsBySyncId(p.sourceRef);
      if (screen == null) {
        messenger.showSnackBar(
          const SnackBar(content: Text('That FMS screen was deleted.')),
        );
        return;
      }
      final previous = await db.latestFmsBefore(screen.athleteId, screen.id);
      nav.push(
        MaterialPageRoute<void>(
          builder: (_) => FmsResultScreen(
            athlete: widget.athlete,
            screen: screen,
            previous: previous,
          ),
        ),
      );
    } else {
      nav.push(
        MaterialPageRoute<void>(
          builder: (_) =>
              SkillResultScreen(athleteId: p.athleteId, sessionId: p.sourceRef),
        ),
      );
    }
  }

  void _recheck() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => p.kind == 'fms'
            ? FmsEntryScreen(athlete: widget.athlete)
            : SkillGradeScreen(athlete: widget.athlete),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    final prog = programProgress(p, DateTime.now());
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.athlete.fullName),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) async {
              if (v == 'delete') {
                final ok = await confirmDelete(context, 'this program');
                if (!ok || !context.mounted) return;
                await db.deleteProgram(p.id);
                if (context.mounted) Navigator.of(context).pop();
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'delete', child: Text('Delete program')),
            ],
          ),
        ],
      ),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            Text(p.title, style: text.headlineSmall),
            const SizedBox(height: Space.xs),
            Text(
              'Started ${formatDate(p.startedOn)} · '
              '${prog.finished ? 'Finished ${formatDate(p.finishedOn!)}' : 'Week ${prog.week} of ${p.weeks}'}',
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            if (prog.recheckDue) ...[
              const SizedBox(height: Space.md),
              Card(
                color: AppColors.accent.withValues(alpha: 0.12),
                child: ListTile(
                  leading: const Icon(Icons.flag, color: AppColors.accent),
                  title: Text('Time to ${recheckLabel(p.kind).toLowerCase()}'),
                  subtitle: const Text(
                    'See what improved, then start the next program.',
                  ),
                  trailing: FilledButton(
                    onPressed: _recheck,
                    child: const Text('Start'),
                  ),
                ),
              ),
            ],
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.check_circle_outline,
              title: 'Sessions done',
              subtitle:
                  '${p.sessionsPerWeek} a week for ${p.weeks} weeks. '
                  'Tap + after each session.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${prog.done}',
                        key: const Key('sessions-done'),
                        style: kStatNumberStyle,
                      ),
                      Text(
                        ' / ${prog.total}',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 20,
                        ),
                      ),
                      const Spacer(),
                      IconButton.outlined(
                        tooltip: 'Undo one',
                        onPressed: prog.done == 0 ? null : () => _sessions(-1),
                        icon: const Icon(Icons.remove),
                      ),
                      const SizedBox(width: Space.sm),
                      IconButton.filled(
                        key: const Key('session-plus'),
                        tooltip: 'One more session done',
                        onPressed: prog.done >= prog.total
                            ? null
                            : () => _sessions(1),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: prog.fraction,
                      minHeight: 8,
                      color: AppColors.accent,
                      backgroundColor: AppColors.surfaceRaised,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            OutlinedButton.icon(
              key: const Key('open-plan'),
              onPressed: _openPlan,
              icon: const Icon(Icons.list_alt),
              label: const Text('Open the full plan (print from there)'),
            ),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.edit_note,
              title: 'Your drills and notes',
              subtitle: 'Add your own drills to this athlete\'s plan.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  TextField(
                    key: const Key('coach-drills'),
                    controller: _drills,
                    minLines: 3,
                    maxLines: 10,
                    onChanged: (_) => setState(() => _dirty = true),
                    decoration: const InputDecoration(
                      labelText: 'Extra drills (one per line)',
                      hintText: 'Tee work, 3 x 10 middle-away\nBand pull-aparts 2 x 15',
                    ),
                  ),
                  const SizedBox(height: Space.sm),
                  TextField(
                    controller: _notes,
                    minLines: 2,
                    maxLines: 6,
                    onChanged: (_) => setState(() => _dirty = true),
                    decoration: const InputDecoration(labelText: 'Notes'),
                  ),
                  const SizedBox(height: Space.sm),
                  FilledButton(
                    key: const Key('save-program-text'),
                    onPressed: _dirty ? _saveText : null,
                    child: const Text('Save'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            if (p.finishedOn == null)
              TextButton.icon(
                key: const Key('finish-program'),
                onPressed: () => db.updateProgram(
                  p.id,
                  AssignedProgramsCompanion(
                    finishedOn: Value(dateOnly(DateTime.now())),
                  ),
                ),
                icon: const Icon(Icons.done_all),
                label: const Text('Mark program finished'),
              )
            else
              TextButton.icon(
                onPressed: () => db.updateProgram(
                  p.id,
                  const AssignedProgramsCompanion(finishedOn: Value(null)),
                ),
                icon: const Icon(Icons.replay),
                label: const Text('Not finished, keep it running'),
              ),
          ],
        ),
      ),
    );
  }
}
