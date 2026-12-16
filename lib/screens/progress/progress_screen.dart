import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../config/test_library.dart';
import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../progress/progress.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';

enum ProgressView { athlete, compare, beforeAfter }

/// Charts over time, athlete rankings and before/after comparisons.
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  ProgressView _view = ProgressView.athlete;
  String? _testId;
  int? _athleteId;
  String? _team;
  String? _ageGroup;
  DateTime? _before;
  DateTime? _after;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    return StreamBuilder<List<Athlete>>(
      stream: db.watchAthletes(),
      builder: (context, aSnap) => StreamBuilder<List<TestResult>>(
        stream: db.watchAllResults(),
        builder: (context, rSnap) {
          if (!aSnap.hasData || !rSnap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final athletes = aSnap.data!;
          final active = {for (final a in athletes) a.id};
          final results = rSnap.data!
              .where((r) => active.contains(r.athleteId))
              .toList();
          if (results.isEmpty) {
            return const EmptyState(
              icon: Icons.show_chart,
              title: 'No results to chart yet',
              message:
                  'Record tests on the Testing tab. Charts, rankings and '
                  'before/after comparisons show up here.',
            );
          }
          return _build(context, athletes, results);
        },
      ),
    );
  }

  Widget _build(
    BuildContext context,
    List<Athlete> athletes,
    List<TestResult> results,
  ) {
    final text = Theme.of(context).textTheme;
    final testsWithData = [
      for (final t in kTests)
        if (results.any((r) => r.testId == t.id)) t,
    ];
    if (_testId == null || !testsWithData.any((t) => t.id == _testId)) {
      _testId = testsWithData.first.id;
    }
    final test = testById(_testId!)!;
    final testResults = results.where((r) => r.testId == test.id).toList();
    final byId = {for (final a in athletes) a.id: a};

    return PageBody(
      child: ListView(
        padding: const EdgeInsets.all(Space.lg),
        children: [
          Text('Progress', style: text.headlineSmall),
          const SizedBox(height: Space.md),
          SegmentedButton<ProgressView>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(
                value: ProgressView.athlete,
                label: Text('Athlete'),
                icon: Icon(Icons.show_chart),
              ),
              ButtonSegment(
                value: ProgressView.compare,
                label: Text('Compare'),
                icon: Icon(Icons.leaderboard_outlined),
              ),
              ButtonSegment(
                value: ProgressView.beforeAfter,
                label: Text('Before/after'),
                icon: Icon(Icons.compare_arrows),
              ),
            ],
            selected: {_view},
            onSelectionChanged: (s) => setState(() => _view = s.first),
          ),
          const SizedBox(height: Space.md),
          DropdownButtonFormField<String>(
            isExpanded: true,
            key: const ValueKey('test-dropdown'),
            initialValue: test.id,
            decoration: const InputDecoration(labelText: 'Test'),
            items: [
              for (final t in testsWithData)
                DropdownMenuItem(
                  value: t.id,
                  child: Text('${t.name} (${t.unit})'),
                ),
            ],
            onChanged: (v) => setState(() {
              _testId = v;
              _before = null;
              _after = null;
            }),
          ),
          const SizedBox(height: Space.md),
          switch (_view) {
            ProgressView.athlete => _athleteView(test, testResults, byId),
            ProgressView.compare => _compareView(test, testResults, athletes),
            ProgressView.beforeAfter => _beforeAfterView(
              test,
              testResults,
              athletes,
            ),
          },
          const SizedBox(height: Space.xl),
        ],
      ),
    );
  }

  // ---------------- Athlete over time ----------------

  Widget _athleteView(
    TestDef test,
    List<TestResult> results,
    Map<int, Athlete> byId,
  ) {
    final withData =
        {for (final r in results) r.athleteId}
            .map((id) => byId[id])
            .whereType<Athlete>()
            .toList()
          ..sort((a, b) => a.fullName.compareTo(b.fullName));
    if (_athleteId == null || !withData.any((a) => a.id == _athleteId)) {
      _athleteId = withData.first.id;
    }
    final athlete = byId[_athleteId]!;
    final series = athleteSeries(
      test,
      results.where((r) => r.athleteId == athlete.id).toList(),
    );
    final first = series.first.value;
    final last = series.last.value;
    final best = series
        .map((p) => p.value)
        .reduce((a, b) => test.isBetter(a, b) ? a : b);
    final change = improvementPercent(test, first, last);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<int>(
          isExpanded: true,
          key: const ValueKey('athlete-dropdown'),
          initialValue: athlete.id,
          decoration: const InputDecoration(labelText: 'Athlete'),
          items: [
            for (final a in withData)
              DropdownMenuItem(value: a.id, child: Text(a.fullName)),
          ],
          onChanged: (v) => setState(() => _athleteId = v),
        ),
        const SizedBox(height: Space.md),
        StreamBuilder<Map<String, Goal>>(
          stream: AppScope.of(context).watchGoalsForAthlete(athlete.id),
          builder: (context, gSnap) => _athleteCard(
            test,
            athlete,
            series,
            best: best,
            last: last,
            change: change,
            goal: isBodyMeasurement(test) ? null : gSnap.data?[test.id],
          ),
        ),
      ],
    );
  }

  Widget _athleteCard(
    TestDef test,
    Athlete athlete,
    List<ChartPoint> series, {
    required double best,
    required double last,
    required double? change,
    required Goal? goal,
  }) {
    final canGoal = !isBodyMeasurement(test);
    final target = goal?.target;
    final reached = target != null && !test.isBetter(target, best);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.md + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: Space.xl,
              runSpacing: Space.md,
              children: [
                StatTile(
                  value: best.toStringAsFixed(test.decimals),
                  label: isBodyMeasurement(test)
                      ? 'Highest (${test.unit})'
                      : 'Best (${test.unit})',
                ),
                StatTile(
                  value: last.toStringAsFixed(test.decimals),
                  label: 'Latest · ${formatDate(series.last.date)}',
                ),
                if (series.length > 1 && change != null)
                  _ChangeTile(
                    percent: change,
                    neutral: isBodyMeasurement(test),
                    label: 'Since ${formatDate(series.first.date)}',
                  ),
                if (target != null)
                  StatTile(
                    value: target.toStringAsFixed(test.decimals),
                    label: reached
                        ? 'Goal · reached!'
                        : 'Goal · ${(target - best).abs().toStringAsFixed(test.decimals)} ${test.unit} to go',
                    badge: reached ? 'Done' : null,
                  ),
              ],
            ),
            if (canGoal) ...[
              const SizedBox(height: Space.md),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  key: const Key('set-goal'),
                  onPressed: () =>
                      editGoal(context, athlete, test, current: target),
                  icon: const Icon(Icons.flag_outlined),
                  label: Text(target == null ? 'Set a goal' : 'Change goal'),
                ),
              ),
            ],
            const SizedBox(height: Space.lg),
            if (series.length < 2)
              const Text(
                'Record this test again to see a line over time.',
                style: TextStyle(color: AppColors.textSecondary),
              )
            else
              SizedBox(
                height: 260,
                child: _LineChart(test: test, points: series, goal: target),
              ),
            const SizedBox(height: Space.sm),
            Text(
              (test.lowerIsBetter
                      ? 'Lower is better. Gold dots are personal bests.'
                      : (isBodyMeasurement(test)
                            ? 'Measurement over time.'
                            : 'Higher is better. Gold dots are personal bests.')) +
                  (target != null ? ' The dashed gold line is the goal.' : ''),
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Compare athletes ----------------

  Set<int> _filtered(List<Athlete> athletes) => {
    for (final a in athletes)
      if ((_team == null || a.team == _team) &&
          (_ageGroup == null || a.ageGroup == _ageGroup))
        a.id,
  };

  Widget _filters(List<Athlete> athletes) {
    final teams = {
      for (final a in athletes)
        if (a.team.isNotEmpty) a.team,
    }.toList()..sort();
    return Wrap(
      spacing: Space.sm,
      runSpacing: Space.sm,
      children: [
        _ChipMenu(
          label: 'Age group',
          value: _ageGroup,
          options: kAgeGroups,
          onChanged: (v) => setState(() => _ageGroup = v),
        ),
        if (teams.isNotEmpty)
          _ChipMenu(
            label: 'Team',
            value: _team,
            options: teams,
            onChanged: (v) => setState(() => _team = v),
          ),
      ],
    );
  }

  Widget _compareView(
    TestDef test,
    List<TestResult> results,
    List<Athlete> athletes,
  ) {
    final byId = {for (final a in athletes) a.id: a};
    final ranked = rankAthletes(
      test,
      results,
      onlyAthletes: _filtered(athletes),
    );
    final values = ranked.map((r) => r.$2).toList();
    final maxV = values.isEmpty ? 1.0 : values.reduce((a, b) => a > b ? a : b);
    final minV = values.isEmpty ? 0.0 : values.reduce((a, b) => a < b ? a : b);

    // Bar length: the best athlete gets the full bar.
    double share(double v) {
      if (maxV == minV) return 1;
      final norm = (v - minV) / (maxV - minV);
      final good = test.lowerIsBetter ? 1 - norm : norm;
      return 0.25 + 0.75 * good;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _filters(athletes),
        const SizedBox(height: Space.md),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Space.md + 4),
            child: ranked.isEmpty
                ? const Text(
                    'No athletes match these filters.',
                    style: TextStyle(color: AppColors.textSecondary),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Best result per athlete · '
                        '${test.lowerIsBetter ? 'lower' : 'higher'} is better',
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: Space.md),
                      for (final (i, (id, v)) in ranked.indexed)
                        Padding(
                          padding: const EdgeInsets.only(bottom: Space.sm),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 28,
                                child: Text(
                                  '${i + 1}',
                                  style: TextStyle(
                                    color: i == 0
                                        ? AppColors.accent
                                        : AppColors.textSecondary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 120,
                                child: Text(
                                  byId[id]?.fullName ?? '?',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: Space.sm),
                              Expanded(
                                child: LayoutBuilder(
                                  builder: (context, c) => Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      height: 22,
                                      width: c.maxWidth * share(v),
                                      decoration: BoxDecoration(
                                        color: i == 0
                                            ? AppColors.accent
                                            : AppColors.accentAlt.withValues(
                                                alpha: 0.55,
                                              ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: Space.sm),
                              SizedBox(
                                width: 64,
                                child: Text(
                                  v.toStringAsFixed(test.decimals),
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  // ---------------- Before / after ----------------

  Widget _beforeAfterView(
    TestDef test,
    List<TestResult> results,
    List<Athlete> athletes,
  ) {
    final days = testDays(results);
    if (days.length < 2) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(Space.lg),
          child: Text(
            'This test has only one test day so far. Test the group again '
            'on another day to compare before and after.',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }
    if (_before == null || !days.contains(_before)) _before = days.first;
    if (_after == null || !days.contains(_after)) _after = days.last;
    final byId = {for (final a in athletes) a.id: a};
    final rows = beforeAfter(
      test,
      results,
      _before!,
      _after!,
      onlyAthletes: _filtered(athletes),
    );
    final changes = rows
        .map((r) => improvementPercent(test, r.before, r.after))
        .whereType<double>()
        .toList();
    final avg = changes.isEmpty
        ? null
        : changes.reduce((a, b) => a + b) / changes.length;
    final improved = changes.where((c) => c > 0).length;

    Widget dayPicker(String label, DateTime value, ValueChanged<DateTime> on) =>
        DropdownButtonFormField<DateTime>(
          isExpanded: true,
          initialValue: value,
          decoration: InputDecoration(labelText: label),
          items: [
            for (final d in days)
              DropdownMenuItem(value: d, child: Text(formatDate(d))),
          ],
          onChanged: (v) => v == null ? null : setState(() => on(v)),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: dayPicker('Before', _before!, (v) => _before = v)),
            const SizedBox(width: Space.md),
            Expanded(child: dayPicker('After', _after!, (v) => _after = v)),
          ],
        ),
        const SizedBox(height: Space.md),
        _filters(athletes),
        const SizedBox(height: Space.md),
        if (avg != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(Space.md + 4),
              child: Wrap(
                spacing: Space.xl,
                runSpacing: Space.md,
                children: [
                  _ChangeTile(
                    percent: avg,
                    neutral: isBodyMeasurement(test),
                    label: 'Average change',
                  ),
                  StatTile(
                    value: '$improved/${changes.length}',
                    label: 'Athletes improved',
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: Space.sm),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(Space.md + 4),
            child: rows.isEmpty
                ? const Text(
                    'No athlete was tested on both days.',
                    style: TextStyle(color: AppColors.textSecondary),
                  )
                : Column(
                    children: [
                      const Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Athlete',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ),
                          _Cell('Before', muted: true),
                          _Cell('After', muted: true),
                          _Cell('Change', muted: true),
                        ],
                      ),
                      const Divider(),
                      for (final r in rows)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  byId[r.athleteId]?.fullName ?? '?',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              _Cell(r.before.toStringAsFixed(test.decimals)),
                              _Cell(r.after.toStringAsFixed(test.decimals)),
                              _Cell(
                                _pct(
                                  improvementPercent(test, r.before, r.after),
                                ),
                                color: _changeColor(
                                  improvementPercent(test, r.before, r.after),
                                  isBodyMeasurement(test),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

String _pct(double? p) {
  if (p == null) return '-';
  final sign = p > 0 ? '+' : '';
  return '$sign${p.toStringAsFixed(1)}%';
}

Color _changeColor(double? p, bool neutral) {
  if (p == null || neutral || p.abs() < 0.05) return AppColors.textSecondary;
  return p > 0 ? AppColors.success : AppColors.danger;
}

class _Cell extends StatelessWidget {
  const _Cell(this.text, {this.muted = false, this.color});
  final String text;
  final bool muted;
  final Color? color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 72,
    child: Text(
      text,
      textAlign: TextAlign.end,
      style: TextStyle(
        color: color ?? (muted ? AppColors.textSecondary : null),
        fontWeight: muted ? FontWeight.w400 : FontWeight.w600,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    ),
  );
}

class _ChangeTile extends StatelessWidget {
  const _ChangeTile({
    required this.percent,
    required this.label,
    this.neutral = false,
  });
  final double percent;
  final String label;
  final bool neutral;

  @override
  Widget build(BuildContext context) {
    final color = _changeColor(percent, neutral);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _pct(percent),
          style: kStatNumberStyle.copyWith(
            color: color == AppColors.textSecondary ? AppColors.accent : color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          neutral ? label : '$label · + means better',
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
      ],
    );
  }
}

class _ChipMenu extends StatelessWidget {
  const _ChipMenu({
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
    return PopupMenuButton<String>(
      tooltip: label,
      onSelected: (v) => onChanged(v.isEmpty ? null : v),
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

class _LineChart extends StatelessWidget {
  const _LineChart({required this.test, required this.points, this.goal});

  final TestDef test;
  final List<ChartPoint> points;

  /// Target drawn as a dashed gold line, if the coach set one.
  final double? goal;

  @override
  Widget build(BuildContext context) {
    final start = points.first.date;
    double x(DateTime d) => d.difference(start).inDays.toDouble();
    final spots = [for (final p in points) FlSpot(x(p.date), p.value)];
    final ys = [for (final p in points) p.value, ?goal];
    final minY = ys.reduce((a, b) => a < b ? a : b);
    final maxY = ys.reduce((a, b) => a > b ? a : b);
    final pad = maxY == minY ? (maxY.abs() * 0.1 + 1) : (maxY - minY) * 0.2;
    final maxX = spots.last.x == 0 ? 1.0 : spots.last.x;

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: maxX,
        minY: minY - pad,
        maxY: maxY + pad,
        gridData: FlGridData(
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) =>
              const FlLine(color: AppColors.border, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            if (goal != null)
              HorizontalLine(
                y: goal!,
                color: AppColors.accent,
                strokeWidth: 2,
                dashArray: [8, 6],
                label: HorizontalLineLabel(
                  show: true,
                  alignment: Alignment.topRight,
                  style: TextStyle(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                  labelResolver: (l) =>
                      'Goal ${l.y.toStringAsFixed(test.decimals)}',
                ),
              ),
          ],
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 44,
              getTitlesWidget: (v, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  v.toStringAsFixed(test.decimals),
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: maxX,
              getTitlesWidget: (v, meta) {
                final d = start.add(Duration(days: v.round()));
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    formatDate(d),
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => AppColors.surfaceRaised,
            getTooltipItems: (spots) => [
              for (final s in spots)
                LineTooltipItem(
                  '${test.format(s.y)}\n'
                  '${formatDate(start.add(Duration(days: s.x.round())))}',
                  const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            color: AppColors.accentAlt,
            barWidth: 3,
            isCurved: false,
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.accentAlt.withValues(alpha: 0.08),
            ),
            dotData: FlDotData(
              getDotPainter: (spot, _, _, i) => FlDotCirclePainter(
                radius: points[i].isPersonalBest ? 6 : 4,
                color: points[i].isPersonalBest
                    ? AppColors.accent
                    : AppColors.accentAlt,
                strokeWidth: 2,
                strokeColor: AppColors.background,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Asks for a goal for [athlete] on [test] and saves it (or clears it).
Future<void> editGoal(
  BuildContext context,
  Athlete athlete,
  TestDef test, {
  double? current,
}) async {
  final db = AppScope.of(context);
  final ctrl = TextEditingController(
    text: current?.toStringAsFixed(test.decimals) ?? '',
  );
  final result = await showDialog<(bool clear, double? value)>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) {
        final v = parseNumber(ctrl.text);
        final ok = v != null && v > 0;
        return AlertDialog(
          title: Text('Goal for ${athlete.firstName}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${test.name}. ${test.lowerIsBetter ? 'Lower is better.' : 'Higher is better.'} '
                'It shows as a dashed gold line on the chart.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: Space.md),
              TextField(
                key: const Key('goal-value'),
                controller: ctrl,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Goal',
                  suffixText: test.unit,
                ),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) {
                  if (ok) Navigator.of(ctx).pop((false, v));
                },
              ),
            ],
          ),
          actions: [
            if (current != null)
              TextButton(
                onPressed: () => Navigator.of(ctx).pop((true, null)),
                child: const Text('Remove goal'),
              ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              key: const Key('save-goal'),
              onPressed: ok ? () => Navigator.of(ctx).pop((false, v)) : null,
              child: const Text('Save goal'),
            ),
          ],
        );
      },
    ),
  );
  ctrl.dispose();
  if (result == null) return;
  final (clear, value) = result;
  if (clear) {
    await db.clearGoal(athlete.id, test.id);
  } else if (value != null) {
    await db.setGoal(athlete.id, test.id, value);
  }
}
