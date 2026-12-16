import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../../care/care.dart';
import '../../clients/clients.dart';
import '../care/care_cards.dart';
import '../clients/client_cards.dart';
import '../clients/follow_ups_screen.dart';
import 'athlete_detail_screen.dart';
import 'athlete_form_screen.dart';

/// List of athletes with search and filters.
class AthletesScreen extends StatefulWidget {
  const AthletesScreen({super.key});

  @override
  State<AthletesScreen> createState() => _AthletesScreenState();
}

class _AthletesScreenState extends State<AthletesScreen> {
  String _query = '';
  String? _ageGroup;
  String? _team;
  bool _showArchived = false;
  String? _status;
  bool _dueOnly = false;

  /// Selected athlete when the list and profile show side by side.
  int? _selectedId;
  bool _twoPane = false;

  void _openForm() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const AthleteFormScreen()));
  }

  void _openDetail(Athlete a) {
    if (_twoPane) {
      setState(() => _selectedId = a.id);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AthleteDetailScreen(athleteId: a.id),
      ),
    );
  }

  List<Athlete> _filter(List<Athlete> all, Set<int> due) {
    final q = _query.trim().toLowerCase();
    return all.where((a) {
      if (_showArchived != a.archived) return false;
      if (_status != null && clientStatusOf(a) != _status) return false;
      if (_dueOnly && !due.contains(a.id)) return false;
      if (q.isNotEmpty &&
          !a.fullName.toLowerCase().contains(q) &&
          !a.team.toLowerCase().contains(q) &&
          !a.positions.toLowerCase().contains(q)) {
        return false;
      }
      if (_ageGroup != null && a.ageGroup != _ageGroup) return false;
      if (_team != null && a.team != _team) return false;
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        _twoPane = c.maxWidth >= kTwoPaneBreakpoint;
        final list = _buildList(context);
        if (!_twoPane) return list;
        return Row(
          children: [
            SizedBox(width: 400, child: list),
            const VerticalDivider(width: 1),
            Expanded(
              child: _selectedId == null
                  ? const EmptyState(
                      icon: Icons.person_search_outlined,
                      title: 'Pick an athlete',
                      message: 'Their profile, results and screens show here.',
                    )
                  : AthleteDetailScreen(
                      key: ValueKey(_selectedId),
                      athleteId: _selectedId!,
                      embedded: true,
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildList(BuildContext context) {
    final db = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add-athlete',
        onPressed: _openForm,
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('Add athlete'),
      ),
      body: StreamBuilder<List<FollowUp>>(
        stream: db.watchOpenFollowUps(),
        builder: (context, followSnap) => StreamBuilder<List<Injury>>(
          stream: db.watchOpenInjuries(),
          builder: (context, injurySnap) => StreamBuilder<List<Athlete>>(
            stream: db.watchAthletes(includeArchived: true),
            builder: (context, snap) {
              final openFollowUps = followSnap.data ?? const <FollowUp>[];
              final dueIds = {
                for (final f in dueFollowUps(openFollowUps, DateTime.now()))
                  f.athleteId,
              };
              final availability = availabilityByAthlete(
                injurySnap.data ?? const [],
              );
              if (!snap.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final all = snap.data!;
              if (all.isEmpty) {
                return EmptyState(
                  icon: Icons.groups_outlined,
                  title: 'No athletes yet',
                  message:
                      'Add your first athlete to start tracking tests, '
                      'movement screens and programs.',
                  actionLabel: 'Add athlete',
                  onAction: _openForm,
                );
              }
              final teams = {
                for (final a in all)
                  if (a.team.isNotEmpty) a.team,
              }.toList()..sort();
              final shown = _filter(all, dueIds);
              final activeCount = all.where((a) => !a.archived).length;

              return PageBody(
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        Space.lg,
                        Space.lg,
                        Space.lg,
                        Space.sm,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Text(
                                    'Athletes',
                                    style: text.headlineSmall,
                                  ),
                                ),
                                Text(
                                  '$activeCount active',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: Space.sm),
                            OutlinedButton.icon(
                              key: const Key('open-follow-ups'),
                              onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const FollowUpsScreen(),
                                ),
                              ),
                              icon: Icon(
                                Icons.event_note_outlined,
                                color: dueIds.isEmpty
                                    ? AppColors.accentAlt
                                    : AppColors.danger,
                              ),
                              label: Text(
                                dueIds.isEmpty
                                    ? 'Follow-ups (${openFollowUps.length} open)'
                                    : 'Follow-ups: ${dueIds.length} '
                                          '${dueIds.length == 1 ? 'client' : 'clients'} due',
                              ),
                            ),
                            const SizedBox(height: Space.md),
                            TextField(
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.search),
                                hintText: 'Search name, team or position',
                                filled: true,
                                fillColor: AppColors.surfaceRaised,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(Radii.md),
                                  ),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              onChanged: (v) => setState(() => _query = v),
                            ),
                            const SizedBox(height: Space.sm),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  _FilterMenu(
                                    label: 'Age group',
                                    value: _ageGroup,
                                    options: kAgeGroups,
                                    onChanged: (v) =>
                                        setState(() => _ageGroup = v),
                                  ),
                                  const SizedBox(width: Space.sm),
                                  if (teams.isNotEmpty) ...[
                                    _FilterMenu(
                                      label: 'Team',
                                      value: _team,
                                      options: teams,
                                      onChanged: (v) =>
                                          setState(() => _team = v),
                                    ),
                                    const SizedBox(width: Space.sm),
                                  ],
                                  _FilterMenu(
                                    label: 'Status',
                                    value: _status == null
                                        ? null
                                        : clientStatusOption(_status!).label,
                                    options: [
                                      for (final o in kClientStatuses) o.label,
                                    ],
                                    onChanged: (v) => setState(
                                      () => _status = v == null
                                          ? null
                                          : kClientStatuses
                                                .firstWhere((o) => o.label == v)
                                                .code,
                                    ),
                                  ),
                                  const SizedBox(width: Space.sm),
                                  FilterChip(
                                    key: const Key('filter-due'),
                                    label: const Text('Follow-up due'),
                                    selected: _dueOnly,
                                    onSelected: (v) =>
                                        setState(() => _dueOnly = v),
                                  ),
                                  const SizedBox(width: Space.sm),
                                  FilterChip(
                                    label: const Text('Archived'),
                                    selected: _showArchived,
                                    onSelected: (v) =>
                                        setState(() => _showArchived = v),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (shown.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.all(Space.lg),
                            child: Text(
                              'No athletes match.',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          Space.md,
                          0,
                          Space.md,
                          96,
                        ),
                        sliver: SliverList.separated(
                          itemCount: shown.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 6),
                          itemBuilder: (context, i) {
                            final a = shown[i];
                            return Card(
                              color: _twoPane && a.id == _selectedId
                                  ? AppColors.surfaceRaised
                                  : null,
                              child: ListTile(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(Radii.md),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: Space.md,
                                  vertical: Space.xs,
                                ),
                                leading: AthleteAvatar(
                                  initials: a.initials,
                                  athleteId: a.id,
                                ),
                                title: Text(
                                  a.fullName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: a.summary.isEmpty
                                    ? null
                                    : Text(
                                        a.summary,
                                        style: TextStyle(
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (dueIds.contains(a.id))
                                      Padding(
                                        padding: EdgeInsets.only(right: 4),
                                        child: Icon(
                                          Icons.event_note,
                                          size: 18,
                                          color: AppColors.danger,
                                        ),
                                      ),
                                    if (clientStatusOf(a) == 'lead' ||
                                        clientStatusOf(a) == 'paused')
                                      ClientStatusPill(clientStatusOf(a)),
                                    if (availability[a.id] != null)
                                      AvailabilityPill(availability[a.id]!),
                                    Icon(
                                      Icons.chevron_right,
                                      color: AppColors.textSecondary,
                                    ),
                                  ],
                                ),
                                onTap: () => _openDetail(a),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FilterMenu extends StatelessWidget {
  const _FilterMenu({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String?>(
      tooltip: label,
      onSelected: (v) => onChanged(v == '' ? null : v),
      itemBuilder: (_) => [
        PopupMenuItem(value: '', child: Text('Any ${label.toLowerCase()}')),
        for (final o in options) PopupMenuItem(value: o, child: Text(o)),
      ],
      child: IgnorePointer(
        child: FilterChip(
          label: Text(value ?? label),
          selected: value != null,
          onSelected: (_) {},
          avatar: const Icon(Icons.arrow_drop_down, size: 18),
        ),
      ),
    );
  }
}
