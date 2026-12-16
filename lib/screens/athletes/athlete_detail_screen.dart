import 'package:material_ui/material_ui.dart';

import '../../config/test_library.dart';
import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../export/export_actions.dart';
import '../../export/pdf_reports.dart';
import '../../photos/photos.dart';
import '../../progress/rank.dart';
import '../../reports/report_card.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../../clients/clients.dart';
import '../care/care_cards.dart';
import '../clients/client_cards.dart';
import '../skills/skills_card.dart';
import '../testing/fms_entry_screen.dart';
import '../testing/fms_result_screen.dart';
import '../testing/test_entry_screen.dart';
import '../testing/test_picker.dart';
import '../reports/report_actions.dart';
import 'athlete_form_screen.dart';

/// Summary of one test for one athlete.
class TestSummary {
  TestSummary(this.test, this.results);

  final TestDef test;

  /// Newest first.
  final List<TestResult> results;

  TestResult get latest => results.first;

  TestResult get best =>
      results.reduce((a, b) => test.isBetter(b.value, a.value) ? b : a);

  /// The newest result is a new personal best (needs 2+ results).
  bool get latestIsPersonalBest =>
      results.length > 1 &&
      !isBodyMeasurement(test) &&
      results.skip(1).every((r) => test.isBetter(latest.value, r.value));
}

List<TestSummary> summarize(List<TestResult> results) {
  final byTest = <String, List<TestResult>>{};
  for (final r in results) {
    byTest.putIfAbsent(r.testId, () => []).add(r);
  }
  return [
    for (final t in kTests)
      if (byTest.containsKey(t.id)) TestSummary(t, byTest[t.id]!),
  ];
}

class AthleteDetailScreen extends StatelessWidget {
  const AthleteDetailScreen({
    super.key,
    required this.athleteId,
    this.embedded = false,
  });

  final int athleteId;

  /// True when shown beside the athletes list (no back arrow).
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    return StreamBuilder<Athlete?>(
      stream: db.watchAthlete(athleteId),
      builder: (context, snap) {
        final a = snap.data;
        if (a == null) {
          return Scaffold(
            appBar: AppBar(),
            body: snap.connectionState == ConnectionState.waiting
                ? const Center(child: CircularProgressIndicator())
                : const Center(child: Text('Athlete not found')),
          );
        }
        return _Detail(athlete: a, embedded: embedded);
      },
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.athlete, this.embedded = false});

  final Athlete athlete;
  final bool embedded;

  Future<void> _recordTest(BuildContext context) async {
    final test = await pickTest(context);
    if (test == null || !context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TestEntryScreen(test: test, athleteId: athlete.id),
      ),
    );
  }

  void _newFms(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => FmsEntryScreen(athlete: athlete)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final a = athlete;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !embedded,
        title: Text(a.fullName),
        actions: [
          IconButton(
            tooltip: 'Print or save report',
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: () => showPdfActions(
              context,
              title: '${a.fullName} report',
              fileName: 'MBSA-${a.firstName}-${a.lastName}-report.pdf'
                  .replaceAll(' ', '-'),
              build: () async => athleteReportPdf(
                a,
                await db.resultsForAthlete(a.id),
                await db.fmsForAthlete(a.id),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Edit',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => AthleteFormScreen(athlete: a),
              ),
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (v) async {
              if (v == 'archive') {
                await db.setArchived(a.id, !a.archived);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        a.archived
                            ? '${a.firstName} is active again'
                            : '${a.firstName} archived. Find them under the Archived filter.',
                      ),
                    ),
                  );
                }
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'archive',
                child: Text(a.archived ? 'Make active again' : 'Archive'),
              ),
            ],
          ),
        ],
      ),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            Row(
              children: [
                Tooltip(
                  message: 'Add or change photo',
                  child: InkWell(
                    key: const Key('athlete-photo'),
                    customBorder: const CircleBorder(),
                    onTap: () => editAthletePhoto(context, a),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        AthleteAvatar(
                          initials: a.initials,
                          athleteId: a.id,
                          size: 72,
                        ),
                        Positioned(
                          right: -2,
                          bottom: -2,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: AppColors.accentFill,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.background,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.photo_camera_outlined,
                              size: 14,
                              color: AppColors.onAccent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.fullName, style: text.headlineSmall),
                      const SizedBox(height: Space.xs),
                      Wrap(
                        spacing: Space.xs + 2,
                        runSpacing: Space.xs + 2,
                        children: [
                          for (final p in a.positionList) Pill(text: p),
                          if (a.age != null)
                            Pill(
                              text: 'Age ${a.age} · ${a.ageGroup}',
                              color: AppColors.textSecondary,
                            ),
                          if (a.team.isNotEmpty)
                            Pill(text: a.team, color: AppColors.accent),
                          ClientStatusPill(clientStatusOf(a)),
                          if (a.archived)
                            Pill(text: 'Archived', color: AppColors.warning),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.lg),
            Wrap(
              spacing: Space.sm,
              runSpacing: Space.sm,
              children: [
                FilledButton.icon(
                  onPressed: () => _recordTest(context),
                  icon: const Icon(Icons.timer_outlined),
                  label: const Text('Record test'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _newFms(context),
                  icon: const Icon(Icons.accessibility_new),
                  label: const Text('New FMS screen'),
                ),
                OutlinedButton.icon(
                  key: const Key('player-card'),
                  onPressed: () => openPlayerCard(context, a),
                  icon: const Icon(Icons.badge_outlined),
                  label: const Text('Player card'),
                ),
                OutlinedButton.icon(
                  key: const Key('parent-report'),
                  onPressed: () => openParentReport(context, a),
                  icon: const Icon(Icons.family_restroom),
                  label: const Text('Parent report'),
                ),
              ],
            ),
            const SizedBox(height: Space.lg),
            AvailabilityCard(athlete: a),
            const SizedBox(height: Space.md),
            StreamBuilder<List<TestResult>>(
              stream: db.watchResultsForAthlete(a.id),
              builder: (context, snap) {
                final summaries = summarize(snap.data ?? const []);
                return SectionCard(
                  icon: Icons.timer_outlined,
                  title: 'Test results',
                  subtitle: summaries.isEmpty
                      ? 'No tests yet. Tap Record test to add one.'
                      : 'Best and latest for each test. Tap a test for history.',
                  child: summaries.isEmpty
                      ? null
                      : _RankedResults(
                          athlete: a,
                          mine: snap.data!,
                          summaries: summaries,
                        ),
                );
              },
            ),
            const SizedBox(height: Space.md),
            StreamBuilder<List<FmsScreen>>(
              stream: db.watchFmsForAthlete(a.id),
              builder: (context, snap) {
                final screens = snap.data ?? const <FmsScreen>[];
                return SectionCard(
                  icon: Icons.accessibility_new,
                  title: 'Movement screen (FMS)',
                  subtitle: screens.isEmpty
                      ? 'No screens yet. A screen builds a corrective program.'
                      : 'Tap a screen to see scores, flags and the program.',
                  child: screens.isEmpty
                      ? null
                      : Column(
                          children: [
                            for (var i = 0; i < screens.length; i++)
                              _FmsRow(
                                athlete: a,
                                screen: screens[i],
                                previous: i + 1 < screens.length
                                    ? screens[i + 1]
                                    : null,
                              ),
                          ],
                        ),
                );
              },
            ),
            const SizedBox(height: Space.md),
            SkillsCard(athlete: a),
            const SizedBox(height: Space.md),
            CoachNotesCard(athlete: a),
            const SizedBox(height: Space.md),
            ClientCard(athlete: a),
            const SizedBox(height: Space.md),
            FollowUpsCard(athlete: a),
            const SizedBox(height: Space.md),
            ContactLogCard(athlete: a),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.contact_phone_outlined,
              title: 'Contact',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoLine('Athlete phone', a.phone),
                  _InfoLine('Athlete email', a.email),
                  _InfoLine('Guardian', a.guardianName),
                  _InfoLine('Guardian phone', a.guardianPhone),
                  _InfoLine('Guardian email', a.guardianEmail),
                  _InfoLine('School', a.school),
                  _InfoLine(
                    'Bats / throws',
                    [a.bats ?? '-', a.throws ?? '-'].join(' / '),
                  ),
                  _InfoLine(
                    'Birth date',
                    a.birthDate == null ? '' : formatDate(a.birthDate!),
                  ),
                ],
              ),
            ),
            if (a.notes.isNotEmpty) ...[
              const SizedBox(height: Space.md),
              SectionCard(
                icon: Icons.sticky_note_2_outlined,
                title: 'Notes',
                child: Text(a.notes),
              ),
            ],
            const SizedBox(height: Space.xl),
          ],
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          Expanded(child: SelectableText(value.isEmpty ? '-' : value)),
        ],
      ),
    );
  }
}

/// Adds each test's age-group rank and goal to the results grid.
class _RankedResults extends StatelessWidget {
  const _RankedResults({
    required this.athlete,
    required this.mine,
    required this.summaries,
  });

  final Athlete athlete;
  final List<TestResult> mine;
  final List<TestSummary> summaries;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    return StreamBuilder<List<Athlete>>(
      stream: db.watchAthletes(),
      builder: (context, aSnap) => StreamBuilder<List<TestResult>>(
        stream: db.watchAllResults(),
        builder: (context, rSnap) => StreamBuilder<Map<String, Goal>>(
          stream: db.watchGoalsForAthlete(athlete.id),
          builder: (context, gSnap) {
            final ranks = <String, int>{};
            if (aSnap.hasData && rSnap.hasData) {
              for (final story in testStories(
                athlete: athlete,
                mine: mine,
                everyone: rSnap.data!,
                athletes: aSnap.data!,
              )) {
                if (story.topPercent != null) {
                  ranks[story.test.id] = story.topPercent!;
                }
              }
            }
            return _ResultsGrid(
              summaries: summaries,
              ranks: ranks,
              group: athlete.ageGroup,
              goals: gSnap.data ?? const {},
            );
          },
        ),
      ),
    );
  }
}

class _ResultsGrid extends StatelessWidget {
  const _ResultsGrid({
    required this.summaries,
    this.ranks = const {},
    this.group,
    this.goals = const {},
  });

  final List<TestSummary> summaries;

  /// "Top X%" in the age group by test id, when the group is big enough.
  final Map<String, int> ranks;
  final String? group;
  final Map<String, Goal> goals;

  Widget? _footer(TestSummary s) {
    final rank = ranks[s.test.id];
    final goal = goals[s.test.id];
    if (rank == null && goal == null) return null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (rank != null && group != null)
          RankChip(topPercent: rank, group: group!),
        if (goal != null)
          Text(
            'Goal ${goal.target.toStringAsFixed(s.test.decimals)}'
            '${s.test.isBetter(goal.target, s.best.value) ? '' : ' · reached'}',
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 640 ? 3 : 2;
        final w = (c.maxWidth - (cols - 1) * Space.sm) / cols;
        return Wrap(
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            for (final s in summaries)
              SizedBox(
                width: w,
                child: Material(
                  color: AppColors.surfaceRaised,
                  borderRadius: BorderRadius.circular(Radii.sm + 2),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(Radii.sm + 2),
                    onTap: () => showTestHistory(context, s),
                    child: Padding(
                      padding: const EdgeInsets.all(Space.md - 4),
                      child: StatTile(
                        value: s.best.value.toStringAsFixed(s.test.decimals),
                        label:
                            '${s.test.name} (${s.test.unit})'
                            '${isBodyMeasurement(s.test) ? '' : ' · best'}',
                        badge: s.latestIsPersonalBest ? 'PB' : null,
                        footer: _footer(s),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Bottom sheet listing every result for one test, with delete.
Future<void> showTestHistory(BuildContext context, TestSummary s) {
  final db = AppScope.of(context);
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    builder: (ctx) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(ctx).height * 0.7,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.lg),
          children: [
            Text(s.test.name, style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: Space.sm),
            for (final r in s.results)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  s.test.format(r.value),
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: r.id == s.best.id
                        ? AppColors.accent
                        : AppColors.textPrimary,
                  ),
                ),
                subtitle: Text(
                  [
                    formatDate(r.testedOn),
                    if (r.note.isNotEmpty) r.note,
                  ].join(' · '),
                ),
                trailing: IconButton(
                  tooltip: 'Delete result',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    final ok = await confirmDelete(ctx, 'this result');
                    if (ok) {
                      await db.deleteTestResult(r.id);
                      if (ctx.mounted) Navigator.of(ctx).pop();
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

Future<bool> confirmDelete(BuildContext context, String what) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text('Delete $what?'),
      content: const Text('This cannot be undone.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  return ok ?? false;
}

class _FmsRow extends StatelessWidget {
  const _FmsRow({required this.athlete, required this.screen, this.previous});

  final Athlete athlete;
  final FmsScreen screen;
  final FmsScreen? previous;

  @override
  Widget build(BuildContext context) {
    final s = screen.toScores();
    final prevTotal = previous?.toScores().total;
    final change = prevTotal == null ? null : s.total - prevTotal;
    final hasPain = s.painful.isNotEmpty;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Text(
        '${s.total}',
        style: kStatNumberStyle.copyWith(fontSize: 28),
      ),
      title: Text(formatDate(screen.screenedOn)),
      subtitle: Text(
        [
          'out of 21',
          if (change != null) '${change >= 0 ? '+' : ''}$change since last',
          if (hasPain) 'pain found',
        ].join(' · '),
        style: TextStyle(
          color: hasPain ? AppColors.danger : AppColors.textSecondary,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => FmsResultScreen(
            athlete: athlete,
            screen: screen,
            previous: previous,
          ),
        ),
      ),
    );
  }
}
