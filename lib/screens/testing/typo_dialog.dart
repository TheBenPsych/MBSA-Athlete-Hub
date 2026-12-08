import 'package:material_ui/material_ui.dart';

import '../../theme/app_theme.dart';

/// Lists results that look like typos. Returns true when the coach says
/// they are right and wants to save anyway.
Future<bool> confirmTypoWarnings(
  BuildContext context,
  List<String> warnings,
) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(
        warnings.length == 1
            ? 'Check this result'
            : 'Check these ${warnings.length} results',
      ),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final w in warnings)
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.sm),
                  child: Text('• $w'),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: const Text('Go back and fix'),
        ),
        FilledButton(
          key: const Key('save-anyway'),
          onPressed: () => Navigator.pop(c, true),
          child: const Text('They are right, save'),
        ),
      ],
    ),
  );
  return ok == true;
}
