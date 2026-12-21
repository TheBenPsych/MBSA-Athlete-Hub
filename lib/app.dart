import 'package:material_ui/material_ui.dart';

import 'data/app_scope.dart';
import 'data/database.dart';
import 'security/lock_gate.dart';
import 'shell/app_shell.dart';
import 'theme/app_look.dart';
import 'theme/app_theme.dart';

class MbsaAthleteHubApp extends StatelessWidget {
  const MbsaAthleteHubApp({super.key, required this.db, this.checkForUpdates});

  final AppDatabase db;

  /// Null = decide by platform (on for Windows and Android).
  final bool? checkForUpdates;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      db: db,
      child: ValueListenableBuilder(
        valueListenable: AppLook.current,
        builder: (context, palette, _) => LockGate(
          db: db,
          child: MaterialApp(
            title: 'MBSA Athlete Hub',
            debugShowCheckedModeBanner: false,
            theme: buildAppTheme(),
            themeMode: palette.isDark ? ThemeMode.dark : ThemeMode.light,
            home: AppShell(db: db, checkForUpdates: checkForUpdates),
          ),
        ),
      ),
    );
  }
}
