import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../fms/fms.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../../widgets/unsaved_guard.dart';
import 'fms_guide_screen.dart';
import 'fms_result_screen.dart';

/// Enter a movement screen for one athlete, laid out like the paper score
/// sheet: each test with its raw score per side, final score, the clearing
/// tests that belong to it, and a comments box.
class FmsEntryScreen extends StatefulWidget {
  const FmsEntryScreen({super.key, required this.athlete});

  final Athlete athlete;

  @override
  State<FmsEntryScreen> createState() => _FmsEntryScreenState();
}

/// Sides in score-sheet order: right first.
const _sides = [(1, 'R'), (0, 'L')];

class _FmsEntryScreenState extends State<FmsEntryScreen> {
  DateTime _date = dateOnly(DateTime.now());

  /// Scores per test; [left, right]. One-sided tests use left only.
  final Map<FmsTest, List<int?>> _scores = {
    for (final t in FmsTest.values) t: [null, null],
  };

  /// Clearing tests; [left, right] where there are two sides.
  final List<bool> _shoulderPain = [false, false];
  final List<bool> _anklePain = [false, false];
  final List<String?> _ankleMobility = [null, null];
  bool _extensionPain = false;
  bool _flexionPain = false;

  final Map<FmsTest, TextEditingController> _comments = {
    for (final t in FmsTest.values) t: TextEditingController(),
  };
  final _tibia = TextEditingController();
  final _hand = TextEditingController();
  final _notes = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [..._comments.values, _tibia, _hand, _notes]) {
      c.dispose();
    }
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
      shoulderClearingPain: _shoulderPain[0] || _shoulderPain[1],
      extensionClearingPain: _extensionPain,
      flexionClearingPain: _flexionPain,
      ankleClearingPainL: _anklePain[0],
      ankleClearingPainR: _anklePain[1],
      ankleMobilityL: _ankleMobility[0],
      ankleMobilityR: _ankleMobility[1],
    );
  }

  /// Final score shown on the card, or null until the raw scores are in.
  int? _final(FmsTest t, FmsScores s) {
    final sc = _scores[t]!;
    if (sc[0] == null || (t.bilateral && sc[1] == null)) {
      return s.clearingPain(t) ? 0 : null;
    }
    return s.score(t);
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
        shoulderClearingPainL: _shoulderPain[0],
        shoulderClearingPainR: _shoulderPain[1],
        tibiaHeight: parseNumber(_tibia.text),
        handLength: parseNumber(_hand.text),
        comments: {
          for (final e in _comments.entries) e.key: e.value.text.trim(),
        },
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

  Widget _sideLabel(String name) => SizedBox(
    width: 28,
    child: Text(
      name,
      style: TextStyle(
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  /// A pain +/- switch for one side (or one switch when [side] is null).
  Widget _painSwitch({
    required String keyName,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _sideLabel(label),
        Switch(
          key: ValueKey(keyName),
          value: value,
          activeThumbColor: AppColors.danger,
          onChanged: onChanged,
        ),
        SizedBox(
          width: 52,
          child: Text(
            value ? 'Pain +' : 'No pain',
            style: TextStyle(
              fontSize: 12,
              color: value ? AppColors.danger : AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _clearing(String title, String subtitle, List<Widget> controls) {
    return Container(
      margin: const EdgeInsets.only(top: Space.md),
      padding: const EdgeInsets.only(top: Space.sm),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.border, style: BorderStyle.solid),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: AppColors.accentAlt,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: Space.xs),
          Wrap(spacing: Space.lg, runSpacing: Space.xs, children: controls),
        ],
      ),
    );
  }

  List<Widget> _clearingsFor(FmsTest t) {
    switch (t) {
      case FmsTest.inlineLunge:
        return [
          _clearing(
            'Ankle clearing: pain',
            'Pain is a referral flag; it does not change the lunge score.',
            [
              for (final (side, name) in _sides)
                _painSwitch(
                  keyName: 'ankle-pain-$side',
                  label: name,
                  value: _anklePain[side],
                  onChanged: (v) => setState(() => _anklePain[side] = v),
                ),
            ],
          ),
          _clearing(
            'Ankle clearing: mobility',
            'Red = limited, yellow = borderline, green = clear.',
            [
              for (final (side, name) in _sides)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _sideLabel(name),
                    SegmentedButton<String>(
                      key: ValueKey('ankle-mobility-$side'),
                      emptySelectionAllowed: true,
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: 'red', label: Text('R')),
                        ButtonSegment(value: 'yellow', label: Text('Y')),
                        ButtonSegment(value: 'green', label: Text('G')),
                      ],
                      selected: {?_ankleMobility[side]},
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.resolveWith(
                          (states) => states.contains(WidgetState.selected)
                              ? _rygColor(_ankleMobility[side])
                                    .withValues(alpha: 0.25)
                              : null,
                        ),
                      ),
                      onSelectionChanged: (s) => setState(
                        () => _ankleMobility[side] = s.isEmpty ? null : s.first,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ];
      case FmsTest.shoulderMobility:
        return [
          _clearing(
            'Shoulder clearing',
            'Pain on either side scores shoulder mobility 0.',
            [
              for (final (side, name) in _sides)
                _painSwitch(
                  keyName: 'shoulder-pain-$side',
                  label: name,
                  value: _shoulderPain[side],
                  onChanged: (v) => setState(() => _shoulderPain[side] = v),
                ),
            ],
          ),
        ];
      case FmsTest.trunkStabilityPushUp:
        return [
          _clearing('Extension clearing', 'Pain scores the push-up 0.', [
            _painSwitch(
              keyName: 'extension-pain',
              label: '',
              value: _extensionPain,
              onChanged: (v) => setState(() => _extensionPain = v),
            ),
          ]),
        ];
      case FmsTest.rotaryStability:
        return [
          _clearing('Flexion clearing', 'Pain scores rotary stability 0.', [
            _painSwitch(
              keyName: 'flexion-pain',
              label: '',
              value: _flexionPain,
              onChanged: (v) => setState(() => _flexionPain = v),
            ),
          ]),
        ];
      default:
        return const [];
    }
  }

  bool get _dirty =>
      _scores.values.any((s) => s.any((v) => v != null)) ||
      [
        ..._shoulderPain,
        ..._anklePain,
        _extensionPain,
        _flexionPain,
      ].any((p) => p) ||
      _ankleMobility.any((m) => m != null) ||
      [
        ..._comments.values,
        _tibia,
        _hand,
        _notes,
      ].any((c) => c.text.trim().isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final s = _build();
    final a = widget.athlete;
    return UnsavedGuard(
      isDirty: () => _dirty,
      child: Scaffold(
        appBar: AppBar(title: Text('FMS · ${a.fullName}')),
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
                Text(
                  '${s.total}',
                  style: kStatNumberStyle,
                  key: const ValueKey('fms-total'),
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    _complete
                        ? 'Total screen score, out of 21'
                        : 'Total, out of 21 · not finished',
                    style: TextStyle(color: AppColors.textSecondary),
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
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Space.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.fullName, style: text.titleMedium),
                      const SizedBox(height: Space.xs),
                      Wrap(
                        spacing: Space.md,
                        runSpacing: Space.xs,
                        children: [
                          Text(
                            'DOB: ${a.birthDate == null ? 'not set' : formatDate(a.birthDate!)}',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                          Text(
                            'Age: ${a.age ?? '-'}',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                          Text(
                            'Sex: ${sexLabel(a.sex)}',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                      const SizedBox(height: Space.md),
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
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              key: const ValueKey('tibia-height'),
                              controller: _tibia,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9.,]'),
                                ),
                              ],
                              decoration: const InputDecoration(
                                labelText: 'Tibia height (optional)',
                                suffixText: 'in',
                              ),
                            ),
                          ),
                          const SizedBox(width: Space.md),
                          Expanded(
                            child: TextField(
                              key: const ValueKey('hand-length'),
                              controller: _hand,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9.,]'),
                                ),
                              ],
                              decoration: const InputDecoration(
                                labelText: 'Hand length (optional)',
                                suffixText: 'in',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Space.md),
              Text(
                'Raw score: 3 = perfect, 2 = with compensation, 1 = cannot do '
                'it, 0 = pain. The final score is the lower side, or 0 if its '
                'clearing test is painful.',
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
              const SizedBox(height: Space.sm),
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
                                icon: Icon(
                                  Icons.info_outline,
                                  color: AppColors.accentAlt,
                                ),
                                onPressed: () => showFmsInfo(context, t),
                              ),
                              _FinalScore(value: _final(t, s)),
                            ],
                          ),
                          const SizedBox(height: Space.xs),
                          Text(
                            'Raw score',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 2),
                          if (t.bilateral)
                            Wrap(
                              spacing: Space.lg,
                              runSpacing: Space.sm,
                              children: [
                                for (final (side, name) in _sides)
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _sideLabel(name),
                                      _scoreButtons(t, side),
                                    ],
                                  ),
                              ],
                            )
                          else
                            _scoreButtons(t, 0),
                          ..._clearingsFor(t),
                          const SizedBox(height: Space.md),
                          TextField(
                            key: ValueKey('comment-${t.name}'),
                            controller: _comments[t],
                            minLines: 1,
                            maxLines: 3,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: const InputDecoration(
                              labelText: 'Comments',
                              isDense: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: Space.sm),
              TextField(
                controller: _notes,
                decoration: const InputDecoration(
                  labelText: 'Overall notes (optional)',
                ),
                minLines: 2,
                maxLines: 5,
              ),
              const SizedBox(height: Space.xl),
            ],
          ),
        ),
      ),
    );
  }
}

Color _rygColor(String? c) => switch (c) {
  'red' => AppColors.danger,
  'yellow' => AppColors.accent,
  'green' => AppColors.success,
  _ => AppColors.textSecondary,
};

/// The test's final score in a gold box, like the score sheet's column.
class _FinalScore extends StatelessWidget {
  const _FinalScore({required this.value});

  final int? value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceRaised,
        borderRadius: BorderRadius.circular(Radii.sm),
        border: Border.all(
          color: value == null ? AppColors.border : AppColors.accent,
        ),
      ),
      child: Column(
        children: [
          Text(
            value?.toString() ?? '-',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: value == 0
                  ? AppColors.danger
                  : (value == null
                        ? AppColors.textSecondary
                        : AppColors.accent),
            ),
          ),
          Text(
            'Final',
            style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
