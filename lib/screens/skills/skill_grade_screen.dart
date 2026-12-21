import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../skills/grading.dart';
import '../../skills/skill_library.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../../widgets/unsaved_guard.dart';
import 'skill_result_screen.dart';

/// Grade an athlete's skills. Areas can be skipped (for example Pitching for
/// a position player); ungraded skills are simply left out.
class SkillGradeScreen extends StatefulWidget {
  const SkillGradeScreen({super.key, required this.athlete, this.previous});

  final Athlete athlete;

  /// The last grades, shown as a hint on each skill.
  final Map<String, String>? previous;

  @override
  State<SkillGradeScreen> createState() => _SkillGradeScreenState();
}

class _SkillGradeScreenState extends State<SkillGradeScreen> {
  late GradeScale _scale = scaleForAge(_ageOn(_date));
  DateTime _date = dateOnly(DateTime.now());
  final Map<String, int> _grades = {};
  final _note = TextEditingController();
  late final List<SkillArea> _areas = areasFor(widget.athlete.sportId);
  late final Set<String> _skipped = {
    // Pitching and catching are only open by default for P and C.
    if (!widget.athlete.positionList.contains('P')) 'pitching',
    if (!widget.athlete.positionList.contains('C')) 'catching',
  };
  bool _saving = false;

  int? _ageOn(DateTime d) {
    final b = widget.athlete.birthDate;
    return b == null ? null : ageOn(b, d);
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _changeScale(GradeScale s) async {
    if (s == _scale) return;
    if (_grades.isNotEmpty) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Change the scale?'),
          content: const Text(
            'The grades you entered on this page are cleared.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Keep'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Change'),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    setState(() {
      _scale = s;
      _grades.clear();
    });
  }

  Future<void> _save() async {
    if (_grades.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Grade at least one skill first.')),
      );
      return;
    }
    setState(() => _saving = true);
    final db = AppScope.of(context);
    final sessionId = await db.addSkillGrading(
      athleteId: widget.athlete.id,
      gradedOn: _date,
      scale: _scale.code,
      grades: Map.of(_grades),
      note: _note.text.trim(),
    );
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SkillResultScreen(
          athleteId: widget.athlete.id,
          sessionId: sessionId,
        ),
      ),
    );
  }

  bool get _dirty => _grades.isNotEmpty || _note.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final age = _ageOn(_date);
    final suggested = scaleForAge(age);
    return UnsavedGuard(
      isDirty: () => _dirty,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Grade ${widget.athlete.firstName}'),
          actions: [
            TextButton(
              onPressed: _saving ? null : _save,
              child: const Text('Save'),
            ),
          ],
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
                      InkWell(
                        onTap: () async {
                          final d = await pickDay(context, _date);
                          if (d != null) setState(() => _date = dateOnly(d));
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: 'Date',
                            suffixIcon: Icon(Icons.calendar_today_outlined),
                          ),
                          child: Text(formatDate(_date)),
                        ),
                      ),
                      const SizedBox(height: Space.md),
                      Text(
                        'Scale',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: Space.xs),
                      SegmentedButton<GradeScale>(
                        segments: const [
                          ButtonSegment(
                            value: GradeScale.five,
                            label: Text('1 to 5'),
                          ),
                          ButtonSegment(
                            value: GradeScale.scout,
                            label: Text('20 to 80'),
                          ),
                        ],
                        selected: {_scale},
                        onSelectionChanged: (s) => _changeScale(s.first),
                      ),
                      const SizedBox(height: Space.xs),
                      Text(
                        age == null
                            ? 'No birth date saved. Athletes 15 and older use '
                                  '20 to 80; younger use 1 to 5.'
                            : 'Age $age: the ${suggested.label} is suggested.',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: Space.sm),
                      _ScaleKey(scale: _scale),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Space.md),
              for (final area in _areas) ...[
                _AreaCard(
                  area: area,
                  scale: _scale,
                  skipped: _skipped.contains(area.id),
                  grades: _grades,
                  previous: widget.previous,
                  onSkip: (skip) => setState(() {
                    if (skip) {
                      _skipped.add(area.id);
                      for (final s in area.skills) {
                        _grades.remove(s.id);
                      }
                    } else {
                      _skipped.remove(area.id);
                    }
                  }),
                  onGrade: (id, v) => setState(() {
                    if (_grades[id] == v) {
                      _grades.remove(id);
                    } else {
                      _grades[id] = v;
                    }
                  }),
                ),
                const SizedBox(height: Space.md),
              ],
              TextField(
                controller: _note,
                minLines: 1,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Note (optional)',
                  hintText: 'For example: graded at the winter showcase',
                ),
              ),
              const SizedBox(height: Space.lg),
              FilledButton(
                key: const Key('save-grades'),
                onPressed: _saving ? null : _save,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
                child: Text('Save ${_grades.length} grades and build program'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScaleKey extends StatelessWidget {
  const _ScaleKey({required this.scale});

  final GradeScale scale;

  @override
  Widget build(BuildContext context) {
    final points = scale == GradeScale.five
        ? const [1, 2, 3, 4, 5]
        : const [20, 30, 40, 50, 60, 70, 80];
    return Wrap(
      spacing: Space.sm,
      runSpacing: Space.xs,
      children: [
        for (final v in points)
          Text(
            '$v ${gradeLabel(scale, v)}',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
      ],
    );
  }
}

class _AreaCard extends StatelessWidget {
  const _AreaCard({
    required this.area,
    required this.scale,
    required this.skipped,
    required this.grades,
    required this.previous,
    required this.onSkip,
    required this.onGrade,
  });

  final SkillArea area;
  final GradeScale scale;
  final bool skipped;
  final Map<String, int> grades;
  final Map<String, String>? previous;
  final ValueChanged<bool> onSkip;
  final void Function(String skillId, int value) onGrade;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final done = area.skills.where((s) => grades.containsKey(s.id)).length;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(area.name, style: text.titleMedium)),
                if (!skipped)
                  Text(
                    '$done of ${area.skills.length}',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                const SizedBox(width: Space.sm),
                Switch(
                  key: Key('area-${area.id}'),
                  value: !skipped,
                  onChanged: (on) => onSkip(!on),
                ),
              ],
            ),
            if (skipped)
              Text(
                'Skipped. Turn on to grade this area.',
                style: TextStyle(color: AppColors.textSecondary),
              )
            else
              for (final s in area.skills)
                Padding(
                  padding: const EdgeInsets.only(top: Space.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        [
                          s.lookFor,
                          if (previous?[s.id] != null)
                            'Last time: ${previous![s.id]}',
                        ].join('\n'),
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: Space.xs + 2),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final v in scale.grades)
                            _GradeChip(
                              key: Key('grade-${s.id}-$v'),
                              value: v,
                              tooltip: gradeLabel(scale, v),
                              selected: grades[s.id] == v,
                              onTap: () => onGrade(s.id, v),
                            ),
                        ],
                      ),
                      if (grades[s.id] != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            gradeLabel(scale, grades[s.id]!),
                            style: TextStyle(
                              color: AppColors.accent,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class _GradeChip extends StatelessWidget {
  const _GradeChip({
    super.key,
    required this.value,
    required this.tooltip,
    required this.selected,
    required this.onTap,
  });

  final int value;
  final String tooltip;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: selected ? AppColors.accentFill : AppColors.surfaceRaised,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.sm),
          side: BorderSide(
            color: selected ? AppColors.accent : AppColors.border,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(Radii.sm),
          onTap: onTap,
          child: SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: Text(
                '$value',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: selected ? AppColors.onAccent : AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
