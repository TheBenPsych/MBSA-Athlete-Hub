import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../programs/programs.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../today/today.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../athletes/athlete_detail_screen.dart';
import '../clients/client_cards.dart';
import '../clients/follow_ups_screen.dart';
import '../programs/program_detail_screen.dart';

/// Home page: what needs doing today.
class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  TodayData? _data;
  StreamSubscription<void>? _changes;
  bool _showAllRetests = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_changes != null) return;
    final db = AppScope.of(context);
    _changes = db.tableUpdates().listen((_) => _load());
    _load();
  }

  Future<void> _load() async {
    final data = await loadToday(AppScope.of(context), DateTime.now());
    if (mounted) setState(() => _data = data);
  }

  @override
  void dispose() {
    _changes?.cancel();
    super.dispose();
  }

  void _openAthlete(int id) => Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => AthleteDetailScreen(athleteId: id)),
  );

  @override
  Widget build(BuildContext context) {
    final d = _data;
    final text = Theme.of(context).textTheme;
    // A blank moment while loading; it is quick.
    if (d == null) return const SizedBox.shrink();
    final now = DateTime.now();
    final retests = _showAllRetests ? d.retests : d.retests.take(6).toList();
    return PageBody(
      child: ListView(
        padding: const EdgeInsets.all(Space.lg),
        children: [
          Text('Today', style: text.headlineSmall),
          const SizedBox(height: Space.xs),
          Text(
            formatDate(now),
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: Space.md),
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              _Stat('Follow-ups due', d.followUps.length, AppColors.danger),
              _Stat('Re-tests due', d.retests.length, AppColors.accent),
              _Stat('Out or limited', d.unavailable.length, AppColors.warning),
              _Stat('New bests', d.personalBests.length, AppColors.success),
            ],
          ),
          const SizedBox(height: Space.md),
          if (d.isEmpty)
            const EmptyState(
              icon: Icons.wb_sunny_outlined,
              title: 'All clear',
              message:
                  'Nothing due today. Follow-ups, re-tests, injuries and new '
                  'personal bests show up here.',
            ),
          if (d.followUps.isNotEmpty) ...[
            SectionCard(
              icon: Icons.event_note_outlined,
              title: 'Follow-ups due',
              trailing: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const FollowUpsScreen(),
                  ),
                ),
                child: const Text('See all'),
              ),
              child: Column(
                children: [
                  for (final f in d.followUps)
                    FollowUpTile(
                      followUp: f,
                      athleteName: d.athletes[f.athleteId]?.fullName,
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
          ],
          if (d.programsToRecheck.isNotEmpty) ...[
            SectionCard(
              icon: Icons.flag_outlined,
              title: 'Programs finished: time to re-check',
              child: Column(
                children: [
                  for (final p in d.programsToRecheck)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        d.athletes[p.athleteId]?.fullName ?? '',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        '${p.title} · ${recheckLabel(p.kind)}',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ProgramDetailScreen(programId: p.id),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
          ],
          if (d.retests.isNotEmpty) ...[
            SectionCard(
              icon: Icons.replay,
              title: 'Re-tests due',
              subtitle: 'Not tested in the time set under Settings.',
              child: Column(
                children: [
                  for (final r in retests)
                    ListTile(
                      key: Key('retest-${r.athlete.id}'),
                      contentPadding: EdgeInsets.zero,
                      leading: AthleteAvatar(
                        initials: r.athlete.initials,
                        athleteId: r.athlete.id,
                        size: 36,
                      ),
                      title: Text(
                        r.athlete.fullName,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        '${r.items.map((i) => i.label).join(', ')}\n'
                        'Oldest: ${formatDate(r.oldest)}',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openAthlete(r.athlete.id),
                    ),
                  if (d.retests.length > retests.length)
                    TextButton(
                      onPressed: () => setState(() => _showAllRetests = true),
                      child: Text('Show all ${d.retests.length}'),
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
          ],
          if (d.unavailable.isNotEmpty) ...[
            SectionCard(
              icon: Icons.healing_outlined,
              title: 'Out or limited',
              child: Wrap(
                spacing: Space.sm,
                runSpacing: Space.sm,
                children: [
                  for (final e in d.unavailable.entries)
                    ActionChip(
                      avatar: Icon(
                        e.value.icon,
                        color: e.value.color,
                        size: 18,
                      ),
                      label: Text('${e.key.fullName} · ${e.value.label}'),
                      onPressed: () => _openAthlete(e.key.id),
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
          ],
          if (d.personalBests.isNotEmpty)
            SectionCard(
              icon: Icons.emoji_events_outlined,
              title: 'New personal bests this week',
              child: Column(
                children: [
                  for (final pb in d.personalBests.take(10))
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(pb.athlete.fullName),
                      subtitle: Text(
                        '${pb.test.name} · ${formatDate(pb.result.testedOn)} '
                        '(was ${pb.test.format(pb.previous)})',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      trailing: Text(
                        pb.test.format(pb.result.value),
                        style: kStatNumberStyle.copyWith(fontSize: 18),
                      ),
                      onTap: () => _openAthlete(pb.athlete.id),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, this.color);

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 150,
    padding: const EdgeInsets.all(Space.md),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(Radii.md),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$value',
          style: kStatNumberStyle.copyWith(
            color: value == 0 ? AppColors.textSecondary : color,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
      ],
    ),
  );
}
