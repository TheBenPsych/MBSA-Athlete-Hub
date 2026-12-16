import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/database.dart';
import 'theme/app_look.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  // Open in the look picked in Settings (dark unless changed).
  try {
    await AppLook.load(db);
  } catch (_) {
    // The database opens again in the app, which shows any problem there.
  }
  runApp(MbsaAthleteHubApp(db: db));
}
