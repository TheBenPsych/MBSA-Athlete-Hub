import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import 'update_dialogs.dart';
import 'updater.dart';

/// The built-in updater works on Windows and Android.
final bool kUpdatesSupported = Platform.isWindows || Platform.isAndroid;

/// Runs when the app opens: asks once whether to check for updates, then
/// (only if the coach said yes) quietly checks and offers any new version.
Future<void> runStartupUpdateCheck(BuildContext context, AppDatabase db) async {
  final updater = Updater(db);
  var auto = await updater.autoCheckSetting();
  if (auto == null) {
    if (!context.mounted) return;
    final answer = await showAutoCheckQuestion(context);
    if (answer == null) return;
    await updater.setAutoCheck(answer);
    auto = answer;
  }
  if (!auto) return;
  final check = await updater.check();
  // Quiet at start-up: errors (like no internet) are not shown.
  if (!check.hasUpdate || !context.mounted) return;
  await showUpdateDialog(context, updater, check);
}
