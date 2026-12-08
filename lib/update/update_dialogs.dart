import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'update_info.dart';
import 'updater.dart';

/// One-time question: may the app check for updates when it starts?
/// Returns true (yes), false (no) or null (closed without answering).
Future<bool?> showAutoCheckQuestion(BuildContext context) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.system_update_alt, color: AppColors.accentAlt),
      title: const Text('Check for updates automatically?'),
      content: const Text(
        'When the app opens, it can ask GitHub (where MBSA Athlete Hub is '
        'published) if a newer version is out.\n\n'
        'Only the request for the latest version is sent. No athlete data, '
        'names or account details ever leave this device.\n\n'
        'You can change this any time in Settings, and you can always check '
        'by hand with "Check for updates now".',
      ),
      actions: [
        TextButton(
          key: const ValueKey('auto-update-no'),
          onPressed: () => Navigator.pop(context, false),
          child: const Text('No thanks'),
        ),
        FilledButton(
          key: const ValueKey('auto-update-yes'),
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Yes, check'),
        ),
      ],
    ),
  );
}

/// Shows "What's new" for [check] and lets the coach download and install.
Future<void> showUpdateDialog(
  BuildContext context,
  Updater updater,
  UpdateCheck check,
) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _UpdateDialog(updater: updater, check: check),
  );
}

class _UpdateDialog extends StatefulWidget {
  const _UpdateDialog({required this.updater, required this.check});

  final Updater updater;
  final UpdateCheck check;

  @override
  State<_UpdateDialog> createState() => _UpdateDialogState();
}

class _UpdateDialogState extends State<_UpdateDialog> {
  double? _progress;
  bool _busy = false;
  bool _cancelled = false;
  String? _error;
  String? _status;

  ReleaseInfo get _release => widget.check.release!;

  Future<void> _go() async {
    final mode = Updater.installMode;
    final target = Updater.target;
    final asset = target == null ? null : _release.assetFor(target);
    if (mode == InstallMode.browser || asset == null) {
      await Updater.openInBrowser(_release.pageUrl);
      if (mounted) Navigator.pop(context);
      return;
    }
    setState(() {
      _busy = true;
      _cancelled = false;
      _error = null;
      _progress = 0;
      _status = 'Downloading…';
    });
    try {
      final file = await widget.updater.download(
        asset,
        onProgress: (p) {
          if (mounted) setState(() => _progress = p);
        },
        isCancelled: () => _cancelled,
      );
      if (!mounted) return;
      setState(() => _status = 'Starting the installer…');
      await widget.updater.install(file);
      if (mounted) Navigator.pop(context);
    } on UpdateException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Something went wrong. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _progress = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final inApp = Updater.installMode == InstallMode.inApp;
    final pct = _progress == null ? null : (_progress! * 100).round();
    return AlertDialog(
      icon: const Icon(Icons.system_update_alt, color: AppColors.accent),
      title: Text('Version ${_release.version} is ready'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 420),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'You have ${widget.check.currentVersion}. '
                'Your athletes and results are kept when you update.',
                style: text.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: Space.md),
              Text("What's new", style: text.titleMedium),
              const SizedBox(height: Space.sm),
              _Notes(_release.notes),
              if (_busy) ...[
                const SizedBox(height: Space.md),
                LinearProgressIndicator(value: _progress),
                const SizedBox(height: Space.xs),
                Text(
                  pct == null ? (_status ?? '') : '${_status ?? ''} $pct%',
                  style: text.bodySmall,
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: Space.md),
                Text(
                  _error!,
                  key: const ValueKey('update-error'),
                  style: text.bodyMedium?.copyWith(color: AppColors.danger),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy
              ? () => setState(() => _cancelled = true)
              : () => Navigator.pop(context),
          child: Text(_busy ? 'Cancel' : 'Later'),
        ),
        FilledButton.icon(
          key: const ValueKey('update-install'),
          onPressed: _busy ? null : _go,
          icon: Icon(inApp ? Icons.download : Icons.open_in_new),
          label: Text(inApp ? 'Download and install' : 'Open download page'),
        ),
      ],
    );
  }
}

/// Very small Markdown display: headings, bullets and **bold** markers removed.
class _Notes extends StatelessWidget {
  const _Notes(this.notes);

  final String notes;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    if (notes.trim().isEmpty) {
      return Text('Bug fixes and improvements.', style: text.bodyMedium);
    }
    final widgets = <Widget>[];
    for (final raw in notes.split('\n')) {
      final line = raw.trim().replaceAll('**', '').replaceAll('`', '');
      if (line.isEmpty) continue;
      if (line.startsWith('#')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: Space.sm, bottom: Space.xs),
            child: Text(
              line.replaceFirst(RegExp(r'^#+\s*'), ''),
              style: text.labelLarge?.copyWith(color: AppColors.accentAlt),
            ),
          ),
        );
      } else if (line.startsWith('- ') || line.startsWith('* ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: Space.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('•  '),
                Expanded(child: Text(line.substring(2))),
              ],
            ),
          ),
        );
      } else {
        widgets.add(Text(line));
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }
}
