import 'dart:io';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/care/care.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/sync/sync_data.dart';
import 'package:sqlite3/sqlite3.dart';

/// Undo what database version 9 added (athlete photos).
void dropVersion9(Database raw) {
  raw.execute('DROP TABLE athlete_photos;');
}

/// Undo what database versions 8 and 9 added (goals, photos).
void dropVersion8(Database raw) {
  dropVersion9(raw);
  raw.execute('DROP TABLE goals;');
}

/// Undo what database versions 7 and 8 added (started programs, goals).
void dropVersion7(Database raw) {
  dropVersion8(raw);
  raw.execute('DROP TABLE assigned_programs;');
}

/// Undo what database versions 6 and 7 added (Client Manager, programs).
void dropVersion6(Database raw) {
  dropVersion7(raw);
  raw.execute('DROP TABLE client_contacts;');
  raw.execute('DROP TABLE follow_ups;');
  raw.execute('DROP TABLE contact_logs;');
  raw.execute('ALTER TABLE athletes DROP COLUMN client_status;');
}

/// Undo what database versions 5 and 6 added, to fake an older database.
void dropVersion5(Database raw) {
  dropVersion6(raw);
  raw.execute('DROP TABLE skill_grades;');
  raw.execute('ALTER TABLE athletes DROP COLUMN sex;');
  for (final c in const [
    'tibia_height',
    'hand_length',
    'shoulder_clearing_pain_l',
    'shoulder_clearing_pain_r',
    'ankle_clearing_pain_l',
    'ankle_clearing_pain_r',
    'ankle_mobility_l',
    'ankle_mobility_r',
    'comment_deep_squat',
    'comment_hurdle_step',
    'comment_inline_lunge',
    'comment_shoulder_mobility',
    'comment_aslr',
    'comment_push_up',
    'comment_rotary_stability',
  ]) {
    raw.execute('ALTER TABLE fms_screens DROP COLUMN $c;');
  }
}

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
      raw.execute('DROP TABLE injuries;');
      raw.execute('DROP TABLE coach_notes;');
      dropVersion5(raw);
      raw.execute('PRAGMA user_version = 3;');
      raw.close();

      db = AppDatabase(NativeDatabase(file));
      final athletes = await db.activeAthletes();
      expect(athletes.single.firstName, 'Ava');
      await db.addCoachNote(
        CoachNotesCompanion.insert(
          athleteId: athletes.single.id,
          notedOn: DateTime(2026, 12, 8),
          body: 'First note',
        ),
      );
      expect(await db.allCoachNotes(), hasLength(1));
      await db.close();
      await dir.delete(recursive: true);
    },
  );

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

  test('injuries and notes sync between two devices', () async {
    final pc = memoryDb();
    final phone = memoryDb();
    final ava = await pc.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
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
    expect(res.added, 3);
    final phoneAva = (await phone.activeAthletes()).single;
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
      ..remove('injuries')
      ..remove('coachNotes');
    res = await mergeSnapshot(phone, old);
    expect(res.changed, 0);
    await pc.close();
    await phone.close();
  });
}
