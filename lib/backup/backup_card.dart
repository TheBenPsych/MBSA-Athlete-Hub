import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import '../export/export_actions.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../util/format.dart';
import '../widgets/common.dart';
import 'backup.dart';

/// Settings card: make a locked backup file, or bring one back.
class BackupCard extends StatefulWidget {
  const BackupCard({super.key, required this.db});

  final AppDatabase db;

  @override
  State<BackupCard> createState() => _BackupCardState();
}

class _BackupCardState extends State<BackupCard> {
  DateTime? _last;
  bool _loaded = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final last = await lastBackup(widget.db);
    if (mounted) {
      setState(() {
        _last = last;
        _loaded = true;
      });
    }
  }

  Future<String?> _askPassword({required bool makeNew}) => showDialog<String>(
    context: context,
    builder: (_) => _PasswordDialog(makeNew: makeNew),
  );

  Future<void> _backup() async {
    final password = await _askPassword(makeNew: true);
    if (password == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final bytes = await buildBackup(widget.db, password);
      if (!mounted) return;
      await saveBytes(
        context,
        fileName: backupFileName(DateTime.now()),
        bytes: bytes,
        mimeType: 'application/octet-stream',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
      await _refresh();
    }
  }

  Future<void> _restore() async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Restore from a backup?'),
        content: const Text(
          'Everything in the backup is added to this device. Where both have '
          'the same record, the newer change is kept. Nothing on this device '
          'is deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Pick backup file'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(dialogTitle: 'Pick an MBSA backup');
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Could not open: $e')));
      return;
    }
    if (file == null || !mounted) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    final password = await _askPassword(makeNew: false);
    if (password == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final r = await restoreBackup(widget.db, bytes, password);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            r.changed == 0
                ? 'Restore done. This device already had everything.'
                : 'Restore done: ${r.added} added, ${r.updated} updated.',
          ),
        ),
      );
    } on WrongBackupPasswordException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
    } on NotABackupException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
    } on FormatException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final due = _loaded && backupReminderDue(_last, DateTime.now());
    return SectionCard(
      icon: Icons.save_outlined,
      title: 'Backup and restore',
      subtitle:
          'A password-locked file with everything in the app. Keep it on a '
          'USB stick or in a folder you trust.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _last == null
                ? 'No backup made on this device yet.'
                : 'Last backup: ${formatDate(_last!)}',
            key: const Key('last-backup'),
            style: TextStyle(
              color: due ? AppColors.warning : AppColors.textSecondary,
              fontWeight: due ? FontWeight.w600 : null,
            ),
          ),
          if (due)
            const Text(
              'Time for a backup. It takes a few seconds.',
              style: TextStyle(color: AppColors.warning),
            ),
          const SizedBox(height: Space.sm),
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              FilledButton.icon(
                key: const Key('make-backup'),
                onPressed: _busy ? null : _backup,
                icon: _busy
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_alt),
                label: const Text('Make a backup'),
              ),
              OutlinedButton.icon(
                key: const Key('restore-backup'),
                onPressed: _busy ? null : _restore,
                icon: const Icon(Icons.settings_backup_restore),
                label: const Text('Restore from a backup'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog({required this.makeNew});

  final bool makeNew;

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> {
  final _one = TextEditingController();
  final _two = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _one.dispose();
    _two.dispose();
    super.dispose();
  }

  void _ok() {
    final p = _one.text;
    if (widget.makeNew) {
      if (p.length < kMinBackupPassword) {
        setState(() => _error = 'Use at least $kMinBackupPassword characters.');
        return;
      }
      if (p != _two.text) {
        setState(() => _error = 'The two passwords are different.');
        return;
      }
    } else if (p.isEmpty) {
      setState(() => _error = 'Type the backup password.');
      return;
    }
    Navigator.of(context).pop(p);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.makeNew ? 'Lock the backup' : 'Backup password'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.makeNew)
              const Text(
                'Pick a password for this file. Write it down: without it '
                'nobody, including us, can open the backup.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            const SizedBox(height: Space.sm),
            TextField(
              key: const Key('backup-password'),
              controller: _one,
              obscureText: true,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Password',
                errorText: widget.makeNew ? null : _error,
              ),
              onSubmitted: (_) => widget.makeNew ? null : _ok(),
            ),
            if (widget.makeNew) ...[
              const SizedBox(height: Space.sm),
              TextField(
                key: const Key('backup-password-2'),
                controller: _two,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Same password again',
                  errorText: _error,
                ),
                onSubmitted: (_) => _ok(),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const Key('backup-password-ok'),
          onPressed: _ok,
          child: const Text('OK'),
        ),
      ],
    );
  }
}
