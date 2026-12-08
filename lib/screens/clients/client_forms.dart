import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';

import '../../clients/clients.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../care/care_forms.dart';

Widget _deleteButton(BuildContext context, Future<void> Function() delete) =>
    TextButton(
      onPressed: () async {
        await delete();
        if (context.mounted) Navigator.of(context).pop(true);
      },
      child: const Text('Delete', style: TextStyle(color: AppColors.danger)),
    );

// ---------------- Contact ----------------

/// Add or edit a contact person. Returns true if something changed.
Future<bool> showContactForm(
  BuildContext context,
  AppDatabase db, {
  required int athleteId,
  ClientContact? contact,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (_) =>
          _ContactDialog(db: db, athleteId: athleteId, contact: contact),
    ) ??
    false;

class _ContactDialog extends StatefulWidget {
  const _ContactDialog({
    required this.db,
    required this.athleteId,
    this.contact,
  });

  final AppDatabase db;
  final int athleteId;
  final ClientContact? contact;

  @override
  State<_ContactDialog> createState() => _ContactDialogState();
}

class _ContactDialogState extends State<_ContactDialog> {
  late final _name = TextEditingController(text: widget.contact?.name);
  late final _phone = TextEditingController(text: widget.contact?.phone);
  late final _email = TextEditingController(text: widget.contact?.email);
  late final _notes = TextEditingController(text: widget.contact?.notes);
  late String _relation = widget.contact?.relation ?? 'parent';
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'Type a name.');
      return;
    }
    final row = ClientContactsCompanion(
      athleteId: Value(widget.athleteId),
      name: Value(name),
      relation: Value(_relation),
      phone: Value(_phone.text.trim()),
      email: Value(_email.text.trim()),
      notes: Value(_notes.text.trim()),
    );
    final old = widget.contact;
    if (old == null) {
      await widget.db.addContact(row);
    } else {
      await widget.db.updateContact(old.id, row);
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.contact == null ? 'Add contact' : 'Edit contact'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CareChoice(
                keyPrefix: 'contact-relation',
                options: kContactRelations,
                value: _relation,
                onChanged: (v) => setState(() => _relation = v),
              ),
              const SizedBox(height: Space.md),
              TextField(
                key: const Key('contact-name'),
                controller: _name,
                autofocus: widget.contact == null,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: 'Name *',
                  errorText: _error,
                ),
              ),
              const SizedBox(height: Space.sm),
              TextField(
                key: const Key('contact-phone'),
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone'),
              ),
              const SizedBox(height: Space.sm),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: Space.sm),
              TextField(
                controller: _notes,
                maxLines: 3,
                minLines: 1,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  hintText: 'For example: best after 5 pm, prefers texts',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        if (widget.contact != null)
          _deleteButton(
            context,
            () => widget.db.deleteContact(widget.contact!.id),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('contact-save'),
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}

// ---------------- Follow-up ----------------

/// Add or edit a follow-up. Returns true if something changed.
Future<bool> showFollowUpForm(
  BuildContext context,
  AppDatabase db, {
  required int athleteId,
  FollowUp? followUp,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (_) =>
          _FollowUpDialog(db: db, athleteId: athleteId, followUp: followUp),
    ) ??
    false;

class _FollowUpDialog extends StatefulWidget {
  const _FollowUpDialog({
    required this.db,
    required this.athleteId,
    this.followUp,
  });

  final AppDatabase db;
  final int athleteId;
  final FollowUp? followUp;

  @override
  State<_FollowUpDialog> createState() => _FollowUpDialogState();
}

class _FollowUpDialogState extends State<_FollowUpDialog> {
  late final _reason = TextEditingController(text: widget.followUp?.reason);
  late DateTime _due =
      widget.followUp?.dueOn ??
      dateOnly(DateTime.now().add(const Duration(days: 7)));
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final reason = _reason.text.trim();
    if (reason.isEmpty) {
      setState(() => _error = 'Say what to follow up on.');
      return;
    }
    final row = FollowUpsCompanion(
      athleteId: Value(widget.athleteId),
      dueOn: Value(_due),
      reason: Value(reason),
    );
    final old = widget.followUp;
    if (old == null) {
      await widget.db.addFollowUp(row);
    } else {
      await widget.db.updateFollowUp(old.id, row);
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  void _quick(int days) =>
      setState(() => _due = dateOnly(DateTime.now().add(Duration(days: days))));

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.followUp == null ? 'Add follow-up' : 'Edit follow-up'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                key: const Key('follow-up-reason'),
                controller: _reason,
                autofocus: widget.followUp == null,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: 'What to do',
                  hintText: 'For example: Call about summer sessions',
                  errorText: _error,
                ),
              ),
              const SizedBox(height: Space.md),
              DateField(
                label: 'Due',
                value: _due,
                onChanged: (d) => setState(() => _due = d ?? _due),
              ),
              const SizedBox(height: Space.sm),
              Wrap(
                spacing: Space.sm,
                children: [
                  for (final (label, days) in const [
                    ('Tomorrow', 1),
                    ('1 week', 7),
                    ('2 weeks', 14),
                    ('1 month', 30),
                  ])
                    ActionChip(
                      label: Text(label),
                      onPressed: () => _quick(days),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        if (widget.followUp != null)
          _deleteButton(
            context,
            () => widget.db.deleteFollowUp(widget.followUp!.id),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('follow-up-save'),
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}

// ---------------- Contact log ----------------

/// Log a call, text, email or meeting. Returns true if something changed.
Future<bool> showContactLogForm(
  BuildContext context,
  AppDatabase db, {
  required int athleteId,
  ContactLog? log,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (_) => _LogDialog(db: db, athleteId: athleteId, log: log),
    ) ??
    false;

class _LogDialog extends StatefulWidget {
  const _LogDialog({required this.db, required this.athleteId, this.log});

  final AppDatabase db;
  final int athleteId;
  final ContactLog? log;

  @override
  State<_LogDialog> createState() => _LogDialogState();
}

class _LogDialogState extends State<_LogDialog> {
  late final _summary = TextEditingController(text: widget.log?.summary);
  late final _with = TextEditingController(text: widget.log?.withWhom);
  late String _method = widget.log?.method ?? 'call';
  late DateTime _on = widget.log?.loggedOn ?? dateOnly(DateTime.now());
  String? _error;

  @override
  void dispose() {
    _summary.dispose();
    _with.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final summary = _summary.text.trim();
    if (summary.isEmpty) {
      setState(() => _error = 'Write what was said.');
      return;
    }
    final row = ContactLogsCompanion(
      athleteId: Value(widget.athleteId),
      loggedOn: Value(_on),
      method: Value(_method),
      withWhom: Value(_with.text.trim()),
      summary: Value(summary),
    );
    final old = widget.log;
    if (old == null) {
      await widget.db.addContactLog(row);
    } else {
      await widget.db.updateContactLog(old.id, row);
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.log == null ? 'Log contact' : 'Edit contact log'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CareChoice(
                keyPrefix: 'log-method',
                options: kContactMethods,
                value: _method,
                onChanged: (v) => setState(() => _method = v),
              ),
              const SizedBox(height: Space.md),
              TextField(
                controller: _with,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'With',
                  hintText: 'For example: Mom',
                ),
              ),
              const SizedBox(height: Space.sm),
              TextField(
                key: const Key('log-summary'),
                controller: _summary,
                minLines: 2,
                maxLines: 6,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: 'What was said',
                  errorText: _error,
                ),
              ),
              const SizedBox(height: Space.md),
              DateField(
                label: 'Date',
                value: _on,
                onChanged: (d) => setState(() => _on = d ?? _on),
              ),
            ],
          ),
        ),
      ),
      actions: [
        if (widget.log != null)
          _deleteButton(
            context,
            () => widget.db.deleteContactLog(widget.log!.id),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('log-save'),
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
