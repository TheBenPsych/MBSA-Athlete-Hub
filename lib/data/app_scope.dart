import 'package:material_ui/material_ui.dart';

import 'database.dart';

/// Makes the database available to every screen.
class AppScope extends InheritedWidget {
  const AppScope({super.key, required this.db, required super.child});

  final AppDatabase db;

  static AppDatabase of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope missing above this widget');
    return scope!.db;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) => db != oldWidget.db;
}
