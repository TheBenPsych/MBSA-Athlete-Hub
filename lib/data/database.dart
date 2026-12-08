import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../config/sports.dart';
import '../fms/fms.dart';

part 'database.g.dart';

/// Simple key/value settings saved on this device.
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// A random id (32 hex characters) that is the same on every device, so sync
/// can match the same record on the computer and the phone.
String newSyncId() {
  final r = Random.secure();
  return List.generate(
    16,
    (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
}

/// Milliseconds since 1970 (UTC). Used for "last changed" times.
int nowMs() => DateTime.now().millisecondsSinceEpoch;

/// Columns every synced table has.
mixin SyncColumns on Table {
  /// Same id on every device. See [newSyncId].
  TextColumn get syncId => text().clientDefault(newSyncId)();

  /// When this record last changed, in milliseconds. The newest change wins.
  IntColumn get changedAt => integer().clientDefault(nowMs)();

  /// Deleted records are kept (hidden) so the delete can reach other devices.
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
}

/// Athletes the coach works with.
@TableIndex(name: 'athletes_sync_id', columns: {#syncId}, unique: true)
class Athletes extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get firstName => text()();
  TextColumn get lastName => text()();
  DateTimeColumn get birthDate => dateTime().nullable()();
  TextColumn get sportId => text().withDefault(const Constant('baseball'))();

  /// Comma-separated position codes, for example "SS,P".
  TextColumn get positions => text().withDefault(const Constant(''))();

  /// R, L or S (switch).
  TextColumn get bats => text().nullable()();

  /// R or L.
  TextColumn get throws => text().nullable()();
  TextColumn get team => text().withDefault(const Constant(''))();
  TextColumn get school => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get guardianName => text().withDefault(const Constant(''))();
  TextColumn get guardianPhone => text().withDefault(const Constant(''))();
  TextColumn get guardianEmail => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// One performance test result (for example a 30-yd sprint time).
@TableIndex(name: 'test_results_sync_id', columns: {#syncId}, unique: true)
class TestResults extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();

  /// Id from lib/config/test_library.dart.
  TextColumn get testId => text()();
  RealColumn get value => real()();
  DateTimeColumn get testedOn => dateTime()();
  TextColumn get note => text().withDefault(const Constant(''))();
}

/// One movement screen (FMS-style), scores 0 to 3.
@TableIndex(name: 'fms_screens_sync_id', columns: {#syncId}, unique: true)
class FmsScreens extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get screenedOn => dateTime()();
  IntColumn get deepSquat => integer()();
  IntColumn get hurdleStepL => integer()();
  IntColumn get hurdleStepR => integer()();
  IntColumn get inlineLungeL => integer()();
  IntColumn get inlineLungeR => integer()();
  IntColumn get shoulderMobilityL => integer()();
  IntColumn get shoulderMobilityR => integer()();
  IntColumn get aslrL => integer()();
  IntColumn get aslrR => integer()();
  IntColumn get trunkStabilityPushUp => integer()();
  IntColumn get rotaryStabilityL => integer()();
  IntColumn get rotaryStabilityR => integer()();
  BoolColumn get shoulderClearingPain =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get extensionClearingPain =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get flexionClearingPain =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// The app's local SQLite database. All data stays on this device.
///
/// IMPORTANT: when tables change, bump [schemaVersion] and add a step in
/// [migration] so existing data is kept. Never delete user data in a migration.
@DriftDatabase(tables: [AppSettings, Athletes, TestResults, FmsScreens])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await setEnabledSportIds(kDefaultEnabledSportIds);
    },
    onUpgrade: (m, from, to) async {
      // Version 1 -> 2: add athletes, test results and FMS screens.
      // Only adds tables; existing settings are kept.
      if (from < 2) {
        await m.createTable(athletes);
        await m.createTable(testResults);
        await m.createTable(fmsScreens);
      }
      // Version 2 -> 3: sync fields (Ben OK'd 2026-12-08). Only adds
      // columns; every existing record gets its own sync id.
      if (from == 2) {
        final now = nowMs();
        for (final table in const ['athletes', 'test_results', 'fms_screens']) {
          await customStatement(
            "ALTER TABLE $table ADD COLUMN sync_id TEXT NOT NULL DEFAULT ''",
          );
          await customStatement(
            "UPDATE $table SET sync_id = lower(hex(randomblob(16))) "
            "WHERE sync_id = ''",
          );
          await customStatement(
            'ALTER TABLE $table ADD COLUMN changed_at INTEGER NOT NULL '
            'DEFAULT $now',
          );
          await customStatement(
            'ALTER TABLE $table ADD COLUMN deleted INTEGER NOT NULL '
            'DEFAULT 0 CHECK ("deleted" IN (0, 1))',
          );
        }
        await m.createIndex(athletesSyncId);
        await m.createIndex(testResultsSyncId);
        await m.createIndex(fmsScreensSyncId);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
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

  // ---------------- Athletes ----------------

  Stream<List<Athlete>> watchAthletes({bool includeArchived = false}) {
    final q = select(athletes)
      ..orderBy([
        (a) => OrderingTerm.asc(a.lastName.lower()),
        (a) => OrderingTerm.asc(a.firstName.lower()),
      ]);
    q.where((a) => a.deleted.equals(false));
    if (!includeArchived) q.where((a) => a.archived.equals(false));
    return q.watch();
  }

  Stream<Athlete?> watchAthlete(int id) =>
      (select(athletes)
            ..where((a) => a.id.equals(id) & a.deleted.equals(false)))
          .watchSingleOrNull();

  Future<List<Athlete>> activeAthletes() =>
      (select(athletes)
            ..where((a) => a.archived.equals(false) & a.deleted.equals(false))
            ..orderBy([(a) => OrderingTerm.asc(a.lastName.lower())]))
          .get();

  Future<int> addAthlete(AthletesCompanion a) => into(athletes).insert(a);

  Future<void> updateAthlete(int id, AthletesCompanion a) =>
      (update(athletes)..where((t) => t.id.equals(id))).write(
        a.copyWith(changedAt: Value(nowMs())),
      );

  Future<void> setArchived(int id, bool archived) =>
      (update(athletes)..where((t) => t.id.equals(id))).write(
        AthletesCompanion(archived: Value(archived), changedAt: Value(nowMs())),
      );

  // ---------------- Test results ----------------

  Future<void> addTestResults(List<TestResultsCompanion> rows) =>
      batch((b) => b.insertAll(testResults, rows));

  Stream<List<TestResult>> watchResultsForAthlete(int athleteId) =>
      (select(testResults)
            ..where(
              (r) => r.athleteId.equals(athleteId) & r.deleted.equals(false),
            )
            ..orderBy([
              (r) => OrderingTerm.desc(r.testedOn),
              (r) => OrderingTerm.desc(r.id),
            ]))
          .watch();

  Future<List<TestResult>> resultsForTest(String testId) => (select(
    testResults,
  )..where((r) => r.testId.equals(testId) & r.deleted.equals(false))).get();

  /// Every result for every test, oldest first. Used by Progress.
  Stream<List<TestResult>> watchAllResults() =>
      (select(testResults)
            ..where((r) => r.deleted.equals(false))
            ..orderBy([
              (r) => OrderingTerm.asc(r.testedOn),
              (r) => OrderingTerm.asc(r.id),
            ]))
          .watch();

  // ---------------- Exports ----------------

  Future<List<Athlete>> allAthletes() =>
      (select(athletes)
            ..where((a) => a.deleted.equals(false))
            ..orderBy([
              (a) => OrderingTerm.asc(a.lastName.lower()),
              (a) => OrderingTerm.asc(a.firstName.lower()),
            ]))
          .get();

  Future<List<TestResult>> allResults() =>
      (select(testResults)..where((r) => r.deleted.equals(false))).get();

  Future<List<TestResult>> resultsForAthlete(int athleteId) =>
      (select(testResults)
            ..where(
              (r) => r.athleteId.equals(athleteId) & r.deleted.equals(false),
            )
            ..orderBy([(r) => OrderingTerm.desc(r.testedOn)]))
          .get();

  Future<List<FmsScreen>> allFmsScreens() =>
      (select(fmsScreens)
            ..where((s) => s.deleted.equals(false))
            ..orderBy([(s) => OrderingTerm.asc(s.screenedOn)]))
          .get();

  Future<List<FmsScreen>> fmsForAthlete(int athleteId) =>
      (select(fmsScreens)
            ..where(
              (s) => s.athleteId.equals(athleteId) & s.deleted.equals(false),
            )
            ..orderBy([
              (s) => OrderingTerm.desc(s.screenedOn),
              (s) => OrderingTerm.desc(s.id),
            ]))
          .get();

  /// Hides the result. It is kept as "deleted" so sync can pass the delete on.
  Future<void> deleteTestResult(int id) =>
      (update(testResults)..where((r) => r.id.equals(id))).write(
        TestResultsCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );

  // ---------------- FMS screens ----------------

  Future<int> addFmsScreen(FmsScreensCompanion s) => into(fmsScreens).insert(s);

  Stream<List<FmsScreen>> watchFmsForAthlete(int athleteId) =>
      (select(fmsScreens)
            ..where(
              (s) => s.athleteId.equals(athleteId) & s.deleted.equals(false),
            )
            ..orderBy([
              (s) => OrderingTerm.desc(s.screenedOn),
              (s) => OrderingTerm.desc(s.id),
            ]))
          .watch();

  Future<FmsScreen> getFmsScreen(int id) =>
      (select(fmsScreens)..where((s) => s.id.equals(id))).getSingle();

  /// The athlete's most recent screen other than [excludeId].
  Future<FmsScreen?> latestFmsBefore(int athleteId, int excludeId) =>
      (select(fmsScreens)
            ..where(
              (s) =>
                  s.athleteId.equals(athleteId) &
                  s.id.equals(excludeId).not() &
                  s.deleted.equals(false),
            )
            ..orderBy([
              (s) => OrderingTerm.desc(s.screenedOn),
              (s) => OrderingTerm.desc(s.id),
            ])
            ..limit(1))
          .getSingleOrNull();

  /// Hides the screen. It is kept as "deleted" so sync can pass the delete on.
  Future<void> deleteFmsScreen(int id) =>
      (update(fmsScreens)..where((s) => s.id.equals(id))).write(
        FmsScreensCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );
}

/// Helpers to move between the database row and the scoring model.
extension FmsScreenScores on FmsScreen {
  FmsScores toScores() => FmsScores(
    deepSquat: deepSquat,
    hurdleStepL: hurdleStepL,
    hurdleStepR: hurdleStepR,
    inlineLungeL: inlineLungeL,
    inlineLungeR: inlineLungeR,
    shoulderMobilityL: shoulderMobilityL,
    shoulderMobilityR: shoulderMobilityR,
    aslrL: aslrL,
    aslrR: aslrR,
    trunkStabilityPushUp: trunkStabilityPushUp,
    rotaryStabilityL: rotaryStabilityL,
    rotaryStabilityR: rotaryStabilityR,
    shoulderClearingPain: shoulderClearingPain,
    extensionClearingPain: extensionClearingPain,
    flexionClearingPain: flexionClearingPain,
  );
}

FmsScreensCompanion fmsCompanion({
  required int athleteId,
  required DateTime screenedOn,
  required FmsScores s,
  String notes = '',
}) => FmsScreensCompanion.insert(
  athleteId: athleteId,
  screenedOn: screenedOn,
  deepSquat: s.deepSquat,
  hurdleStepL: s.hurdleStepL,
  hurdleStepR: s.hurdleStepR,
  inlineLungeL: s.inlineLungeL,
  inlineLungeR: s.inlineLungeR,
  shoulderMobilityL: s.shoulderMobilityL,
  shoulderMobilityR: s.shoulderMobilityR,
  aslrL: s.aslrL,
  aslrR: s.aslrR,
  trunkStabilityPushUp: s.trunkStabilityPushUp,
  rotaryStabilityL: s.rotaryStabilityL,
  rotaryStabilityR: s.rotaryStabilityR,
  shoulderClearingPain: Value(s.shoulderClearingPain),
  extensionClearingPain: Value(s.extensionClearingPain),
  flexionClearingPain: Value(s.flexionClearingPain),
  notes: Value(notes),
);
