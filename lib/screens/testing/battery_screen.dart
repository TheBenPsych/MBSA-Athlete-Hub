import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../config/test_library.dart';
import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../testday/test_day.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../../widgets/unsaved_guard.dart';
import '../../widgets/pb_celebration.dart';
import 'typo_dialog.dart';

/// Test day: enter every test in a battery for every athlete on one page,
/// with typo warnings and a stopwatch.
class BatteryScreen extends StatefulWidget {
  const BatteryScreen({super.key, required this.battery});

  final TestBattery battery;

  @override
  State<BatteryScreen> createState() => _BatteryScreenState();
}

/// One box: an athlete and a test.
typedef _Cell = (int athleteId, String testId);

class _BatteryScreenState extends State<BatteryScreen> {
  DateTime _date = dateOnly(DateTime.now());
  List<Athlete>? _athletes;
  final Map<_Cell, TextEditingController> _values = {};
  final Map<_Cell, FocusNode> _focus = {};
  final Map<_Cell, double> _best = {};
  String _query = '';
  String? _team;
  _Cell? _lastFocused;
  bool _saving = false;

  // Stopwatch
  final _watch = Stopwatch();
  Timer? _ticker;

  List<TestDef> get _tests => widget.battery.tests;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_athletes == null) _load();
  }

  Future<void> _load() async {
    final db = AppScope.of(context);
    final list = await db.activeAthletes();
    final results = await db.allResults();
    for (final r in results) {
      final t = testById(r.testId);
      if (t == null) continue;
      final key = (r.athleteId, r.testId);
      final b = _best[key];
      if (b == null || t.isBetter(r.value, b)) _best[key] = r.value;
    }
    if (!mounted) return;
    setState(() {
      _athletes = list;
      for (final a in list) {
        for (final t in _tests) {
          final key = (a.id, t.id);
          _values[key] = TextEditingController()
            ..addListener(() => setState(() {}));
          _focus[key] = FocusNode()
            ..addListener(() {
              if (_focus[key]!.hasFocus) _lastFocused = key;
            });
        }
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    for (final c in _values.values) {
      c.dispose();
    }
    for (final f in _focus.values) {
      f.dispose();
    }
    super.dispose();
  }

  String? _warning(_Cell key) {
    final raw = _values[key]!.text.trim();
    if (raw.isEmpty) return null;
    final t = testById(key.$2)!;
    final v = parseNumber(raw);
    if (v == null) return 'Not a number';
    if (v <= 0) return 'Must be more than 0';
    return typoWarning(t, v, best: _best[key]);
  }

  int get _filled =>
      _values.values.where((c) => c.text.trim().isNotEmpty).length;

  void _toggleWatch() {
    if (_watch.isRunning) {
      _watch.stop();
      _ticker?.cancel();
      final key = _lastFocused;
      final t = key == null ? null : testById(key.$2);
      if (key != null && t != null && t.unit == 's') {
        _values[key]!.text = stopwatchValue(_watch.elapsed, t.decimals);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            content: Text(
              '${_values[key]!.text} s entered for '
              '${_athletes!.firstWhere((a) => a.id == key.$1).firstName}, '
              '${t.name}',
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Tap a time box (seconds) first, then start the stopwatch.',
            ),
          ),
        );
      }
      setState(() {});
    } else {
      _watch
        ..reset()
        ..start();
      _ticker = Timer.periodic(
        const Duration(milliseconds: 50),
        (_) => setState(() {}),
      );
      setState(() {});
    }
  }

  Future<void> _save() async {
    final rows = <TestResultsCompanion>[];
    final warnings = <String>[];
    final pbs = <NewPb>[];
    for (final e in _values.entries) {
      final raw = e.value.text.trim();
      if (raw.isEmpty) continue;
      final v = parseNumber(raw);
      final a = _athletes!.firstWhere((a) => a.id == e.key.$1);
      final t = testById(e.key.$2)!;
      if (v == null || v <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${a.fullName}, ${t.name}: '
              '${v == null ? 'not a number' : 'must be more than 0'}.',
            ),
          ),
        );
        return;
      }
      final w = _warning(e.key);
      if (w != null) warnings.add('${a.fullName}, ${t.format(v)}: $w');
      final prev = _best[e.key];
      if (prev != null && !isBodyMeasurement(t) && t.isBetter(v, prev)) {
        pbs.add((athlete: a.fullName, test: t.name, value: t.format(v)));
      }
      rows.add(
        TestResultsCompanion.insert(
          athleteId: a.id,
          testId: t.id,
          value: v,
          testedOn: _date,
          note: Value(widget.battery.name),
        ),
      );
    }
    if (rows.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Type at least one result first.')),
      );
      return;
    }
    if (warnings.isNotEmpty) {
      final ok = await confirmTypoWarnings(context, warnings);
      if (!ok || !mounted) return;
    }
    setState(() => _saving = true);
    if (!mounted) return;
    await AppScope.of(context).addTestResults(rows);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Saved ${rows.length} results.')));
    celebratePersonalBests(context, pbs);
    Navigator.of(context).pop();
  }

  bool get _dirty => _filled > 0;

  @override
  Widget build(BuildContext context) {
    final athletes = _athletes;
    final teams = {
      for (final a in athletes ?? const <Athlete>[])
        if (a.team.isNotEmpty) a.team,
    }.toList()..sort();
    final q = _query.trim().toLowerCase();
    final shown = (athletes ?? const <Athlete>[])
        .where(
          (a) =>
              (q.isEmpty || a.fullName.toLowerCase().contains(q)) &&
              (_team == null || a.team == _team),
        )
        .toList();
    final secs = _watch.elapsed.inMilliseconds / 1000;
    return UnsavedGuard(
      isDirty: () => _dirty,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.battery.name),
          actions: [
            TextButton(
              onPressed: _saving ? null : _save,
              child: const Text('Save'),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.lg,
              Space.sm,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                Icon(Icons.timer_outlined, color: AppColors.accentAlt),
                const SizedBox(width: Space.sm),
                SizedBox(
                  width: 84,
                  child: Text(
                    secs.toStringAsFixed(2),
                    key: const Key('stopwatch-time'),
                    style: kStatNumberStyle.copyWith(fontSize: 26),
                  ),
                ),
                FilledButton.tonal(
                  key: const Key('stopwatch'),
                  onPressed: _toggleWatch,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(88, 48),
                  ),
                  child: Text(_watch.isRunning ? 'Stop' : 'Start'),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    heightFactor: 1,
                    child: FilledButton(
                      key: const Key('save-battery'),
                      onPressed: _saving ? null : _save,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 48),
                      ),
                      // Shrinks instead of overflowing with large phone text.
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          _filled == 0 ? 'Save all' : 'Save all ($_filled)',
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        body: athletes == null
            ? const Center(child: CircularProgressIndicator())
            : PageBody(
                child: ListView(
                  padding: const EdgeInsets.all(Space.lg),
                  children: [
                    Text(
                      _tests.map((t) => t.name).join(' · '),
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: Space.md),
                    InkWell(
                      onTap: () async {
                        final d = await pickDay(context, _date);
                        if (d != null) setState(() => _date = dateOnly(d));
                      },
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Test date',
                          suffixIcon: Icon(Icons.calendar_today_outlined),
                        ),
                        child: Text(formatDate(_date)),
                      ),
                    ),
                    const SizedBox(height: Space.md),
                    TextField(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Find athlete',
                      ),
                      onChanged: (v) => setState(() => _query = v),
                    ),
                    if (teams.isNotEmpty) ...[
                      const SizedBox(height: Space.sm),
                      Wrap(
                        spacing: Space.sm,
                        children: [
                          ChoiceChip(
                            label: const Text('Everyone'),
                            selected: _team == null,
                            onSelected: (_) => setState(() => _team = null),
                          ),
                          for (final t in teams)
                            ChoiceChip(
                              label: Text(t),
                              selected: _team == t,
                              onSelected: (_) => setState(() => _team = t),
                            ),
                        ],
                      ),
                    ],
                    const SizedBox(height: Space.sm),
                    Text(
                      'Leave a box empty to skip it. Press Enter or Tab to jump '
                      'to the next box. For timed tests, tap the box, then use '
                      'the stopwatch below.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: Space.md),
                    if (athletes.isEmpty)
                      Text(
                        'Add athletes first (Athletes tab).',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    for (final a in shown) _athleteCard(a),
                    const SizedBox(height: Space.xl),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _athleteCard(Athlete a) {
    return Card(
      margin: const EdgeInsets.only(bottom: Space.sm),
      child: Padding(
        padding: const EdgeInsets.all(Space.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AthleteAvatar(initials: a.initials, athleteId: a.id, size: 32),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    a.fullName,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.sm),
            FillGrid(
              minWidth: 180,
              children: [for (final t in _tests) _cell(a, t)],
            ),
          ],
        ),
      ),
    );
  }

  Widget _cell(Athlete a, TestDef t) {
    final key = (a.id, t.id);
    final warning = _warning(key);
    final best = _best[key];
    return TextField(
      key: ValueKey('cell-${a.id}-${t.id}'),
      controller: _values[key],
      focusNode: _focus[key],
      textInputAction: TextInputAction.next,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\-]')),
      ],
      style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.accent),
      decoration: InputDecoration(
        labelText: t.name,
        labelStyle: const TextStyle(fontSize: 14),
        hintText: best == null
            ? '0.${'0' * t.decimals}'
            : 'Best ${t.format(best)}',
        suffixText: t.unit,
        isDense: true,
        filled: true,
        fillColor: AppColors.surfaceRaised,
        helperText: warning,
        helperMaxLines: 4,
        helperStyle: TextStyle(color: AppColors.warning, fontSize: 11),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.sm),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.sm),
          borderSide: BorderSide(
            color: warning == null ? AppColors.border : AppColors.warning,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.sm),
          borderSide: BorderSide(color: AppColors.accent, width: 2),
        ),
      ),
    );
  }
}
