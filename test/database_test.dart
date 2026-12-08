import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/data/database.dart';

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
}
