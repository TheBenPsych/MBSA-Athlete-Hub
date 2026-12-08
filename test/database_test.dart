import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  test('new database starts with baseball turned on', () async {
    final db = AppDatabase(NativeDatabase.memory());
    expect(await db.getEnabledSportIds(), ['baseball']);
    await db.close();
  });

  test('sports setting can be changed', () async {
    final db = AppDatabase(NativeDatabase.memory());
    await db.setEnabledSportIds(['baseball', 'softball']);
    expect(await db.getEnabledSportIds(), ['baseball', 'softball']);
    await db.close();
  });

  test('upgrading from version 0.1 keeps settings and adds tables', () async {
    final dir = await Directory.systemTemp.createTemp('mbsa');
    final file = File('${dir.path}/v1.sqlite');
    // Build a database exactly like version 0.1 left it.
    final raw = sqlite3.open(file.path);
    raw.execute(
      'CREATE TABLE app_settings (key TEXT NOT NULL, value TEXT NOT NULL, '
      'PRIMARY KEY (key));',
    );
    raw.execute(
      "INSERT INTO app_settings VALUES ('enabled_sports', 'baseball,softball');",
    );
    raw.execute('PRAGMA user_version = 1;');
    raw.close();

    final db = AppDatabase(NativeDatabase(file));
    expect(await db.getEnabledSportIds(), ['baseball', 'softball']);
    final id = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Sam', lastName: 'Rivera'),
    );
    expect(id, greaterThan(0));
    await db.close();
    await dir.delete(recursive: true);
  });

  test('athletes, results and archive', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final id = await db.addAthlete(
      AthletesCompanion.insert(
        firstName: 'Ava',
        lastName: 'Lopez',
        positions: const Value('SS,P'),
      ),
    );
    await db.addTestResults([
      TestResultsCompanion.insert(
        athleteId: id,
        testId: 'sprint_30yd',
        value: 4.1,
        testedOn: DateTime(2026, 12, 1),
      ),
    ]);
    expect(await db.resultsForTest('sprint_30yd'), hasLength(1));
    await db.setArchived(id, true);
    expect(await db.activeAthletes(), isEmpty);
    await db.close();
  });
}
