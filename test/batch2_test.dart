import 'dart:io';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/care/care.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/sync/sync_data.dart';
import 'package:sqlite3/sqlite3.dart';

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test(
    'upgrading from version 3 keeps athletes and adds the new tables',
    () async {
      final dir = await Directory.systemTemp.createTemp('mbsa');
      final file = File('${dir.path}/v3.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.close();
      // Make it look like version 3: no new tables yet.
      final raw = sqlite3.open(file.path);
      raw.execute('DROP TABLE attendance_records;');
      raw.execute('DROP TABLE injuries;');
      raw.execute('DROP TABLE coach_notes;');
      raw.execute('PRAGMA user_version = 3;');
      raw.close();

      db = AppDatabase(NativeDatabase(file));
      final athletes = await db.activeAthletes();
      expect(athletes.single.firstName, 'Ava');
      await db.setAttendance(
        athletes.single.id,
        DateTime(2026, 12, 8),
        'present',
      );
      expect(await db.allAttendance(), hasLength(1));
      await db.close();
      await dir.delete(recursive: true);
    },
  );

  test('attendance: one mark per day, tap again to clear', () async {
    final db = memoryDb();
    final id = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    final day = DateTime(2026, 12, 8, 15, 30);
    await db.setAttendance(id, day, 'present');
    await db.setAttendance(id, day, 'late');
    var marks = await db.watchAttendanceOn(DateTime(2026, 12, 8)).first;
    expect(marks[id]!.status, 'late');
    expect(await db.allAttendance(), hasLength(1));

    await db.setAttendance(id, day, null);
    marks = await db.watchAttendanceOn(day).first;
    expect(marks, isEmpty);
    // Marking again brings the same row back.
    await db.setAttendance(id, day, 'absent');
    expect((await db.allAttendance()).single.status, 'absent');
    await db.close();
  });

  test('attendance rate leaves excused days out', () {
    AttendanceRecord r(int day, String status) => AttendanceRecord(
      id: day,
      athleteId: 1,
      sessionOn: DateTime(2026, 12, day),
      status: status,
      note: '',
      syncId: '$day',
      changedAt: 0,
      deleted: false,
    );
    final s = summarizeAttendance([
      r(1, 'present'),
      r(2, 'late'),
      r(3, 'excused'),
      r(4, 'absent'),
    ]);
    expect(s.sessions, 4);
    expect(s.attended, 2);
    expect(s.rate, closeTo(2 / 3, 0.001));
    expect(
      summarizeAttendance([r(1, 'present')], since: DateTime(2026, 12, 2)).rate,
      isNull,
    );
  });

  test('availability: the worst open injury wins', () async {
    final db = memoryDb();
    final ava = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    final sam = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Sam', lastName: 'Rivera'),
    );
    Future<int> injure(int athlete, String status) => db.addInjury(
      InjuriesCompanion.insert(
        athleteId: athlete,
        startedOn: DateTime(2026, 12, 1),
        bodyPart: 'Right elbow',
        status: status,
      ),
    );
    await injure(ava, 'limited');
    final out = await injure(ava, 'out');
    await injure(sam, 'cleared');

    var map = availabilityByAthlete(await db.watchOpenInjuries().first);
    expect(map[ava], Availability.out);
    expect(map.containsKey(sam), isFalse);

    await db.updateInjury(
      out,
      const InjuriesCompanion(status: Value('cleared')),
    );
    map = availabilityByAthlete(await db.watchOpenInjuries().first);
    expect(map[ava], Availability.limited);
    await db.close();
  });

  test('notes are newest first and deletes are hidden', () async {
    final db = memoryDb();
    final id = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    await db.addCoachNote(
      CoachNotesCompanion.insert(
        athleteId: id,
        notedOn: DateTime(2026, 12, 1),
        body: 'First',
      ),
    );
    final second = await db.addCoachNote(
      CoachNotesCompanion.insert(
        athleteId: id,
        notedOn: DateTime(2026, 12, 5),
        body: 'Second',
        category: const Value('game'),
      ),
    );
    var notes = await db.watchNotesForAthlete(id).first;
    expect(notes.map((n) => n.body), ['Second', 'First']);
    await db.deleteCoachNote(second);
    notes = await db.watchNotesForAthlete(id).first;
    expect(notes.map((n) => n.body), ['First']);
    await db.close();
  });

  test('attendance, injuries and notes sync between two devices', () async {
    final pc = memoryDb();
    final phone = memoryDb();
    final ava = await pc.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    await pc.setAttendance(ava, DateTime(2026, 12, 8), 'present');
    final injury = await pc.addInjury(
      InjuriesCompanion.insert(
        athleteId: ava,
        startedOn: DateTime(2026, 12, 1),
        bodyPart: 'Right elbow',
        status: 'limited',
      ),
    );
    await pc.addCoachNote(
      CoachNotesCompanion.insert(
        athleteId: ava,
        notedOn: DateTime(2026, 12, 8),
        body: 'Good day',
      ),
    );

    var res = await mergeSnapshot(phone, await exportSnapshot(pc));
    expect(res.added, 4);
    final phoneAva = (await phone.activeAthletes()).single;
    expect(
      await phone.watchAttendanceForAthlete(phoneAva.id).first,
      hasLength(1),
    );
    expect(
      (await phone.watchNotesForAthlete(phoneAva.id).first).single.body,
      'Good day',
    );

    // Clear the injury on the computer later; the phone picks it up.
    await Future<void>.delayed(const Duration(milliseconds: 5));
    await pc.updateInjury(
      injury,
      const InjuriesCompanion(status: Value('cleared')),
    );
    res = await mergeSnapshot(phone, await exportSnapshot(pc));
    expect(res.updated, 1);
    expect(await phone.watchOpenInjuries().first, isEmpty);

    // A snapshot from an older app version (no new lists) still merges.
    final old = await exportSnapshot(pc)
      ..remove('attendance')
      ..remove('injuries')
      ..remove('coachNotes');
    res = await mergeSnapshot(phone, old);
    expect(res.changed, 0);
    await pc.close();
    await phone.close();
  });
}
