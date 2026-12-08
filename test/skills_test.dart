import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/export/pdf_reports.dart';
import 'package:mbsa_athlete_hub/fms/fms.dart';
import 'package:mbsa_athlete_hub/skills/grading.dart';
import 'package:mbsa_athlete_hub/skills/sessions.dart';
import 'package:mbsa_athlete_hub/skills/skill_library.dart';
import 'package:mbsa_athlete_hub/sync/sync_data.dart';
import 'package:sqlite3/sqlite3.dart';

import 'batch2_test.dart' show dropVersion5;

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

  test(
    'score sheet: per-side shoulder clearing, ankle flags, comments',
    () async {
      final db = memoryDb();
      final id = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      const scores = FmsScores(
        deepSquat: 2,
        hurdleStepL: 2,
        hurdleStepR: 2,
        inlineLungeL: 2,
        inlineLungeR: 3,
        shoulderMobilityL: 3,
        shoulderMobilityR: 3,
        aslrL: 2,
        aslrR: 2,
        trunkStabilityPushUp: 2,
        rotaryStabilityL: 2,
        rotaryStabilityR: 2,
        ankleClearingPainR: true,
        ankleMobilityL: 'red',
      );
      final screenId = await db.addFmsScreen(
        fmsCompanion(
          athleteId: id,
          screenedOn: DateTime(2026, 12, 8),
          s: scores,
          shoulderClearingPainL: false,
          shoulderClearingPainR: true,
          tibiaHeight: 18.5,
          handLength: 7.5,
          comments: {FmsTest.deepSquat: 'Heels rise'},
        ),
      );
      final saved = await db.getFmsScreen(screenId);
      expect(saved.shoulderClearingPain, isTrue);
      expect(saved.comment(FmsTest.deepSquat), 'Heels rise');
      final s = saved.toScores();
      expect(s.score(FmsTest.shoulderMobility), 0);
      // Ankle pain does not change the lunge score.
      expect(s.score(FmsTest.inlineLunge), 2);
      final flags = fmsFlags(s).map((f) => f.message).join('\n');
      expect(flags, contains('right ankle clearing'));
      expect(flags, contains('Left ankle mobility is red'));
      final pdf = await fmsProgramPdf(
        (await db.activeAthletes()).single,
        saved,
      );
      expect(pdf.length, greaterThan(1000));
      await db.close();
    },
  );

  test(
    'upgrading from version 4 keeps FMS screens and adds the fields',
    () async {
      final dir = await Directory.systemTemp.createTemp('mbsa');
      final file = File('${dir.path}/v4.sqlite');
      var db = AppDatabase(NativeDatabase(file));
      final id = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.customStatement(
        'INSERT INTO fms_screens (athlete_id, screened_on, deep_squat, '
        'hurdle_step_l, hurdle_step_r, inline_lunge_l, inline_lunge_r, '
        'shoulder_mobility_l, shoulder_mobility_r, aslr_l, aslr_r, '
        'trunk_stability_push_up, rotary_stability_l, rotary_stability_r, '
        'shoulder_clearing_pain, sync_id, changed_at) VALUES '
        "($id, 1765152000, 2, 2, 2, 2, 2, 3, 3, 2, 2, 2, 2, 2, 1, 'abc', 1)",
      );
      await db.close();
      final raw = sqlite3.open(file.path);
      dropVersion5(raw);
      raw.execute('PRAGMA user_version = 4;');
      raw.close();

      db = AppDatabase(NativeDatabase(file));
      final screen = (await db.allFmsScreens()).single;
      expect(screen.shoulderClearingPain, isTrue);
      expect(screen.shoulderClearingPainL, isNull);
      expect(screen.toScores().score(FmsTest.shoulderMobility), 0);
      expect(screen.comment(FmsTest.deepSquat), '');
      expect((await db.activeAthletes()).single.sex, isNull);
      await db.close();
      await dir.delete(recursive: true);
    },
  );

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
