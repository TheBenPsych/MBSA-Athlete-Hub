import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../fms/fms.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import 'fms_guide_screen.dart';
import 'fms_result_screen.dart';

/// Enter a movement screen for one athlete.
class FmsEntryScreen extends StatefulWidget {
  const FmsEntryScreen({super.key, required this.athlete});

  final Athlete athlete;

  @override
  State<FmsEntryScreen> createState() => _FmsEntryScreenState();
}

class _FmsEntryScreenState extends State<FmsEntryScreen> {
  DateTime _date = dateOnly(DateTime.now());

  /// Scores per test; [left, right]. One-sided tests use left only.
  final Map<FmsTest, List<int?>> _scores = {
    for (final t in FmsTest.values) t: [null, null],
  };
  bool _shoulderPain = false;
  bool _extensionPain = false;
  bool _flexionPain = false;
  final _notes = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  bool get _complete => FmsTest.values.every(
    (t) => _scores[t]![0] != null && (!t.bilateral || _scores[t]![1] != null),
  );

  FmsScores _build() {
    int l(FmsTest t) => _scores[t]![0] ?? 0;
    int r(FmsTest t) => t.bilateral ? (_scores[t]![1] ?? 0) : l(t);
    return FmsScores(
      deepSquat: l(FmsTest.deepSquat),
      hurdleStepL: l(FmsTest.hurdleStep),
      hurdleStepR: r(FmsTest.hurdleStep),
      inlineLungeL: l(FmsTest.inlineLunge),
      inlineLungeR: r(FmsTest.inlineLunge),
      shoulderMobilityL: l(FmsTest.shoulderMobility),
      shoulderMobilityR: r(FmsTest.shoulderMobility),
      aslrL: l(FmsTest.activeStraightLegRaise),
      aslrR: r(FmsTest.activeStraightLegRaise),
      trunkStabilityPushUp: l(FmsTest.trunkStabilityPushUp),
      rotaryStabilityL: l(FmsTest.rotaryStability),
      rotaryStabilityR: r(FmsTest.rotaryStability),
      shoulderClearingPain: _shoulderPain,
      extensionClearingPain: _extensionPain,
      flexionClearingPain: _flexionPain,
    );
  }

  Future<void> _save() async {
    if (!_complete) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Score every test (and both sides).')),
      );
      return;
    }
    setState(() => _saving = true);
    final db = AppScope.of(context);
    final scores = _build();
    final id = await db.addFmsScreen(
      fmsCompanion(
        athleteId: widget.athlete.id,
        screenedOn: _date,
        s: scores,
        notes: _notes.text.trim(),
      ),
    );
    final saved = await db.getFmsScreen(id);
    final earlier = await db.latestFmsBefore(widget.athlete.id, id);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => FmsResultScreen(
          athlete: widget.athlete,
          screen: saved,
          previous: earlier,
        ),
      ),
    );
  }

  Widget _scoreButtons(FmsTest t, int side) {
    return SegmentedButton<int>(
      key: ValueKey('fms-${t.name}-$side'),
      emptySelectionAllowed: true,
      showSelectedIcon: false,
      segments: [
        for (var v = 0; v <= 3; v++) ButtonSegment(value: v, label: Text('$v')),
      ],
      selected: {?_scores[t]![side]},
      onSelectionChanged: (s) =>
          setState(() => _scores[t]![side] = s.isEmpty ? null : s.first),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final total = _build().total;
    return Scaffold(
      appBar: AppBar(title: Text('FMS · ${widget.athlete.fullName}')),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            Space.lg,
            Space.sm,
            Space.lg,
            Space.sm,
          ),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              Text(
                '$total',
                style: kStatNumberStyle,
                key: const ValueKey('fms-total'),
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  _complete ? 'out of 21' : 'out of 21 · not finished',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ),
              FilledButton(
                onPressed: _saving ? null : _save,
                child: const Text('Save and see program'),
              ),
            ],
          ),
        ),
      ),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            InkWell(
              onTap: () async {
                final d = await pickDay(context, _date);
                if (d != null) setState(() => _date = d);
              },
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Screen date',
                  suffixIcon: Icon(Icons.calendar_today_outlined),
                ),
                child: Text(formatDate(_date)),
              ),
            ),
            const SizedBox(height: Space.md),
            const Text(
              '3 = perfect, 2 = with compensation, 1 = cannot do it, '
              '0 = pain. Score left and right separately where shown.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const FmsGuideScreen(),
                  ),
                ),
                icon: const Icon(Icons.menu_book_outlined),
                label: const Text('How the screen works'),
              ),
            ),
            const SizedBox(height: Space.md),
            for (final t in FmsTest.values)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.sm),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(Space.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(t.label, style: text.titleMedium),
                            ),
                            IconButton(
                              key: ValueKey('info-${t.name}'),
                              tooltip: 'What is this test?',
                              icon: const Icon(
                                Icons.info_outline,
                                color: AppColors.accentAlt,
                              ),
                              onPressed: () => showFmsInfo(context, t),
                            ),
                          ],
                        ),
                        const SizedBox(height: Space.xs),
                        if (t.bilateral)
                          Wrap(
                            spacing: Space.lg,
                            runSpacing: Space.sm,
                            children: [
                              for (final (side, name) in const [
                                (0, 'Left'),
                                (1, 'Right'),
                              ])
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: 44,
                                      child: Text(
                                        name,
                                        style: const TextStyle(
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                    ),
                                    _scoreButtons(t, side),
                                  ],
                                ),
                            ],
                          )
                        else
                          _scoreButtons(t, 0),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: Space.sm),
            SectionCard(
              icon: Icons.healing_outlined,
              title: 'Clearing tests',
              subtitle:
                  'Turn on if the test caused pain. Pain scores the '
                  'matching test 0.',
              child: Column(
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Shoulder clearing (impingement)'),
                    subtitle: const Text('Affects shoulder mobility'),
                    value: _shoulderPain,
                    onChanged: (v) => setState(() => _shoulderPain = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Spinal extension clearing'),
                    subtitle: const Text('Affects trunk stability push-up'),
                    value: _extensionPain,
                    onChanged: (v) => setState(() => _extensionPain = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Spinal flexion clearing'),
                    subtitle: const Text('Affects rotary stability'),
                    value: _flexionPain,
                    onChanged: (v) => setState(() => _flexionPain = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            TextField(
              controller: _notes,
              decoration: const InputDecoration(labelText: 'Notes (optional)'),
              minLines: 2,
              maxLines: 5,
            ),
            const SizedBox(height: Space.xl),
          ],
        ),
      ),
    );
  }
}
