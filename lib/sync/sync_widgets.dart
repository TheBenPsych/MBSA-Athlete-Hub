import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'google_auth.dart';
import 'sync_crypto.dart';
import 'sync_service.dart';

/// Settings › "Sync between devices" card.
class SyncCard extends StatelessWidget {
  const SyncCard({super.key, required this.sync});

  final SyncService sync;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: sync,
      builder: (context, _) {
        final text = Theme.of(context).textTheme;
        final muted = text.bodySmall?.copyWith(color: AppColors.textSecondary);
        if (!sync.configured) {
          return const SectionCard(
            icon: Icons.sync,
            title: 'Sync between devices',
            subtitle:
                'Keep the same athletes and results on your computer and '
                'phone. Sync is not switched on in this build yet: the Google '
                'setup steps in docs/google-sync-setup.md come first.',
          );
        }
        if (!sync.isOn) {
          return SectionCard(
            icon: Icons.sync,
            title: 'Sync between devices',
            subtitle:
                'Keep the same athletes and results on your computer and '
                'phone. Data is locked with a passphrase only you know and '
                'kept in a hidden folder of your own Google Drive.',
            child: FilledButton.icon(
              key: const ValueKey('sync-setup'),
              onPressed: () => runSyncSetup(context, sync),
              icon: const Icon(Icons.cloud_sync_outlined),
              label: const Text('Set up sync'),
            ),
          );
        }
        final busy = sync.state == SyncState.syncing;
        final problem = switch (sync.state) {
          SyncState.error ||
          SyncState.needsSignIn ||
          SyncState.needsPassphrase => true,
          _ => false,
        };
        return SectionCard(
          icon: Icons.sync,
          title: 'Sync between devices',
          subtitle:
              'On, with ${sync.email?.isNotEmpty == true ? sync.email : 'your Google account'}. '
              'Syncs when the app opens and shortly after each change.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _lastText(sync),
                key: const ValueKey('sync-last'),
                style: muted,
              ),
              if (sync.message != null) ...[
                const SizedBox(height: Space.sm),
                Text(
                  sync.message!,
                  key: const ValueKey('sync-message'),
                  style: TextStyle(
                    color: problem ? AppColors.warning : AppColors.textPrimary,
                  ),
                ),
              ],
              const SizedBox(height: Space.sm),
              Wrap(
                spacing: Space.md,
                runSpacing: Space.sm,
                children: [
                  if (sync.state == SyncState.needsSignIn)
                    FilledButton.icon(
                      onPressed: () => _guard(context, sync.signInAgain),
                      icon: const Icon(Icons.login),
                      label: const Text('Sign in again'),
                    )
                  else if (sync.state == SyncState.needsPassphrase)
                    FilledButton.icon(
                      onPressed: () => _askNewPassphrase(context, sync),
                      icon: const Icon(Icons.key),
                      label: const Text('Enter passphrase'),
                    )
                  else
                    OutlinedButton.icon(
                      key: const ValueKey('sync-now'),
                      onPressed: busy ? null : () => sync.syncNow(),
                      icon: busy
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.sync),
                      label: Text(busy ? 'Syncing…' : 'Sync now'),
                    ),
                  TextButton(
                    key: const ValueKey('sync-off'),
                    onPressed: busy
                        ? null
                        : () => _confirmTurnOff(context, sync),
                    child: const Text('Turn off sync'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  static String _lastText(SyncService sync) {
    final last = sync.lastSync;
    if (last == null) return 'Not synced yet';
    final l = last.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    final when =
        '${l.year}-${two(l.month)}-${two(l.day)} ${two(l.hour)}:${two(l.minute)}';
    final changed = sync.lastResult?.changed;
    if (changed == null) return 'Last synced $when';
    return 'Last synced $when · $changed '
        '${changed == 1 ? 'change' : 'changes'} from your other device';
  }
}

Future<void> _guard(
  BuildContext context,
  Future<void> Function() action,
) async {
  try {
    await action();
  } catch (e) {
    if (e is SignInCancelled) return;
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Sign-in did not finish: $e')));
    }
  }
}

/// The whole first-time setup: explain, sign in, choose or enter passphrase.
Future<void> runSyncSetup(BuildContext context, SyncService sync) async {
  final go = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.cloud_sync_outlined, color: AppColors.accentAlt),
      title: const Text('Sync with your Google Drive'),
      content: const SingleChildScrollView(
        child: Text(
          'Your athletes and results will be copied to a hidden folder in '
          'your own Google Drive, so your computer and phone can share them.\n\n'
          '• Everything is locked with a sync passphrase you choose. Google '
          'cannot read it, and neither can anyone else.\n'
          '• The app can only see its own hidden folder, not your other files.\n'
          '• Your data also stays on each device, so the app still works '
          'without internet.\n\n'
          'Write the passphrase down somewhere safe. If it is lost, the copy in '
          'Drive cannot be opened (the data on your devices is kept).',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('sync-signin'),
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Sign in with Google'),
        ),
      ],
    ),
  );
  if (go != true || !context.mounted) return;

  final found = await showDialog<SetupFound?>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _SigningInDialog(sync: sync),
  );
  if (found == null || !context.mounted) return;

  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _PassphraseDialog(
      sync: sync,
      mode: found == SetupFound.existingData
          ? _PassMode.existing
          : _PassMode.create,
    ),
  );
}

Future<void> _askNewPassphrase(BuildContext context, SyncService sync) =>
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _PassphraseDialog(sync: sync, mode: _PassMode.unlock),
    );

Future<void> _confirmTurnOff(BuildContext context, SyncService sync) async {
  final answer = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Turn off sync on this device?'),
      content: const Text(
        'Everything on this device is kept. It just stops sharing changes '
        'with your other device.\n\nYou can also delete the locked copy in '
        'Google Drive. Your other device keeps its own data either way.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, 'delete'),
          child: const Text('Turn off and delete Drive copy'),
        ),
        FilledButton(
          key: const ValueKey('sync-off-confirm'),
          onPressed: () => Navigator.pop(context, 'off'),
          child: const Text('Turn off'),
        ),
      ],
    ),
  );
  if (answer == null) return;
  try {
    await sync.turnOff(deleteCloudCopy: answer == 'delete');
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not reach Google Drive: $e')),
      );
    }
  }
}

class _SigningInDialog extends StatefulWidget {
  const _SigningInDialog({required this.sync});
  final SyncService sync;

  @override
  State<_SigningInDialog> createState() => _SigningInDialogState();
}

class _SigningInDialogState extends State<_SigningInDialog> {
  String? _error;

  @override
  void initState() {
    super.initState();
    _run();
  }

  Future<void> _run() async {
    setState(() => _error = null);
    try {
      final found = await widget.sync.beginSetup();
      if (mounted) Navigator.pop(context, found);
    } catch (e) {
      if (!mounted) return;
      if (e is SignInCancelled) {
        Navigator.pop(context);
        return;
      }
      setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Signing in to Google'),
      content: _error == null
          ? const Row(
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 3),
                ),
                SizedBox(width: Space.md),
                Expanded(
                  child: Text(
                    'Finish signing in on the Google page, then come back '
                    'here.',
                  ),
                ),
              ],
            )
          : Text(
              'Sign-in did not work: $_error',
              style: const TextStyle(color: AppColors.danger),
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        if (_error != null)
          FilledButton(onPressed: _run, child: const Text('Try again')),
      ],
    );
  }
}

enum _PassMode { create, existing, unlock }

class _PassphraseDialog extends StatefulWidget {
  const _PassphraseDialog({required this.sync, required this.mode});
  final SyncService sync;
  final _PassMode mode;

  @override
  State<_PassphraseDialog> createState() => _PassphraseDialogState();
}

class _PassphraseDialogState extends State<_PassphraseDialog> {
  final _pass = TextEditingController();
  final _again = TextEditingController();
  late _PassMode _mode = widget.mode;
  bool _busy = false;
  bool _show = false;
  String? _error;

  @override
  void dispose() {
    _pass.dispose();
    _again.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final pass = _pass.text;
    if (_mode == _PassMode.create) {
      if (pass.length < 8) {
        setState(() => _error = 'Use at least 8 characters.');
        return;
      }
      if (pass != _again.text) {
        setState(() => _error = 'The two passphrases are different.');
        return;
      }
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      switch (_mode) {
        case _PassMode.create:
          await widget.sync.finishSetup(
            pass,
            startFresh: widget.mode == _PassMode.existing,
          );
        case _PassMode.existing:
          await widget.sync.finishSetup(pass);
        case _PassMode.unlock:
          await widget.sync.unlock(pass);
      }
      if (mounted) Navigator.pop(context);
    } on WrongPassphraseException {
      setState(() {
        _busy = false;
        _error =
            'That passphrase does not match the one used on your other '
            'device.';
      });
    } catch (e) {
      setState(() {
        _busy = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final create = _mode == _PassMode.create;
    final startingFresh = create && widget.mode == _PassMode.existing;
    return AlertDialog(
      icon: const Icon(Icons.key, color: AppColors.accent),
      title: Text(
        create ? 'Choose a sync passphrase' : 'Enter your sync passphrase',
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                startingFresh
                    ? 'This replaces the locked copy in Google Drive with the '
                          'data on this device. Your other device keeps its '
                          'data and will ask for the new passphrase, then '
                          'merge everything back together.'
                    : create
                    ? 'You will type this once on each device. Write it down '
                          'somewhere safe: nobody, including us, can recover it.'
                    : 'Type the passphrase you chose on your other device.',
              ),
              const SizedBox(height: Space.md),
              TextField(
                key: const ValueKey('sync-pass'),
                controller: _pass,
                obscureText: !_show,
                enabled: !_busy,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: 'Passphrase',
                  suffixIcon: IconButton(
                    tooltip: _show ? 'Hide' : 'Show',
                    icon: Icon(_show ? Icons.visibility_off : Icons.visibility),
                    onPressed: () => setState(() => _show = !_show),
                  ),
                ),
                onSubmitted: create ? null : (_) => _submit(),
              ),
              if (create) ...[
                const SizedBox(height: Space.sm),
                TextField(
                  key: const ValueKey('sync-pass-again'),
                  controller: _again,
                  obscureText: !_show,
                  enabled: !_busy,
                  decoration: const InputDecoration(labelText: 'Type it again'),
                  onSubmitted: (_) => _submit(),
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: Space.sm),
                Text(_error!, style: const TextStyle(color: AppColors.danger)),
              ],
              if (_busy) ...[
                const SizedBox(height: Space.md),
                const LinearProgressIndicator(),
                const SizedBox(height: Space.xs),
                const Text('Locking and syncing your data…'),
              ],
              if (_mode == _PassMode.existing && !_busy) ...[
                const SizedBox(height: Space.sm),
                TextButton(
                  onPressed: () => setState(() {
                    _mode = _PassMode.create;
                    _error = null;
                  }),
                  child: const Text('Forgot it? Start fresh from this device'),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('sync-pass-ok'),
          onPressed: _busy ? null : _submit,
          child: Text(create ? 'Save and sync' : 'Unlock and sync'),
        ),
      ],
    );
  }
}
