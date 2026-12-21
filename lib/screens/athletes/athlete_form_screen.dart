import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

import '../../config/sports.dart';
import '../../data/app_scope.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../../widgets/unsaved_guard.dart';

/// Add a new athlete, or edit one when [athlete] is given.
class AthleteFormScreen extends StatefulWidget {
  const AthleteFormScreen({super.key, this.athlete});

  final Athlete? athlete;

  @override
  State<AthleteFormScreen> createState() => _AthleteFormScreenState();
}

class _AthleteFormScreenState extends State<AthleteFormScreen> {
  final _form = GlobalKey<FormState>();
  late final _first = TextEditingController(text: widget.athlete?.firstName);
  late final _last = TextEditingController(text: widget.athlete?.lastName);
  late final _team = TextEditingController(text: widget.athlete?.team);
  late final _school = TextEditingController(text: widget.athlete?.school);
  late final _phone = TextEditingController(text: widget.athlete?.phone);
  late final _email = TextEditingController(text: widget.athlete?.email);
  late final _gName = TextEditingController(text: widget.athlete?.guardianName);
  late final _gPhone = TextEditingController(
    text: widget.athlete?.guardianPhone,
  );
  late final _gEmail = TextEditingController(
    text: widget.athlete?.guardianEmail,
  );
  late final _notes = TextEditingController(text: widget.athlete?.notes);

  DateTime? _birth;
  String _sportId = 'baseball';
  final Set<String> _positions = {};
  String? _bats;
  String? _throws;
  String? _sex;
  List<String> _enabledSports = const ['baseball'];
  bool _saving = false;
  late List<Object?> _opened;

  bool get _isEdit => widget.athlete != null;

  @override
  void initState() {
    super.initState();
    final a = widget.athlete;
    if (a != null) {
      _birth = a.birthDate;
      _sportId = a.sportId;
      _positions.addAll(a.positions.split(',').where((p) => p.isNotEmpty));
      _bats = a.bats;
      _throws = a.throws;
      _sex = a.sex;
    }
    _opened = _snapshot();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadSports());
  }

  Future<void> _loadSports() async {
    final ids = await AppScope.of(context).getEnabledSportIds();
    if (!mounted) return;
    final touched = _dirty;
    setState(() {
      _enabledSports = {...ids, _sportId}.toList();
      if (!_isEdit && !ids.contains(_sportId)) _sportId = ids.first;
    });
    // The sport the app picked itself is not a change by the coach.
    if (!touched) _opened = _snapshot();
  }

  @override
  void dispose() {
    for (final c in [
      _first,
      _last,
      _team,
      _school,
      _phone,
      _email,
      _gName,
      _gPhone,
      _gEmail,
      _notes,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final db = AppScope.of(context);
    final sport = sportById(_sportId);
    final positions = (sport?.positions ?? const <String>[])
        .where(_positions.contains)
        .join(',');
    final row = AthletesCompanion(
      firstName: Value(_first.text.trim()),
      lastName: Value(_last.text.trim()),
      birthDate: Value(_birth),
      sportId: Value(_sportId),
      positions: Value(positions),
      bats: Value(_bats),
      throws: Value(_throws),
      sex: Value(_sex),
      team: Value(_team.text.trim()),
      school: Value(_school.text.trim()),
      phone: Value(_phone.text.trim()),
      email: Value(_email.text.trim()),
      guardianName: Value(_gName.text.trim()),
      guardianPhone: Value(_gPhone.text.trim()),
      guardianEmail: Value(_gEmail.text.trim()),
      notes: Value(_notes.text.trim()),
    );
    if (_isEdit) {
      await db.updateAthlete(widget.athlete!.id, row);
    } else {
      await db.addAthlete(row);
    }
    if (mounted) Navigator.of(context).pop();
  }

  /// Everything on the form as one list, to tell whether it was changed.
  List<Object?> _snapshot() => [
    for (final c in [
      _first,
      _last,
      _team,
      _school,
      _phone,
      _email,
      _gName,
      _gPhone,
      _gEmail,
      _notes,
    ])
      c.text.trim(),
    _birth,
    _sportId,
    _bats,
    _throws,
    _sex,
    ...(_positions.toList()..sort()),
  ];

  bool get _dirty => !listEquals(_snapshot(), _opened);

  @override
  Widget build(BuildContext context) {
    final sport = sportById(_sportId);
    final age = _birth == null ? null : ageOn(_birth!, DateTime.now());
    final isMinor = age != null && age < 18;
    return UnsavedGuard(
      isDirty: () => _dirty,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isEdit ? 'Edit athlete' : 'Add athlete'),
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
        body: Form(
          key: _form,
          child: PageBody(
            child: ListView(
              padding: const EdgeInsets.all(Space.lg),
              children: [
                _Group(
                  title: 'Name',
                  children: [
                    _Row(
                      children: [
                        TextFormField(
                          controller: _first,
                          decoration: const InputDecoration(
                            labelText: 'First name *',
                          ),
                          textCapitalization: TextCapitalization.words,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Required'
                              : null,
                        ),
                        TextFormField(
                          controller: _last,
                          decoration: const InputDecoration(
                            labelText: 'Last name *',
                          ),
                          textCapitalization: TextCapitalization.words,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Required'
                              : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.md),
                    InkWell(
                      borderRadius: BorderRadius.circular(Radii.sm),
                      onTap: () async {
                        final d = await pickDay(
                          context,
                          _birth ?? DateTime(DateTime.now().year - 12),
                        );
                        if (d != null) setState(() => _birth = d);
                      },
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Birth date',
                          suffixIcon: const Icon(Icons.calendar_today_outlined),
                          helperText: age == null
                              ? 'Used for age and age group'
                              : 'Age $age · ${ageGroupFor(age)}',
                        ),
                        child: Text(
                          _birth == null ? 'Not set' : formatDate(_birth!),
                        ),
                      ),
                    ),
                  ],
                ),
                _Group(
                  title: 'Player info',
                  children: [
                    if (_enabledSports.length > 1) ...[
                      SegmentedButton<String>(
                        segments: [
                          for (final id in _enabledSports)
                            ButtonSegment(
                              value: id,
                              label: Text(sportById(id)?.name ?? id),
                            ),
                        ],
                        selected: {_sportId},
                        onSelectionChanged: (s) => setState(() {
                          _sportId = s.first;
                        }),
                      ),
                      const SizedBox(height: Space.md),
                    ],
                    const _Label('Positions'),
                    Wrap(
                      spacing: Space.sm,
                      runSpacing: Space.sm,
                      children: [
                        for (final p in sport?.positions ?? const <String>[])
                          FilterChip(
                            label: Text(p),
                            selected: _positions.contains(p),
                            onSelected: (on) => setState(() {
                              on ? _positions.add(p) : _positions.remove(p);
                            }),
                          ),
                      ],
                    ),
                    const SizedBox(height: Space.md),
                    _Row(
                      children: [
                        _Choice(
                          label: 'Bats',
                          value: _bats,
                          options: const {
                            'R': 'Right',
                            'L': 'Left',
                            'S': 'Switch',
                          },
                          onChanged: (v) => setState(() => _bats = v),
                        ),
                        _Choice(
                          label: 'Throws',
                          value: _throws,
                          options: const {'R': 'Right', 'L': 'Left'},
                          onChanged: (v) => setState(() => _throws = v),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.md),
                    _Row(
                      children: [
                        _Choice(
                          label: 'Sex (for the FMS sheet)',
                          value: _sex,
                          options: const {'F': 'Female', 'M': 'Male'},
                          onChanged: (v) => setState(() => _sex = v),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.md),
                    _Row(
                      children: [
                        TextFormField(
                          controller: _team,
                          decoration: const InputDecoration(
                            labelText: 'Team or group',
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                        TextFormField(
                          controller: _school,
                          decoration: const InputDecoration(
                            labelText: 'School',
                          ),
                          textCapitalization: TextCapitalization.words,
                        ),
                      ],
                    ),
                  ],
                ),
                _Group(
                  title: 'Contact',
                  children: [
                    _Row(
                      children: [
                        TextFormField(
                          controller: _phone,
                          decoration: const InputDecoration(
                            labelText: 'Athlete phone',
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                        TextFormField(
                          controller: _email,
                          decoration: const InputDecoration(
                            labelText: 'Athlete email',
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ],
                    ),
                  ],
                ),
                _Group(
                  title: 'Parent / guardian',
                  subtitle: isMinor
                      ? 'Recommended: this athlete is under 18.'
                      : null,
                  children: [
                    TextFormField(
                      controller: _gName,
                      decoration: const InputDecoration(labelText: 'Name'),
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: Space.md),
                    _Row(
                      children: [
                        TextFormField(
                          controller: _gPhone,
                          decoration: const InputDecoration(labelText: 'Phone'),
                          keyboardType: TextInputType.phone,
                        ),
                        TextFormField(
                          controller: _gEmail,
                          decoration: const InputDecoration(labelText: 'Email'),
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ],
                    ),
                  ],
                ),
                _Group(
                  title: 'Notes',
                  children: [
                    TextFormField(
                      controller: _notes,
                      decoration: const InputDecoration(
                        hintText: 'Goals, injuries, anything to remember',
                      ),
                      minLines: 3,
                      maxLines: 8,
                    ),
                  ],
                ),
                const SizedBox(height: Space.md),
                FilledButton(
                  onPressed: _saving ? null : _save,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  child: Text(_isEdit ? 'Save changes' : 'Add athlete'),
                ),
                const SizedBox(height: Space.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title, required this.children, this.subtitle});

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(Space.md + 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              if (subtitle != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    subtitle!,
                    style: TextStyle(color: AppColors.accentAlt),
                  ),
                ),
              const SizedBox(height: Space.md),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

/// Two fields side by side on wide screens, stacked on phones.
class _Row extends StatelessWidget {
  const _Row({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 520) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) const SizedBox(height: Space.md),
                children[i],
              ],
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) const SizedBox(width: Space.md),
              Expanded(child: children[i]),
            ],
          ],
        );
      },
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Space.sm),
    child: Text(text, style: TextStyle(color: AppColors.textSecondary)),
  );
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final Map<String, String> options;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(label),
        Wrap(
          spacing: Space.sm,
          children: [
            for (final e in options.entries)
              ChoiceChip(
                label: Text(e.value),
                selected: value == e.key,
                onSelected: (on) => onChanged(on ? e.key : null),
              ),
          ],
        ),
      ],
    );
  }
}
