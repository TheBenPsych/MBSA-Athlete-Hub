import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/export/csv_export.dart';
import 'package:mbsa_athlete_hub/export/pdf_reports.dart';
import 'package:mbsa_athlete_hub/fms/fms.dart';
import 'package:mbsa_athlete_hub/security/pin_service.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  group('PIN', () {
    test('off by default, then set, verify, change and turn off', () async {
      final pin = PinService(db);
      expect(await pin.isEnabled(), isFalse);
      final code = await pin.setPin('2468');
      expect(code, matches(RegExp(r'^[A-Z0-9]{4}-[A-Z0-9]{4}$')));
      expect(await pin.isEnabled(), isTrue);
      expect(await pin.verify('2468'), isTrue);
      expect(await pin.verify('1111'), isFalse);
      // The PIN is never stored as plain text.
      expect(await db.getSetting('pin_hash'), isNot(contains('2468')));
      expect(await pin.verifyRecovery(code.toLowerCase()), isTrue);
      expect(await pin.verifyRecovery('AAAA-AAAA'), isFalse);
      await pin.changePin('13579');
      expect(await pin.verify('13579'), isTrue);
      expect(await pin.verifyRecovery(code), isTrue);
      await pin.disable();
      expect(await pin.isEnabled(), isFalse);
    });

    test('valid PINs are 4 to 8 digits', () {
      expect(PinService.isValidPin('1234'), isTrue);
      expect(PinService.isValidPin('12345678'), isTrue);
      expect(PinService.isValidPin('123'), isFalse);
      expect(PinService.isValidPin('12a4'), isFalse);
    });
  });

  group('CSV', () {
    test('quotes commas and blocks formulas', () {
      final csv = toCsv([
        ['a,b', 'say "hi"', '=SUM(A1)', -4.5, null],
      ]);
      expect(csv, '"a,b","say ""hi""",\'=SUM(A1),-4.5,\r\n');
    });

    test('results export names the athlete and test', () async {
      final id = await db.addAthlete(
        AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
      );
      await db.addTestResults([
        TestResultsCompanion.insert(
          athleteId: id,
          testId: 'pro_agility',
          value: 4.52,
          testedOn: DateTime(2026, 12, 1),
        ),
      ]);
      final csv = resultsCsv(await db.allAthletes(), await db.allResults());
      expect(csv, contains('2026-12-01,Ava,Lopez,5-10-5 pro agility'));
      expect(csv, contains('4.52,s'));
    });
  });

  test('PDF reports build', () async {
    final id = await db.addAthlete(
      AthletesCompanion.insert(firstName: 'Ava', lastName: 'Lopez'),
    );
    await db.addTestResults([
      TestResultsCompanion.insert(
        athleteId: id,
        testId: 'exit_velo',
        value: 74.6,
        testedOn: DateTime(2026, 12, 1),
      ),
    ]);
    const scores = FmsScores(
      deepSquat: 2,
      hurdleStepL: 2,
      hurdleStepR: 2,
      inlineLungeL: 2,
      inlineLungeR: 2,
      shoulderMobilityL: 1,
      shoulderMobilityR: 2,
      aslrL: 2,
      aslrR: 2,
      trunkStabilityPushUp: 3,
      rotaryStabilityL: 2,
      rotaryStabilityR: 2,
    );
    final fmsId = await db.addFmsScreen(
      fmsCompanion(athleteId: id, screenedOn: DateTime(2026, 12, 2), s: scores),
    );
    final a = (await db.allAthletes()).single;
    final report = await athleteReportPdf(
      a,
      await db.resultsForAthlete(id),
      await db.fmsForAthlete(id),
    );
    expect(String.fromCharCodes(report.take(4)), '%PDF');
    final program = await fmsProgramPdf(a, await db.getFmsScreen(fmsId));
    expect(program.length, greaterThan(1000));
  });
}
