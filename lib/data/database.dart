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

  /// 'M', 'F' or null (not set). Added in database version 5.
  TextColumn get sex => text().nullable()();

  /// Client status: lead, current, paused or former. Null means "not set":
  /// archived athletes then count as former and everyone else as current.
  /// Added in database version 6. See lib/clients/clients.dart.
  TextColumn get clientStatus => text().nullable()();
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

  // Added in database version 5 to match the FMS score sheet (Ben OK'd
  // 2026-12-08). All empty on screens saved before that.

  /// Inches, measured for the hurdle step and inline lunge set-up.
  RealColumn get tibiaHeight => real().nullable()();

  /// Inches, used for the shoulder mobility score.
  RealColumn get handLength => real().nullable()();

  /// Shoulder clearing pain per side. [shoulderClearingPain] stays true if
  /// either side was painful, so older app versions still score it right.
  BoolColumn get shoulderClearingPainL => boolean().nullable()();
  BoolColumn get shoulderClearingPainR => boolean().nullable()();
  BoolColumn get ankleClearingPainL => boolean().nullable()();
  BoolColumn get ankleClearingPainR => boolean().nullable()();

  /// 'red', 'yellow' or 'green'.
  TextColumn get ankleMobilityL => text().nullable()();
  TextColumn get ankleMobilityR => text().nullable()();

  /// Comments per test, as on the score sheet.
  TextColumn get commentDeepSquat => text().withDefault(const Constant(''))();
  TextColumn get commentHurdleStep => text().withDefault(const Constant(''))();
  TextColumn get commentInlineLunge => text().withDefault(const Constant(''))();
  TextColumn get commentShoulderMobility =>
      text().withDefault(const Constant(''))();
  TextColumn get commentAslr => text().withDefault(const Constant(''))();
  TextColumn get commentPushUp => text().withDefault(const Constant(''))();
  TextColumn get commentRotaryStability =>
      text().withDefault(const Constant(''))();
}

/// An injury or soreness that may limit training.
@TableIndex(name: 'injuries_sync_id', columns: {#syncId}, unique: true)
class Injuries extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get startedOn => dateTime()();

  /// For example "Right elbow".
  TextColumn get bodyPart => text()();
  TextColumn get description => text().withDefault(const Constant(''))();

  /// out, limited or cleared. See lib/care/care.dart.
  TextColumn get status => text()();

  /// What the athlete should not do while limited, for example "No throwing".
  TextColumn get restrictions => text().withDefault(const Constant(''))();
  DateTimeColumn get expectedReturn => dateTime().nullable()();
  DateTimeColumn get clearedOn => dateTime().nullable()();
}

/// A dated note from the coach about an athlete.
@TableIndex(name: 'coach_notes_sync_id', columns: {#syncId}, unique: true)
class CoachNotes extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get notedOn => dateTime()();

  /// general, training, game or parent. See lib/care/care.dart.
  TextColumn get category => text().withDefault(const Constant('general'))();
  TextColumn get body => text()();
}

/// One skill grade from a grading session (see lib/skills/).
/// All grades given at the same time share a [sessionId].
@TableIndex(name: 'skill_grades_sync_id', columns: {#syncId}, unique: true)
@TableIndex(name: 'skill_grades_session', columns: {#sessionId})
class SkillGrades extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get gradedOn => dateTime()();

  /// Same for every grade of one grading session, on every device.
  TextColumn get sessionId => text()();

  /// Id from lib/skills/skill_library.dart.
  TextColumn get skillId => text()();

  /// "20-80" or "1-5". A grade keeps the scale it was given on.
  TextColumn get scale => text()();
  IntColumn get value => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
}

/// A person to contact about an athlete: a parent, guardian or other.
/// The guardian on the athlete profile stays where it is; these are extra.
@TableIndex(name: 'client_contacts_sync_id', columns: {#syncId}, unique: true)
class ClientContacts extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();

  /// parent, guardian, athlete, coach or other. See lib/clients/clients.dart.
  TextColumn get relation => text().withDefault(const Constant('parent'))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// Something to do for a client by a date, for example "Call about summer".
@TableIndex(name: 'follow_ups_sync_id', columns: {#syncId}, unique: true)
class FollowUps extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get dueOn => dateTime()();
  TextColumn get reason => text()();

  /// Set when the follow-up is done. Null while it is still open.
  DateTimeColumn get doneOn => dateTime().nullable()();
}

/// A record of talking with a client: a call, text, email or meeting.
@TableIndex(name: 'contact_logs_sync_id', columns: {#syncId}, unique: true)
class ContactLogs extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get loggedOn => dateTime()();

  /// call, text, email, in_person or other.
  TextColumn get method => text().withDefault(const Constant('call'))();

  /// Who they talked with, for example "Mom".
  TextColumn get withWhom => text().withDefault(const Constant(''))();
  TextColumn get summary => text()();
}

/// A program the coach started for an athlete, built from an FMS screen or
/// a skill grading. The plan itself is rebuilt from that source; this keeps
/// the start date, sessions done, the coach's own drills and notes.
@TableIndex(name: 'assigned_programs_sync_id', columns: {#syncId}, unique: true)
class AssignedPrograms extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();

  /// fms or skill.
  TextColumn get kind => text()();

  /// The FMS screen's sync id, or the skill grading's session id.
  TextColumn get sourceRef => text()();
  TextColumn get title => text()();
  DateTimeColumn get startedOn => dateTime()();
  IntColumn get weeks => integer().withDefault(const Constant(4))();
  IntColumn get sessionsPerWeek => integer().withDefault(const Constant(3))();
  IntColumn get sessionsDone => integer().withDefault(const Constant(0))();

  /// Set when the coach marks the program finished.
  DateTimeColumn get finishedOn => dateTime().nullable()();

  /// Extra drills from the coach, one per line.
  TextColumn get coachDrills => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

/// A target the coach sets for one athlete on one test, for example 85 mph
/// exit velo. Drawn as a dashed gold line on the progress chart.
/// One live goal per athlete and test; changing it updates that row.
@TableIndex(name: 'goals_sync_id', columns: {#syncId}, unique: true)
class Goals extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  TextColumn get testId => text()();
  RealColumn get target => real()();
  DateTimeColumn get setOn => dateTime()();
}

/// An athlete's photo: a small JPEG (about 320 px, under 40 KB), kept as
/// base64 text so it syncs and backs up with everything else. One live
/// photo per athlete.
@TableIndex(name: 'athlete_photos_sync_id', columns: {#syncId}, unique: true)
class AthletePhotos extends Table with SyncColumns {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get athleteId =>
      integer().references(Athletes, #id, onDelete: KeyAction.cascade)();
  TextColumn get jpegBase64 => text()();
}

/// The app's local SQLite database. All data stays on this device.
///
/// IMPORTANT: when tables change, bump [schemaVersion] and add a step in
/// [migration] so existing data is kept. Never delete user data in a migration.
@DriftDatabase(
  tables: [
    AppSettings,
    Athletes,
    TestResults,
    FmsScreens,
    Injuries,
    CoachNotes,
    SkillGrades,
    ClientContacts,
    FollowUps,
    ContactLogs,
    AssignedPrograms,
    Goals,
    AthletePhotos,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 9;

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
      // Version 3 -> 4: injuries and coach notes (Ben OK'd new
      // tables 2026-12-08). Only adds tables; nothing existing changes.
      if (from < 4) {
        await m.createTable(injuries);
        await m.createTable(coachNotes);
      }
      // Version 4 -> 5: skill grades (Ben OK'd new tables 2026-12-08).
      if (from < 5) {
        await m.createTable(skillGrades);
        await m.createIndex(skillGradesSession);
      }
      // Version 4 -> 5: score-sheet fields on FMS screens and Sex on
      // athletes (Ben OK'd 2026-12-08). Only adds empty columns. Tables made
      // in the version 1 -> 2 step above already have them.
      if (from >= 2 && from < 5) {
        await m.addColumn(athletes, athletes.sex);
        for (final c in [
          fmsScreens.tibiaHeight,
          fmsScreens.handLength,
          fmsScreens.shoulderClearingPainL,
          fmsScreens.shoulderClearingPainR,
          fmsScreens.ankleClearingPainL,
          fmsScreens.ankleClearingPainR,
          fmsScreens.ankleMobilityL,
          fmsScreens.ankleMobilityR,
          fmsScreens.commentDeepSquat,
          fmsScreens.commentHurdleStep,
          fmsScreens.commentInlineLunge,
          fmsScreens.commentShoulderMobility,
          fmsScreens.commentAslr,
          fmsScreens.commentPushUp,
          fmsScreens.commentRotaryStability,
        ]) {
          await m.addColumn(fmsScreens, c);
        }
      }
      // Version 5 -> 6: Client Manager (Ben OK'd 2026-12-08: "Add status,
      // keep Archive"). Adds an empty status column and three new tables.
      // Nothing existing changes; an empty status is read from Archive.
      if (from >= 2 && from < 6) {
        await m.addColumn(athletes, athletes.clientStatus);
      }
      if (from < 6) {
        await m.createTable(clientContacts);
        await m.createTable(followUps);
        await m.createTable(contactLogs);
      }
      // Version 6 -> 7: started programs (Ben OK'd new tables 2026-12-08).
      if (from < 7) {
        await m.createTable(assignedPrograms);
      }
      // Version 7 -> 8: goals for the progress chart (Ben asked for goal
      // lines 2026-12-16). Only adds a table; nothing existing changes.
      if (from < 8) {
        await m.createTable(goals);
      }
      // Version 8 -> 9: athlete photos (Ben picked photos 2026-12-16).
      // Only adds a table; nothing existing changes.
      if (from < 9) {
        await m.createTable(athletePhotos);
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

  // ---------------- Injuries ----------------

  Future<int> addInjury(InjuriesCompanion i) => into(injuries).insert(i);

  Future<void> updateInjury(int id, InjuriesCompanion i) =>
      (update(injuries)..where((t) => t.id.equals(id))).write(
        i.copyWith(changedAt: Value(nowMs())),
      );

  Future<void> deleteInjury(int id) =>
      (update(injuries)..where((t) => t.id.equals(id))).write(
        InjuriesCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );

  Stream<List<Injury>> watchInjuriesForAthlete(int athleteId) =>
      (select(injuries)
            ..where(
              (r) => r.athleteId.equals(athleteId) & r.deleted.equals(false),
            )
            ..orderBy([
              (r) => OrderingTerm.desc(r.startedOn),
              (r) => OrderingTerm.desc(r.id),
            ]))
          .watch();

  /// Injuries that are not cleared yet, for every athlete.
  Stream<List<Injury>> watchOpenInjuries() =>
      (select(injuries)..where(
            (r) => r.status.equals('cleared').not() & r.deleted.equals(false),
          ))
          .watch();

  Future<List<Injury>> allInjuries() =>
      (select(injuries)
            ..where((r) => r.deleted.equals(false))
            ..orderBy([(r) => OrderingTerm.asc(r.startedOn)]))
          .get();

  // ---------------- Coach notes ----------------

  Future<int> addCoachNote(CoachNotesCompanion n) => into(coachNotes).insert(n);

  Future<void> updateCoachNote(int id, CoachNotesCompanion n) =>
      (update(coachNotes)..where((t) => t.id.equals(id))).write(
        n.copyWith(changedAt: Value(nowMs())),
      );

  Future<void> deleteCoachNote(int id) =>
      (update(coachNotes)..where((t) => t.id.equals(id))).write(
        CoachNotesCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );

  Stream<List<CoachNote>> watchNotesForAthlete(int athleteId) =>
      (select(coachNotes)
            ..where(
              (r) => r.athleteId.equals(athleteId) & r.deleted.equals(false),
            )
            ..orderBy([
              (r) => OrderingTerm.desc(r.notedOn),
              (r) => OrderingTerm.desc(r.id),
            ]))
          .watch();

  // ---------------- Skill grades ----------------

  /// Saves one grading session and returns its session id.
  Future<String> addSkillGrading({
    required int athleteId,
    required DateTime gradedOn,
    required String scale,
    required Map<String, int> grades,
    String note = '',
  }) async {
    final sessionId = newSyncId();
    await batch(
      (b) => b.insertAll(skillGrades, [
        for (final e in grades.entries)
          SkillGradesCompanion.insert(
            athleteId: athleteId,
            gradedOn: gradedOn,
            sessionId: sessionId,
            skillId: e.key,
            scale: scale,
            value: e.value,
            note: Value(note),
          ),
      ]),
    );
    return sessionId;
  }

  /// Hides every grade of one session.
  Future<void> deleteSkillGrading(String sessionId) =>
      (update(skillGrades)..where((g) => g.sessionId.equals(sessionId))).write(
        SkillGradesCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );

  Stream<List<SkillGrade>> watchSkillGradesForAthlete(int athleteId) =>
      (select(skillGrades)
            ..where(
              (g) => g.athleteId.equals(athleteId) & g.deleted.equals(false),
            )
            ..orderBy([
              (g) => OrderingTerm.desc(g.gradedOn),
              (g) => OrderingTerm.desc(g.id),
            ]))
          .watch();

  Future<List<SkillGrade>> allSkillGrades() =>
      (select(skillGrades)
            ..where((g) => g.deleted.equals(false))
            ..orderBy([(g) => OrderingTerm.asc(g.gradedOn)]))
          .get();

  // ---------------- Client Manager ----------------

  Future<void> setClientStatus(int id, String status) =>
      (update(athletes)..where((t) => t.id.equals(id))).write(
        AthletesCompanion(
          clientStatus: Value(status),
          changedAt: Value(nowMs()),
        ),
      );

  Future<int> addContact(ClientContactsCompanion c) =>
      into(clientContacts).insert(c);

  Future<void> updateContact(int id, ClientContactsCompanion c) =>
      (update(clientContacts)..where((t) => t.id.equals(id))).write(
        c.copyWith(changedAt: Value(nowMs())),
      );

  Future<void> deleteContact(int id) =>
      (update(clientContacts)..where((t) => t.id.equals(id))).write(
        ClientContactsCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );

  Stream<List<ClientContact>> watchContactsForAthlete(int athleteId) =>
      (select(clientContacts)
            ..where(
              (r) => r.athleteId.equals(athleteId) & r.deleted.equals(false),
            )
            ..orderBy([(r) => OrderingTerm.asc(r.id)]))
          .watch();

  Future<List<ClientContact>> allContacts() =>
      (select(clientContacts)..where((r) => r.deleted.equals(false))).get();

  Future<int> addFollowUp(FollowUpsCompanion f) => into(followUps).insert(f);

  Future<void> updateFollowUp(int id, FollowUpsCompanion f) =>
      (update(followUps)..where((t) => t.id.equals(id))).write(
        f.copyWith(changedAt: Value(nowMs())),
      );

  /// Marks a follow-up done (today), or open again with [done] false.
  Future<void> setFollowUpDone(int id, bool done) =>
      (update(followUps)..where((t) => t.id.equals(id))).write(
        FollowUpsCompanion(
          doneOn: Value(done ? _today() : null),
          changedAt: Value(nowMs()),
        ),
      );

  Future<void> deleteFollowUp(int id) =>
      (update(followUps)..where((t) => t.id.equals(id))).write(
        FollowUpsCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );

  Stream<List<FollowUp>> watchFollowUpsForAthlete(int athleteId) =>
      (select(followUps)
            ..where(
              (r) => r.athleteId.equals(athleteId) & r.deleted.equals(false),
            )
            ..orderBy([
              (r) => OrderingTerm.asc(r.dueOn),
              (r) => OrderingTerm.asc(r.id),
            ]))
          .watch();

  /// Follow-ups not done yet, for every athlete, soonest first.
  Stream<List<FollowUp>> watchOpenFollowUps() =>
      (select(followUps)
            ..where((r) => r.doneOn.isNull() & r.deleted.equals(false))
            ..orderBy([(r) => OrderingTerm.asc(r.dueOn)]))
          .watch();

  Future<List<FollowUp>> allFollowUps() =>
      (select(followUps)
            ..where((r) => r.deleted.equals(false))
            ..orderBy([(r) => OrderingTerm.asc(r.dueOn)]))
          .get();

  Future<int> addContactLog(ContactLogsCompanion c) =>
      into(contactLogs).insert(c);

  Future<void> updateContactLog(int id, ContactLogsCompanion c) =>
      (update(contactLogs)..where((t) => t.id.equals(id))).write(
        c.copyWith(changedAt: Value(nowMs())),
      );

  Future<void> deleteContactLog(int id) =>
      (update(contactLogs)..where((t) => t.id.equals(id))).write(
        ContactLogsCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );

  Stream<List<ContactLog>> watchContactLogsForAthlete(int athleteId) =>
      (select(contactLogs)
            ..where(
              (r) => r.athleteId.equals(athleteId) & r.deleted.equals(false),
            )
            ..orderBy([
              (r) => OrderingTerm.desc(r.loggedOn),
              (r) => OrderingTerm.desc(r.id),
            ]))
          .watch();

  Future<List<ContactLog>> allContactLogs() =>
      (select(contactLogs)
            ..where((r) => r.deleted.equals(false))
            ..orderBy([(r) => OrderingTerm.asc(r.loggedOn)]))
          .get();

  // ---------------- Started programs ----------------

  Future<int> addProgram(AssignedProgramsCompanion p) =>
      into(assignedPrograms).insert(p);

  Future<void> updateProgram(int id, AssignedProgramsCompanion p) =>
      (update(assignedPrograms)..where((t) => t.id.equals(id))).write(
        p.copyWith(changedAt: Value(nowMs())),
      );

  Future<void> deleteProgram(int id) =>
      (update(assignedPrograms)..where((t) => t.id.equals(id))).write(
        AssignedProgramsCompanion(
          deleted: const Value(true),
          changedAt: Value(nowMs()),
        ),
      );

  Stream<List<AssignedProgram>> watchPrograms() =>
      (select(assignedPrograms)
            ..where((r) => r.deleted.equals(false))
            ..orderBy([
              (r) => OrderingTerm.desc(r.startedOn),
              (r) => OrderingTerm.desc(r.id),
            ]))
          .watch();

  Stream<AssignedProgram?> watchProgram(int id) =>
      (select(assignedPrograms)
            ..where((r) => r.id.equals(id) & r.deleted.equals(false)))
          .watchSingleOrNull();

  Future<List<AssignedProgram>> allPrograms() =>
      (select(assignedPrograms)..where((r) => r.deleted.equals(false))).get();

  /// The FMS screen with this sync id, if it still exists.
  Future<FmsScreen?> fmsBySyncId(String syncId) =>
      (select(fmsScreens)
            ..where((s) => s.syncId.equals(syncId) & s.deleted.equals(false)))
          .getSingleOrNull();

  // ---------------- Photos ----------------

  /// Every live photo, by athlete id. All avatars share this one query.
  Stream<Map<int, AthletePhoto>> watchPhotos() =>
      (select(athletePhotos)..where((p) => p.deleted.equals(false)))
          .watch()
          .map((rows) => {for (final p in rows) p.athleteId: p});

  Future<AthletePhoto?> photoFor(int athleteId) =>
      (select(athletePhotos)
            ..where(
              (p) => p.athleteId.equals(athleteId) & p.deleted.equals(false),
            )
            ..limit(1))
          .getSingleOrNull();

  /// Saves (or replaces) the photo for [athleteId].
  Future<void> setPhoto(int athleteId, String jpegBase64) async {
    final existing = await photoFor(athleteId);
    if (existing == null) {
      await into(athletePhotos).insert(
        AthletePhotosCompanion.insert(
          athleteId: athleteId,
          jpegBase64: jpegBase64,
        ),
      );
      return;
    }
    await (update(athletePhotos)..where((p) => p.id.equals(existing.id))).write(
      AthletePhotosCompanion(
        jpegBase64: Value(jpegBase64),
        changedAt: Value(nowMs()),
      ),
    );
  }

  /// Removes the athlete's photo (kept hidden so the removal syncs).
  Future<void> clearPhoto(int athleteId) =>
      (update(athletePhotos)..where(
            (p) => p.athleteId.equals(athleteId) & p.deleted.equals(false),
          ))
          .write(
            AthletePhotosCompanion(
              deleted: const Value(true),
              jpegBase64: const Value(''),
              changedAt: Value(nowMs()),
            ),
          );

  // ---------------- Goals ----------------

  /// Live goals for one athlete, keyed by test id.
  Stream<Map<String, Goal>> watchGoalsForAthlete(int athleteId) =>
      (select(goals)..where(
            (g) => g.athleteId.equals(athleteId) & g.deleted.equals(false),
          ))
          .watch()
          .map((rows) => {for (final g in rows) g.testId: g});

  Future<List<Goal>> allGoals() =>
      (select(goals)..where((g) => g.deleted.equals(false))).get();

  /// Sets (or changes) the goal for [athleteId] on [testId].
  Future<void> setGoal(int athleteId, String testId, double target) async {
    final existing =
        await (select(goals)..where(
              (g) =>
                  g.athleteId.equals(athleteId) &
                  g.testId.equals(testId) &
                  g.deleted.equals(false),
            ))
            .get();
    if (existing.isEmpty) {
      await into(goals).insert(
        GoalsCompanion.insert(
          athleteId: athleteId,
          testId: testId,
          target: target,
          setOn: _today(),
        ),
      );
      return;
    }
    await (update(goals)..where((g) => g.id.equals(existing.first.id))).write(
      GoalsCompanion(
        target: Value(target),
        setOn: Value(_today()),
        changedAt: Value(nowMs()),
      ),
    );
    // Only one live goal per test; hide any extra copies from sync.
    for (final g in existing.skip(1)) {
      await (update(goals)..where((r) => r.id.equals(g.id))).write(
        GoalsCompanion(deleted: const Value(true), changedAt: Value(nowMs())),
      );
    }
  }

  /// Removes the goal for [athleteId] on [testId] (kept hidden for sync).
  Future<void> clearGoal(int athleteId, String testId) =>
      (update(goals)..where(
            (g) =>
                g.athleteId.equals(athleteId) &
                g.testId.equals(testId) &
                g.deleted.equals(false),
          ))
          .write(
            GoalsCompanion(
              deleted: const Value(true),
              changedAt: Value(nowMs()),
            ),
          );

  Future<List<CoachNote>> allCoachNotes() =>
      (select(coachNotes)
            ..where((r) => r.deleted.equals(false))
            ..orderBy([(r) => OrderingTerm.asc(r.notedOn)]))
          .get();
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
    shoulderClearingPain:
        shoulderClearingPain ||
        (shoulderClearingPainL ?? false) ||
        (shoulderClearingPainR ?? false),
    extensionClearingPain: extensionClearingPain,
    flexionClearingPain: flexionClearingPain,
    ankleClearingPainL: ankleClearingPainL ?? false,
    ankleClearingPainR: ankleClearingPainR ?? false,
    ankleMobilityL: ankleMobilityL,
    ankleMobilityR: ankleMobilityR,
  );

  /// Comment for [t] from the score sheet ('' if none).
  String comment(FmsTest t) => switch (t) {
    FmsTest.deepSquat => commentDeepSquat,
    FmsTest.hurdleStep => commentHurdleStep,
    FmsTest.inlineLunge => commentInlineLunge,
    FmsTest.shoulderMobility => commentShoulderMobility,
    FmsTest.activeStraightLegRaise => commentAslr,
    FmsTest.trunkStabilityPushUp => commentPushUp,
    FmsTest.rotaryStability => commentRotaryStability,
  };
}

FmsScreensCompanion fmsCompanion({
  required int athleteId,
  required DateTime screenedOn,
  required FmsScores s,
  String notes = '',
  bool? shoulderClearingPainL,
  bool? shoulderClearingPainR,
  double? tibiaHeight,
  double? handLength,
  Map<FmsTest, String> comments = const {},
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
  shoulderClearingPain: Value(
    s.shoulderClearingPain ||
        (shoulderClearingPainL ?? false) ||
        (shoulderClearingPainR ?? false),
  ),
  extensionClearingPain: Value(s.extensionClearingPain),
  flexionClearingPain: Value(s.flexionClearingPain),
  notes: Value(notes),
  tibiaHeight: Value(tibiaHeight),
  handLength: Value(handLength),
  shoulderClearingPainL: Value(shoulderClearingPainL),
  shoulderClearingPainR: Value(shoulderClearingPainR),
  ankleClearingPainL: Value(s.ankleClearingPainL),
  ankleClearingPainR: Value(s.ankleClearingPainR),
  ankleMobilityL: Value(s.ankleMobilityL),
  ankleMobilityR: Value(s.ankleMobilityR),
  commentDeepSquat: Value(comments[FmsTest.deepSquat] ?? ''),
  commentHurdleStep: Value(comments[FmsTest.hurdleStep] ?? ''),
  commentInlineLunge: Value(comments[FmsTest.inlineLunge] ?? ''),
  commentShoulderMobility: Value(comments[FmsTest.shoulderMobility] ?? ''),
  commentAslr: Value(comments[FmsTest.activeStraightLegRaise] ?? ''),
  commentPushUp: Value(comments[FmsTest.trunkStabilityPushUp] ?? ''),
  commentRotaryStability: Value(comments[FmsTest.rotaryStability] ?? ''),
);

DateTime _today() {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day);
}
