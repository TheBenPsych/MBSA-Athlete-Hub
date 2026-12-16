import 'package:drift/drift.dart';

import '../data/database.dart';

/// Version of the snapshot layout below. Bump if the layout changes.
const kSnapshotFormat = 1;

/// Counts of what one merge changed on this device.
class MergeResult {
  const MergeResult({this.added = 0, this.updated = 0, this.skipped = 0});

  /// Records that came from the other device and were new here.
  final int added;

  /// Records here that were replaced by a newer copy from the other device.
  final int updated;

  /// Records that could not be applied (for example a result whose athlete
  /// is missing). Normally 0.
  final int skipped;

  int get changed => added + updated;
}

/// Turns every synced record on this device into one plain map that can be
/// saved as JSON. Records point at each other by sync id (the same on every
/// device), never by the local row number.
Future<Map<String, Object?>> exportSnapshot(AppDatabase db) async {
  final athletes = await db.select(db.athletes).get();
  final idToSync = {for (final a in athletes) a.id: a.syncId};
  final results = await db.select(db.testResults).get();
  final screens = await db.select(db.fmsScreens).get();
  final injuries = await db.select(db.injuries).get();
  final notes = await db.select(db.coachNotes).get();
  final grades = await db.select(db.skillGrades).get();
  final contacts = await db.select(db.clientContacts).get();
  final followUps = await db.select(db.followUps).get();
  final logs = await db.select(db.contactLogs).get();
  final programs = await db.select(db.assignedPrograms).get();
  final goals = await db.select(db.goals).get();
  final photos = await db.select(db.athletePhotos).get();

  Map<String, Object?> child(Map<String, dynamic> json, int athleteId) {
    json.remove('id');
    json.remove('athleteId');
    json['athleteSyncId'] = idToSync[athleteId];
    return json;
  }

  return {
    'format': kSnapshotFormat,
    'app': 'mbsa_athlete_hub',
    'exportedAt': nowMs(),
    'athletes': [for (final a in athletes) a.toJson()..remove('id')],
    'testResults': [for (final r in results) child(r.toJson(), r.athleteId)],
    'fmsScreens': [for (final s in screens) child(s.toJson(), s.athleteId)],
    'injuries': [for (final i in injuries) child(i.toJson(), i.athleteId)],
    'coachNotes': [for (final n in notes) child(n.toJson(), n.athleteId)],
    'skillGrades': [for (final g in grades) child(g.toJson(), g.athleteId)],
    'clientContacts': [
      for (final c in contacts) child(c.toJson(), c.athleteId),
    ],
    'followUps': [for (final f in followUps) child(f.toJson(), f.athleteId)],
    'contactLogs': [for (final l in logs) child(l.toJson(), l.athleteId)],
    'assignedPrograms': [
      for (final p in programs) child(p.toJson(), p.athleteId),
    ],
    'goals': [for (final g in goals) child(g.toJson(), g.athleteId)],
    'athletePhotos': [for (final p in photos) child(p.toJson(), p.athleteId)],
  };
}

/// Brings records from another device's [snapshot] into this database.
///
/// For each record the newest change wins (by `changedAt`). Records that are
/// newer here are left alone, so nothing typed on this device is lost.
Future<MergeResult> mergeSnapshot(
  AppDatabase db,
  Map<String, dynamic> snapshot,
) async {
  final format = snapshot['format'];
  if (format is! int || format > kSnapshotFormat) {
    throw const FormatException(
      'The synced data was saved by a newer version of the app. '
      'Update this device first.',
    );
  }
  var added = 0, updated = 0, skipped = 0;

  await db.transaction(() async {
    // Athletes first, so results and screens can find their athlete.
    for (final raw in _list(snapshot['athletes'])) {
      final remote = Athlete.fromJson({...raw, 'id': 0});
      final local = await (db.select(
        db.athletes,
      )..where((t) => t.syncId.equals(remote.syncId))).getSingleOrNull();
      final row = remote.toCompanion(true).copyWith(id: const Value.absent());
      if (local == null) {
        await db.into(db.athletes).insert(row);
        added++;
      } else if (remote.changedAt > local.changedAt) {
        await (db.update(
          db.athletes,
        )..where((t) => t.id.equals(local.id))).write(row);
        updated++;
      }
    }

    final athletes = await db.select(db.athletes).get();
    final syncToId = {for (final a in athletes) a.syncId: a.id};

    for (final raw in _list(snapshot['testResults'])) {
      final athleteId = syncToId[raw['athleteSyncId']];
      if (athleteId == null) {
        skipped++;
        continue;
      }
      final remote = TestResult.fromJson({
        ...raw,
        'id': 0,
        'athleteId': athleteId,
      });
      final local = await (db.select(
        db.testResults,
      )..where((t) => t.syncId.equals(remote.syncId))).getSingleOrNull();
      final row = remote.toCompanion(true).copyWith(id: const Value.absent());
      if (local == null) {
        await db.into(db.testResults).insert(row);
        added++;
      } else if (remote.changedAt > local.changedAt) {
        await (db.update(
          db.testResults,
        )..where((t) => t.id.equals(local.id))).write(row);
        updated++;
      }
    }

    for (final raw in _list(snapshot['fmsScreens'])) {
      final athleteId = syncToId[raw['athleteSyncId']];
      if (athleteId == null) {
        skipped++;
        continue;
      }
      final remote = FmsScreen.fromJson({
        ...raw,
        'id': 0,
        'athleteId': athleteId,
      });
      final local = await (db.select(
        db.fmsScreens,
      )..where((t) => t.syncId.equals(remote.syncId))).getSingleOrNull();
      final row = remote.toCompanion(true).copyWith(id: const Value.absent());
      if (local == null) {
        await db.into(db.fmsScreens).insert(row);
        added++;
      } else if (remote.changedAt > local.changedAt) {
        await (db.update(
          db.fmsScreens,
        )..where((t) => t.id.equals(local.id))).write(row);
        updated++;
      }
    }

    // Added in app version 0.7 (database version 4). Older snapshots simply
    // have no entries here.
    Future<void> mergeChildren<T>(
      String key,
      T Function(Map<String, dynamic>) fromJson,
      Future<({int id, int changedAt})?> Function(T remote) findLocal,
      Future<void> Function(T remote) insert,
      Future<void> Function(int localId, T remote) replace,
      int Function(T) changedAt,
    ) async {
      for (final raw in _list(snapshot[key])) {
        final athleteId = syncToId[raw['athleteSyncId']];
        if (athleteId == null) {
          skipped++;
          continue;
        }
        final remote = fromJson({...raw, 'id': 0, 'athleteId': athleteId});
        final local = await findLocal(remote);
        if (local == null) {
          await insert(remote);
          added++;
        } else if (changedAt(remote) > local.changedAt) {
          await replace(local.id, remote);
          updated++;
        }
      }
    }

    await mergeChildren<Injury>(
      'injuries',
      Injury.fromJson,
      (r) async {
        final l = await (db.select(
          db.injuries,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.injuries)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.injuries)..where((t) => t.id.equals(id))).write(
        r.toCompanion(true).copyWith(id: const Value.absent()),
      ),
      (r) => r.changedAt,
    );

    await mergeChildren<CoachNote>(
      'coachNotes',
      CoachNote.fromJson,
      (r) async {
        final l = await (db.select(
          db.coachNotes,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.coachNotes)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.coachNotes)..where((t) => t.id.equals(id)))
          .write(r.toCompanion(true).copyWith(id: const Value.absent())),
      (r) => r.changedAt,
    );

    await mergeChildren<SkillGrade>(
      'skillGrades',
      SkillGrade.fromJson,
      (r) async {
        final l = await (db.select(
          db.skillGrades,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.skillGrades)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.skillGrades)..where((t) => t.id.equals(id)))
          .write(r.toCompanion(true).copyWith(id: const Value.absent())),
      (r) => r.changedAt,
    );

    // Added in app version 0.10 (database version 6).
    await mergeChildren<ClientContact>(
      'clientContacts',
      ClientContact.fromJson,
      (r) async {
        final l = await (db.select(
          db.clientContacts,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.clientContacts)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.clientContacts)..where((t) => t.id.equals(id)))
          .write(r.toCompanion(true).copyWith(id: const Value.absent())),
      (r) => r.changedAt,
    );

    await mergeChildren<FollowUp>(
      'followUps',
      FollowUp.fromJson,
      (r) async {
        final l = await (db.select(
          db.followUps,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.followUps)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.followUps)..where((t) => t.id.equals(id))).write(
        r.toCompanion(true).copyWith(id: const Value.absent()),
      ),
      (r) => r.changedAt,
    );

    await mergeChildren<ContactLog>(
      'contactLogs',
      ContactLog.fromJson,
      (r) async {
        final l = await (db.select(
          db.contactLogs,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.contactLogs)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.contactLogs)..where((t) => t.id.equals(id)))
          .write(r.toCompanion(true).copyWith(id: const Value.absent())),
      (r) => r.changedAt,
    );
    // Added in app version 0.11 (database version 7).
    await mergeChildren<AssignedProgram>(
      'assignedPrograms',
      AssignedProgram.fromJson,
      (r) async {
        final l = await (db.select(
          db.assignedPrograms,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.assignedPrograms)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.assignedPrograms)..where((t) => t.id.equals(id)))
          .write(r.toCompanion(true).copyWith(id: const Value.absent())),
      (r) => r.changedAt,
    );
    // Added in app version 0.15 (database version 8).
    await mergeChildren<Goal>(
      'goals',
      Goal.fromJson,
      (r) async {
        final l = await (db.select(
          db.goals,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.goals)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.goals)..where((t) => t.id.equals(id))).write(
        r.toCompanion(true).copyWith(id: const Value.absent()),
      ),
      (r) => r.changedAt,
    );
    // Added in app version 0.16 (database version 9).
    await mergeChildren<AthletePhoto>(
      'athletePhotos',
      AthletePhoto.fromJson,
      (r) async {
        final l = await (db.select(
          db.athletePhotos,
        )..where((t) => t.syncId.equals(r.syncId))).getSingleOrNull();
        return l == null ? null : (id: l.id, changedAt: l.changedAt);
      },
      (r) => db
          .into(db.athletePhotos)
          .insert(r.toCompanion(true).copyWith(id: const Value.absent())),
      (id, r) => (db.update(db.athletePhotos)..where((t) => t.id.equals(id)))
          .write(r.toCompanion(true).copyWith(id: const Value.absent())),
      (r) => r.changedAt,
    );
  });

  return MergeResult(added: added, updated: updated, skipped: skipped);
}

List<Map<String, dynamic>> _list(Object? value) {
  if (value is! List) return const [];
  return [
    for (final e in value)
      if (e is Map) Map<String, dynamic>.from(e),
  ];
}
