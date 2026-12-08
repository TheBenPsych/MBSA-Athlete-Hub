import 'package:material_ui/material_ui.dart';

import 'data/app_scope.dart';
import 'data/database.dart';
import 'shell/app_shell.dart';
import 'theme/app_theme.dart';

class MbsaAthleteHubApp extends StatelessWidget {
  const MbsaAthleteHubApp({super.key, required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      db: db,
      child: MaterialApp(
        title: 'MBSA Athlete Hub',
        debugShowCheckedModeBanner: false,
        theme: buildDugoutDarkTheme(),
        themeMode: ThemeMode.dark,
        home: AppShell(db: db),
      ),
    );
  }
}
