import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';

import '../../care/care.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';

/// A row of big choice chips for picking one [CareOption].
class CareChoice extends StatelessWidget {
  const CareChoice({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.keyPrefix = 'choice',
  });

  final List<CareOption> options;
  final String value;
  final ValueChanged<String> onChanged;
  final String keyPrefix;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: Space.sm,
      runSpacing: Space.sm,
      children: [
        for (final o in options)
          ChoiceChip(
            key: Key('$keyPrefix-${o.code}'),
            avatar: Icon(
              o.icon,
              size: 18,
              color: value == o.code ? o.color : AppColors.textSecondary,
            ),
            label: Text(o.label),
            selected: value == o.code,
            selectedColor: o.color.withValues(alpha: 0.2),
            side: BorderSide(
              color: value == o.code ? o.color : AppColors.border,
            ),
            showCheckmark: false,
            materialTapTargetSize: MaterialTapTargetSize.padded,
            onSelected: (_) => onChanged(o.code),
          ),
      ],
    );
  }
}

class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.optional = false,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final bool optional;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: optional && value != null
            ? IconButton(
                tooltip: 'Clear',
                icon: const Icon(Icons.close),
                onPressed: () => onChanged(null),
              )
            : null,
      ),
      child: InkWell(
        onTap: () async {
          final d = await pickDay(context, value ?? DateTime.now());
          if (d != null) onChanged(dateOnly(d));
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Text(value == null ? 'Not set' : formatDate(value!)),
        ),
      ),
    );
  }
}

/// Add or edit an injury. Returns true if something was saved or deleted.
Future<bool> showInjuryForm(
  BuildContext context,
  AppDatabase db, {
  required int athleteId,
  Injury? injury,
}) async {
  final saved = await showDialog<bool>(
    context: context,
    builder: (_) => _InjuryDialog(db: db, athleteId: athleteId, injury: injury),
  );
  return saved ?? false;
}

class _InjuryDialog extends StatefulWidget {
  const _InjuryDialog({required this.db, required this.athleteId, this.injury});

  final AppDatabase db;
  final int athleteId;
  final Injury? injury;

  @override
  State<_InjuryDialog> createState() => _InjuryDialogState();
}

class _InjuryDialogState extends State<_InjuryDialog> {
  late final _bodyPart = TextEditingController(text: widget.injury?.bodyPart);
  late final _description = TextEditingController(
    text: widget.injury?.description,
  );
  late final _restrictions = TextEditingController(
    text: widget.injury?.restrictions,
  );
  late String _status = widget.injury?.status ?? 'limited';
  late DateTime _startedOn =
      widget.injury?.startedOn ?? dateOnly(DateTime.now());
  late DateTime? _expectedReturn = widget.injury?.expectedReturn;
  String? _error;

  @override
  void dispose() {
    _bodyPart.dispose();
    _description.dispose();
    _restrictions.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final part = _bodyPart.text.trim();
    if (part.isEmpty) {
      setState(() => _error = 'Say where it hurts, for example "Right elbow".');
      return;
    }
    final old = widget.injury;
    final clearedOn = _status == 'cleared'
        ? (old?.clearedOn ?? dateOnly(DateTime.now()))
        : null;
    final row = InjuriesCompanion(
      athleteId: Value(widget.athleteId),
      startedOn: Value(_startedOn),
      bodyPart: Value(part),
      description: Value(_description.text.trim()),
      status: Value(_status),
      restrictions: Value(_restrictions.text.trim()),
      expectedReturn: Value(_expectedReturn),
      clearedOn: Value(clearedOn),
    );
    if (old == null) {
      await widget.db.addInjury(row);
    } else {
      await widget.db.updateInjury(old.id, row);
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Delete this injury?'),
        content: const Text(
          'Use this only for a mistake. To show it has healed, '
          'set it to Cleared instead so the history is kept.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Keep'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await widget.db.deleteInjury(widget.injury!.id);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.injury == null ? 'Log injury' : 'Edit injury'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                key: const Key('injury-body-part'),
                controller: _bodyPart,
                autofocus: widget.injury == null,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: 'Where',
                  hintText: 'For example: Right elbow',
                  errorText: _error,
                ),
              ),
              const SizedBox(height: Space.md),
              const Text(
                'Can they train?',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: Space.xs),
              CareChoice(
                keyPrefix: 'injury-status',
                options: kInjuryStatuses,
                value: _status,
                onChanged: (v) => setState(() => _status = v),
              ),
              const SizedBox(height: Space.md),
              TextField(
                controller: _restrictions,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Restrictions (optional)',
                  hintText: 'For example: No throwing, hitting OK',
                ),
              ),
              const SizedBox(height: Space.md),
              TextField(
                controller: _description,
                maxLines: 3,
                minLines: 1,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'What happened (optional)',
                ),
              ),
              const SizedBox(height: Space.md),
              DateField(
                label: 'Started',
                value: _startedOn,
                onChanged: (d) => setState(() => _startedOn = d ?? _startedOn),
              ),
              const SizedBox(height: Space.md),
              DateField(
                label: 'Expected back (optional)',
                value: _expectedReturn,
                optional: true,
                onChanged: (d) => setState(() => _expectedReturn = d),
              ),
              const SizedBox(height: Space.sm),
              const Text(
                'This is a coaching note, not medical advice. Follow the '
                "athlete's doctor or trainer.",
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
      actions: [
        if (widget.injury != null)
          TextButton(
            onPressed: _delete,
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.danger),
            ),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('injury-save'),
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}

/// Add or edit a coach note. Returns true if something was saved or deleted.
Future<bool> showNoteForm(
  BuildContext context,
  AppDatabase db, {
  required int athleteId,
  CoachNote? note,
}) async {
  final saved = await showDialog<bool>(
    context: context,
    builder: (_) => _NoteDialog(db: db, athleteId: athleteId, note: note),
  );
  return saved ?? false;
}

class _NoteDialog extends StatefulWidget {
  const _NoteDialog({required this.db, required this.athleteId, this.note});

  final AppDatabase db;
  final int athleteId;
  final CoachNote? note;

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  late final _body = TextEditingController(text: widget.note?.body);
  late String _category = widget.note?.category ?? 'general';
  late DateTime _notedOn = widget.note?.notedOn ?? dateOnly(DateTime.now());
  String? _error;

  @override
  void dispose() {
    _body.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final body = _body.text.trim();
    if (body.isEmpty) {
      setState(() => _error = 'Write the note first.');
      return;
    }
    final row = CoachNotesCompanion(
      athleteId: Value(widget.athleteId),
      notedOn: Value(_notedOn),
      category: Value(_category),
      body: Value(body),
    );
    final old = widget.note;
    if (old == null) {
      await widget.db.addCoachNote(row);
    } else {
      await widget.db.updateCoachNote(old.id, row);
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.note == null ? 'Add note' : 'Edit note'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CareChoice(
                keyPrefix: 'note-category',
                options: kNoteCategories,
                value: _category,
                onChanged: (v) => setState(() => _category = v),
              ),
              const SizedBox(height: Space.md),
              TextField(
                key: const Key('note-body'),
                controller: _body,
                autofocus: widget.note == null,
                minLines: 3,
                maxLines: 8,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: 'Note',
                  hintText:
                      'For example: Front side flying open. Work on '
                      'staying closed with the separation drill.',
                  errorText: _error,
                ),
              ),
              const SizedBox(height: Space.md),
              DateField(
                label: 'Date',
                value: _notedOn,
                onChanged: (d) => setState(() => _notedOn = d ?? _notedOn),
              ),
            ],
          ),
        ),
      ),
      actions: [
        if (widget.note != null)
          TextButton(
            onPressed: () async {
              await widget.db.deleteCoachNote(widget.note!.id);
              if (context.mounted) Navigator.of(context).pop(true);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.danger),
            ),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('note-save'),
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
