import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/export/pdf_reports.dart';
import 'package:mbsa_athlete_hub/skills/grading.dart';
import 'package:mbsa_athlete_hub/skills/sessions.dart';
import 'package:mbsa_athlete_hub/skills/skill_library.dart';
import 'package:mbsa_athlete_hub/sync/sync_data.dart';

AppDatabase memoryDb() => AppDatabase(NativeDatabase.memory());

SkillGradeValue g(String id, int v, [GradeScale s = GradeScale.scout]) =>
    SkillGradeValue(skillId: id, scale: s, value: v);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('skill ids are unique and every skill has two drills', () {
    final ids = <String>{};
    for (final a in kSkillAreas) {
      for (final s in a.skills) {
        expect(ids.add(s.id), isTrue, reason: s.id);
        expect(s.drills, hasLength(2), reason: s.id);
      }
    }
  });

  test('sport switch decides which skills appear', () {
    final baseball = areasFor('baseball')
        .expand((a) => a.skills)
        .map((s) => s.id);
    final softball = areasFor('softball')
        .expand((a) => a.skills)
        .map((s) => s.id);
    expect(baseball, contains('pit_mechanics'));
    expect(baseball, isNot(contains('hit_slap')));
    expect(baseball, isNot(contains('pit_windmill')));
    expect(softball, containsAll(['hit_slap', 'pit_windmill']));
    expect(softball, isNot(contains('pit_mechanics')));
  });

  test('scale by age: 15 and older use 20 to 80', () {
    expect(scaleForAge(15), GradeScale.scout);
    expect(scaleForAge(14), GradeScale.five);
    expect(scaleForAge(null), GradeScale.five);
    expect(toScout(GradeScale.five, 1), 20);
    expect(toScout(GradeScale.five, 3), 50);
    expect(toScout(GradeScale.five, 5), 80);
    expect(showOnScale(GradeScale.five, 65), '4.0');
    expect(gradeLabel(GradeScale.five, 1), 'Beginner');
    expect(gradeLabel(GradeScale.scout, 55), 'Above average');
  });

  test('program targets the lowest grades, at most 2 per area', () {
    final p = buildSkillProgram([
      g('hit_bat_path', 30),
      g('hit_timing', 35),
      g('hit_approach', 35),
      g('thr_accuracy', 40),
      g('fld_hands', 45),
      g('run_start', 60),
      g('thr_strength', 70),
    ]);
    expect(p.focus.map((x) => x.skillId), [
      'hit_bat_path',
      'hit_timing',
      'thr_accuracy',
      'fld_hands',
    ]);
    expect(p.strengths.map((x) => x.skillId), ['thr_strength', 'run_start']);
    expect(p.drills, hasLength(8));
    expect(p.drills.first.weeks, 'Weeks 1-2');
    expect(p.drills.last.weeks, 'Weeks 3-4');
  });

  test('top-of-scale grades are not a focus', () {
    final p = buildSkillProgram([
      g('hit_bat_path', 5, GradeScale.five),
      g('hit_timing', 5, GradeScale.five),
    ]);
    expect(p.isEmpty, isTrue);
  });

  test('grades keep their scale when an athlete turns 15', () async {
    final db = memoryDb();
    final id = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    await db.addSkillGrading(
      athleteId: id,
      gradedOn: DateTime(2026, 1, 10),
      scale: '1-5',
      grades: {'hit_bat_path': 2, 'thr_accuracy': 3},
    );
    await db.addSkillGrading(
      athleteId: id,
      gradedOn: DateTime(2026, 12, 8),
      scale: '20-80',
      grades: {'hit_bat_path': 45, 'thr_accuracy': 50},
    );
    final sessions = groupGradings(
      await db.watchSkillGradesForAthlete(id).first,
    );
    expect(sessions, hasLength(2));
    expect(sessions.first.scale, GradeScale.scout);
    expect(sessions.last.scale, GradeScale.five);
    expect(sessions.last.values.first.value, anyOf(2, 3));
    // Bat path: 2 on 1-5 is 35; now 45 -> +10.
    expect(
      skillChange(sessions.first.values, sessions.last.values, 'hit_bat_path'),
      10,
    );
    final pdf = await skillProgramPdf(
      (await db.activeAthletes()).single,
      sessions.first,
      sessions.last,
      buildSkillProgram(sessions.first.values),
    );
    expect(pdf.length, greaterThan(1000));

    await db.deleteSkillGrading(sessions.first.sessionId);
    expect(
      groupGradings(await db.watchSkillGradesForAthlete(id).first),
      hasLength(1),
    );
    await db.close();
  });

  test('skill grades sync between two devices', () async {
    final pc = memoryDb();
    final phone = memoryDb();
    final ava = await pc.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    final session = await pc.addSkillGrading(
      athleteId: ava,
      gradedOn: DateTime(2026, 12, 8),
      scale: '20-80',
      grades: {'hit_bat_path': 45, 'thr_accuracy': 50},
    );
    var res = await mergeSnapshot(phone, await exportSnapshot(pc));
    expect(res.added, 3);
    final phoneAva = (await phone.activeAthletes()).single;
    expect(
      await phone.watchSkillGradesForAthlete(phoneAva.id).first,
      hasLength(2),
    );

    await Future<void>.delayed(const Duration(milliseconds: 5));
    await pc.deleteSkillGrading(session);
    res = await mergeSnapshot(phone, await exportSnapshot(pc));
    expect(res.updated, 2);
    expect(await phone.watchSkillGradesForAthlete(phoneAva.id).first, isEmpty);
    await pc.close();
    await phone.close();
  });
}
