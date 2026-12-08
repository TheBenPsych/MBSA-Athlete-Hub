import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/database.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  runApp(MbsaAthleteHubApp(db: db));
}
