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

/// Enter one test's results for many athletes (or one, with [athleteId]).
class TestEntryScreen extends StatefulWidget {
  const TestEntryScreen({super.key, required this.test, this.athleteId});

  final TestDef test;
  final int? athleteId;

  @override
  State<TestEntryScreen> createState() => _TestEntryScreenState();
}

class _TestEntryScreenState extends State<TestEntryScreen> {
  DateTime _date = dateOnly(DateTime.now());
  final _note = TextEditingController();
  final Map<int, TextEditingController> _values = {};
  final Map<int, FocusNode> _focus = {};
  List<Athlete>? _athletes;
  Map<int, double> _bestBefore = {};
  String _query = '';
  bool _saving = false;

  TestDef get t => widget.test;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final db = AppScope.of(context);
    var list = await db.activeAthletes();
    if (widget.athleteId != null) {
      list = list.where((a) => a.id == widget.athleteId).toList();
    }
    final previous = await db.resultsForTest(t.id);
    final best = <int, double>{};
    for (final r in previous) {
      final b = best[r.athleteId];
      if (b == null || t.isBetter(r.value, b)) best[r.athleteId] = r.value;
    }
    if (!mounted) return;
    setState(() {
      _athletes = list;
      _bestBefore = best;
      for (final a in list) {
        _values[a.id] = TextEditingController();
        _focus[a.id] = FocusNode();
      }
    });
  }

  @override
  void dispose() {
    _note.dispose();
    for (final c in _values.values) {
      c.dispose();
    }
    for (final f in _focus.values) {
      f.dispose();
    }
    super.dispose();
  }

  /// Example shown in an empty result box, for example "0.00" for times.
  String get _hint => t.decimals == 0 ? '0' : '0.${'0' * t.decimals}';

  String? _error(String raw) {
    if (raw.trim().isEmpty) return null;
    final v = parseNumber(raw);
    if (v == null) return 'Not a number';
    if (v <= 0) return 'Must be more than 0';
    return null;
  }

  /// A gentle "is this a typo?" note; it never blocks saving.
  String? _warn(int athleteId, String raw) {
    if (raw.trim().isEmpty || _error(raw) != null) return null;
    return typoWarning(t, parseNumber(raw)!, best: _bestBefore[athleteId]);
  }

  Future<void> _save() async {
    final athletes = _athletes ?? const <Athlete>[];
    final rows = <TestResultsCompanion>[];
    var bad = 0;
    final pbs = <NewPb>[];
    final warnings = <String>[];
    for (final a in athletes) {
      final raw = _values[a.id]!.text;
      if (raw.trim().isEmpty) continue;
      if (_error(raw) != null) {
        bad++;
        continue;
      }
      final v = parseNumber(raw)!;
      final w = _warn(a.id, raw);
      if (w != null) warnings.add('${a.fullName}, ${t.format(v)}: $w');
      final prev = _bestBefore[a.id];
      if (prev != null && !isBodyMeasurement(t) && t.isBetter(v, prev)) {
        pbs.add((athlete: a.fullName, test: t.name, value: t.format(v)));
      }
      rows.add(
        TestResultsCompanion.insert(
          athleteId: a.id,
          testId: t.id,
          value: v,
          testedOn: _date,
          note: Value(_note.text.trim()),
        ),
      );
    }
    final messenger = ScaffoldMessenger.of(context);
    if (bad > 0) {
      messenger.showSnackBar(
        SnackBar(content: Text('Fix the $bad entry(s) marked in red first.')),
      );
      return;
    }
    if (rows.isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Enter at least one result.')),
      );
      return;
    }
    if (warnings.isNotEmpty) {
      final ok = await confirmTypoWarnings(context, warnings);
      if (!ok || !mounted) return;
    }
    setState(() => _saving = true);
    await AppScope.of(context).addTestResults(rows);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Saved ${rows.length} result${rows.length == 1 ? '' : 's'}'
          '${pbs.isNotEmpty ? ' · ${pbs.length} new personal best${pbs.length == 1 ? '' : 's'}!' : ''}',
        ),
      ),
    );
    if (!mounted) return;
    celebratePersonalBests(context, pbs);
    Navigator.of(context).pop();
  }

  bool get _dirty => _values.values.any((c) => c.text.trim().isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final athletes = _athletes;
    final shown = athletes
        ?.where((a) => a.fullName.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    return UnsavedGuard(
      isDirty: () => _dirty,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.name),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: Space.md),
              child: FilledButton(
                onPressed: _saving ? null : _save,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
        body: athletes == null
            ? const Center(child: CircularProgressIndicator())
            : athletes.isEmpty
            ? const EmptyState(
                icon: Icons.groups_outlined,
                title: 'No athletes yet',
                message: 'Add athletes on the Athletes tab, then come back.',
              )
            : PageBody(
                child: ListView(
                  padding: const EdgeInsets.all(Space.lg),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(Space.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              '${t.lowerIsBetter ? 'Lower' : 'Higher'} is better. '
                              'Enter ${t.unit}. Leave blank to skip an athlete.'
                              '${t.hint == null ? '' : '\n${t.hint}'}',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                            const SizedBox(height: Space.md),
                            InkWell(
                              onTap: () async {
                                final d = await pickDay(context, _date);
                                if (d != null) setState(() => _date = d);
                              },
                              child: InputDecorator(
                                decoration: const InputDecoration(
                                  labelText: 'Test date',
                                  suffixIcon: Icon(
                                    Icons.calendar_today_outlined,
                                  ),
                                ),
                                child: Text(formatDate(_date)),
                              ),
                            ),
                            const SizedBox(height: Space.md),
                            TextField(
                              controller: _note,
                              decoration: const InputDecoration(
                                labelText: 'Note (optional)',
                                hintText: 'For example: turf, laser timed',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (athletes.length > 6) ...[
                      const SizedBox(height: Space.md),
                      TextField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: 'Find athlete',
                        ),
                        onChanged: (v) => setState(() => _query = v),
                      ),
                    ],
                    const SizedBox(height: Space.md),
                    for (final a in shown!)
                      Padding(
                        padding: const EdgeInsets.only(bottom: Space.sm),
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            // Tapping anywhere on the row puts the cursor in
                            // the result box.
                            onTap: () => _focus[a.id]!.requestFocus(),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: Space.md,
                                vertical: Space.sm + 4,
                              ),
                              child: Row(
                                children: [
                                  AthleteAvatar(
                                    initials: a.initials,
                                    athleteId: a.id,
                                    size: 36,
                                  ),
                                  const SizedBox(width: Space.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          a.fullName,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          _bestBefore[a.id] == null
                                              ? 'No result yet'
                                              : 'Best ${t.format(_bestBefore[a.id]!)}',
                                          style: TextStyle(
                                            color: AppColors.textSecondary,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 150,
                                    child: ValueListenableBuilder(
                                      valueListenable: _values[a.id]!,
                                      builder: (context, v, _) => TextField(
                                        key: ValueKey('value-${a.id}'),
                                        controller: _values[a.id],
                                        focusNode: _focus[a.id],
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(
                                            RegExp(r'[0-9.,\-]'),
                                          ),
                                        ],
                                        textAlign: TextAlign.end,
                                        keyboardType:
                                            const TextInputType.numberWithOptions(
                                              decimal: true,
                                            ),
                                        textInputAction: TextInputAction.next,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.accent,
                                        ),
                                        decoration: InputDecoration(
                                          hintText: _hint,
                                          hintStyle: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.textSecondary,
                                          ),
                                          suffixText: t.unit,
                                          errorText: _error(v.text),
                                          helperText: _warn(a.id, v.text),
                                          helperMaxLines: 4,
                                          helperStyle: TextStyle(
                                            color: AppColors.warning,
                                            fontSize: 11,
                                          ),
                                          isDense: true,
                                          filled: true,
                                          fillColor: AppColors.surfaceRaised,
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 12,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              Radii.sm,
                                            ),
                                            borderSide: BorderSide(
                                              color: AppColors.border,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              Radii.sm,
                                            ),
                                            borderSide: BorderSide(
                                              color: AppColors.accent,
                                              width: 2,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              Radii.sm,
                                            ),
                                            borderSide: BorderSide(
                                              color: AppColors.danger,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      Radii.sm,
                                                    ),
                                                borderSide: BorderSide(
                                                  color: AppColors.danger,
                                                  width: 2,
                                                ),
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: Space.md),
                    FilledButton(
                      onPressed: _saving ? null : _save,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                      child: const Text('Save results'),
                    ),
                    const SizedBox(height: Space.xl),
                  ],
                ),
              ),
      ),
    );
  }
}
