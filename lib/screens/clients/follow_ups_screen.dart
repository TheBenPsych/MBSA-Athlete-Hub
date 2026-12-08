import 'package:material_ui/material_ui.dart';

import '../../clients/clients.dart';
import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import 'client_cards.dart';

/// Every open follow-up for every client: overdue first.
class FollowUpsScreen extends StatelessWidget {
  const FollowUpsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Follow-ups')),
      body: StreamBuilder<List<Athlete>>(
        stream: db.watchAthletes(includeArchived: true),
        builder: (context, athleteSnap) => StreamBuilder<List<FollowUp>>(
          stream: db.watchOpenFollowUps(),
          builder: (context, snap) {
            if (!snap.hasData || !athleteSnap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final names = {for (final a in athleteSnap.data!) a.id: a.fullName};
            final today = DateTime.now();
            final groups = <FollowUpWhen, List<FollowUp>>{};
            for (final f in snap.data!) {
              if (names[f.athleteId] == null) continue;
              groups.putIfAbsent(followUpWhen(f, today), () => []).add(f);
            }
            if (groups.isEmpty) {
              return const EmptyState(
                icon: Icons.event_available_outlined,
                title: 'All caught up',
                message:
                    'No open follow-ups. Add one from an athlete\'s page '
                    'under Follow-ups.',
              );
            }
            return PageBody(
              child: ListView(
                padding: const EdgeInsets.all(Space.lg),
                children: [
                  for (final w in FollowUpWhen.values)
                    if (groups[w] != null) ...[
                      Padding(
                        padding: const EdgeInsets.only(
                          top: Space.md,
                          bottom: Space.xs,
                        ),
                        child: Text(
                          '${w.label} (${groups[w]!.length})',
                          style: text.titleSmall?.copyWith(
                            color: w.color,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Space.md,
                          ),
                          child: Column(
                            children: [
                              for (final f in groups[w]!)
                                FollowUpTile(
                                  followUp: f,
                                  athleteName: names[f.athleteId],
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  const SizedBox(height: Space.md),
                  const Text(
                    'Tick a follow-up when it is done. Tap it to change the '
                    'date or wording.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
