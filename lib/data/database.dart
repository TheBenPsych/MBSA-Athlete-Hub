import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../config/sports.dart';

part 'database.g.dart';

/// Simple key/value settings saved on this device.
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// The app's local SQLite database. All data stays on this device.
///
/// IMPORTANT: when tables change, bump [schemaVersion] and add a step in
/// [migration] so existing data is kept. Never delete user data in a migration.
@DriftDatabase(tables: [AppSettings])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await setEnabledSportIds(kDefaultEnabledSportIds);
    },
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'mbsa_athlete_hub');
  }

  static const _enabledSportsKey = 'enabled_sports';

  Future<String?> getSetting(String key) async {
    final row = await (select(
      appSettings,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> setSetting(String key, String value) {
    return into(appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(key: key, value: value),
    );
  }

  /// Which sports are turned on (for example baseball, softball).
  Future<List<String>> getEnabledSportIds() async {
    final raw = await getSetting(_enabledSportsKey);
    if (raw == null || raw.isEmpty) return kDefaultEnabledSportIds;
    return raw.split(',');
  }

  Future<void> setEnabledSportIds(List<String> ids) {
    return setSetting(_enabledSportsKey, ids.join(','));
  }
}
