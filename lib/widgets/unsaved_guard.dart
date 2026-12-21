import 'package:material_ui/material_ui.dart';

/// Asks before leaving a page with typed work that isn't saved yet.
///
/// Wrap the page's Scaffold. [isDirty] is read when the coach goes back.
/// Closing the page from code after saving is not stopped.
class UnsavedGuard extends StatelessWidget {
  const UnsavedGuard({super.key, required this.isDirty, required this.child});

  final bool Function() isDirty;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final nav = Navigator.of(context);
        if (isDirty() && !await _confirmLeave(context)) return;
        if (nav.mounted) nav.pop();
      },
      child: child,
    );
  }
}

Future<bool> _confirmLeave(BuildContext context) async {
  final leave = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Leave without saving?'),
      content: const Text('What you entered on this page will be lost.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(c).pop(true),
          child: const Text('Leave'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(c).pop(false),
          child: const Text('Keep editing'),
        ),
      ],
    ),
  );
  return leave ?? false;
}
