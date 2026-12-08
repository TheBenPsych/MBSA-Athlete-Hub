import 'package:material_ui/material_ui.dart';

import '../../care/care.dart';
import '../../data/app_scope.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import 'care_forms.dart';

/// A small colored badge for an athlete's availability.
class AvailabilityPill extends StatelessWidget {
  const AvailabilityPill(this.availability, {super.key});

  final Availability availability;

  @override
  Widget build(BuildContext context) =>
      Pill(text: availability.label, color: availability.color);
}

/// Profile card: can the athlete train, and their injury history.
class AvailabilityCard extends StatelessWidget {
  const AvailabilityCard({super.key, required this.athlete});

  final Athlete athlete;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    return StreamBuilder<List<Injury>>(
      stream: db.watchInjuriesForAthlete(athlete.id),
      builder: (context, snap) {
        final all = snap.data ?? const <Injury>[];
        final open = all.where((i) => i.status != 'cleared').toList();
        final cleared = all.where((i) => i.status == 'cleared').toList();
        final availability = availabilityFrom(open);
        return SectionCard(
          icon: Icons.healing_outlined,
          title: 'Availability',
          subtitle: open.isEmpty
              ? 'No open injuries. Log one if something is sore or hurt.'
              : 'Open injuries below. Set one to Cleared when healed.',
          trailing: AvailabilityPill(availability),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final i in open) _InjuryTile(injury: i),
              if (cleared.isNotEmpty)
                Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    title: Text(
                      'Past injuries (${cleared.length})',
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                    children: [for (final i in cleared) _InjuryTile(injury: i)],
                  ),
                ),
              const SizedBox(height: Space.xs),
              OutlinedButton.icon(
                key: const Key('log-injury'),
                onPressed: () =>
                    showInjuryForm(context, db, athleteId: athlete.id),
                icon: const Icon(Icons.add),
                label: const Text('Log injury'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InjuryTile extends StatelessWidget {
  const _InjuryTile({required this.injury});

  final Injury injury;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final s = injuryStatus(injury.status);
    final details = [
      'Since ${formatDate(injury.startedOn)}',
      if (injury.status == 'cleared' && injury.clearedOn != null)
        'cleared ${formatDate(injury.clearedOn!)}'
      else if (injury.expectedReturn != null)
        'back ${formatDate(injury.expectedReturn!)}',
    ].join(', ');
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(s.icon, color: s.color),
      title: Text(
        injury.bodyPart,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        [
          details,
          if (injury.restrictions.isNotEmpty) injury.restrictions,
        ].join('\n'),
        style: const TextStyle(color: AppColors.textSecondary),
      ),
      isThreeLine: injury.restrictions.isNotEmpty,
      trailing: Pill(text: s.label, color: s.color),
      onTap: () => showInjuryForm(
        context,
        db,
        athleteId: injury.athleteId,
        injury: injury,
      ),
    );
  }
}

/// Profile card: dated coach notes, newest first.
class CoachNotesCard extends StatefulWidget {
  const CoachNotesCard({super.key, required this.athlete});

  final Athlete athlete;

  @override
  State<CoachNotesCard> createState() => _CoachNotesCardState();
}

class _CoachNotesCardState extends State<CoachNotesCard> {
  bool _showAll = false;
  String? _category;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final a = widget.athlete;
    return StreamBuilder<List<CoachNote>>(
      stream: db.watchNotesForAthlete(a.id),
      builder: (context, snap) {
        final notes = (snap.data ?? const <CoachNote>[])
            .where((n) => _category == null || n.category == _category)
            .toList();
        final total = snap.data?.length ?? 0;
        final shown = _showAll ? notes : notes.take(5).toList();
        return SectionCard(
          icon: Icons.edit_note,
          title: 'Coach notes',
          subtitle: total == 0
              ? 'Dated notes from sessions, games and parent talks.'
              : '$total notes. Tap one to edit.',
          trailing: FilledButton.tonalIcon(
            key: const Key('add-note'),
            onPressed: () => showNoteForm(context, db, athleteId: a.id),
            icon: const Icon(Icons.add),
            label: const Text('Add'),
          ),
          child: total == 0
              ? null
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final c in [null, ...kNoteCategories])
                            Padding(
                              padding: const EdgeInsets.only(right: Space.xs),
                              child: ChoiceChip(
                                label: Text(c?.label ?? 'All'),
                                selected: _category == c?.code,
                                showCheckmark: false,
                                onSelected: (_) =>
                                    setState(() => _category = c?.code),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: Space.sm),
                    if (notes.isEmpty)
                      const Text(
                        'No notes in this group.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    for (final n in shown) _NoteTile(note: n),
                    if (notes.length > shown.length)
                      TextButton(
                        onPressed: () => setState(() => _showAll = true),
                        child: Text('Show all ${notes.length}'),
                      ),
                  ],
                ),
        );
      },
    );
  }
}

class _NoteTile extends StatelessWidget {
  const _NoteTile({required this.note});

  final CoachNote note;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final c = noteCategory(note.category);
    return InkWell(
      borderRadius: BorderRadius.circular(Radii.sm),
      onTap: () =>
          showNoteForm(context, db, athleteId: note.athleteId, note: note),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 3,
              height: 40,
              margin: const EdgeInsets.only(right: Space.md, top: 2),
              decoration: BoxDecoration(
                color: c.color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${formatDate(note.notedOn)} · ${c.label}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(note.body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
