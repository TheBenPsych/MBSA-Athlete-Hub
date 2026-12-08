import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/fms/fms.dart';
import 'package:mbsa_athlete_hub/fms/fms_program.dart';

FmsScores scores({
  int ds = 2,
  int hsL = 2,
  int hsR = 2,
  int ilL = 2,
  int ilR = 2,
  int smL = 2,
  int smR = 2,
  int aL = 2,
  int aR = 2,
  int tp = 2,
  int rsL = 2,
  int rsR = 2,
  bool shoulderPain = false,
  bool extPain = false,
  bool flexPain = false,
}) => FmsScores(
  deepSquat: ds,
  hurdleStepL: hsL,
  hurdleStepR: hsR,
  inlineLungeL: ilL,
  inlineLungeR: ilR,
  shoulderMobilityL: smL,
  shoulderMobilityR: smR,
  aslrL: aL,
  aslrR: aR,
  trunkStabilityPushUp: tp,
  rotaryStabilityL: rsL,
  rotaryStabilityR: rsR,
  shoulderClearingPain: shoulderPain,
  extensionClearingPain: extPain,
  flexionClearingPain: flexPain,
);

void main() {
  test('all 2s total 14 and get the low-total flag', () {
    final s = scores();
    expect(s.total, 14);
    expect(fmsFlags(s).any((f) => f.message.contains('14 or lower')), isTrue);
  });

  test('bilateral test uses the lower side', () {
    final s = scores(hsL: 3, hsR: 1);
    expect(s.score(FmsTest.hurdleStep), 1);
    expect(s.isAsymmetric(FmsTest.hurdleStep), isTrue);
  });

  test('clearing pain makes the matching test 0', () {
    final s = scores(smL: 3, smR: 3, shoulderPain: true, flexPain: true);
    expect(s.score(FmsTest.shoulderMobility), 0);
    expect(s.score(FmsTest.rotaryStability), 0);
    expect(s.painful, contains(FmsTest.shoulderMobility));
    expect(fmsFlags(s).first.level, FlagLevel.stop);
  });

  test('focus follows mobility-first order and skips painful tests', () {
    final s = scores(ds: 1, aL: 1, aR: 2, smL: 0);
    // Shoulder has pain (0) so it is skipped; ASLR comes before squat.
    expect(fmsFocus(s), [FmsTest.activeStraightLegRaise, FmsTest.deepSquat]);
  });

  test('no 1s or asymmetries falls back to 2s', () {
    final s = scores(ds: 3, hsL: 3, hsR: 3, ilL: 3, ilR: 3, tp: 3);
    expect(fmsFocus(s), [
      FmsTest.activeStraightLegRaise,
      FmsTest.shoulderMobility,
    ]);
  });

  test('perfect screen has no focus and no swaps', () {
    final s = scores(
      ds: 3,
      hsL: 3,
      hsR: 3,
      ilL: 3,
      ilR: 3,
      smL: 3,
      smR: 3,
      aL: 3,
      aR: 3,
      tp: 3,
      rsL: 3,
      rsR: 3,
    );
    expect(s.total, 21);
    final p = buildFmsProgram(s);
    expect(p.focus, isEmpty);
    expect(p.swaps, isEmpty);
    expect(p.weeks, hasLength(4));
  });

  test('low squat swaps out heavy back squat', () {
    final p = buildFmsProgram(scores(ds: 1));
    expect(p.swaps.map((w) => w.avoid), contains('Heavy back squat'));
    expect(p.focus.first, FmsTest.deepSquat);
    expect(p.weeks.first.blocks[1].exercises, isNotEmpty);
  });

  test('every pattern has correctives for both phases', () {
    for (final t in FmsTest.values) {
      expect(kCorrectives[t]!.mobility, isNotEmpty, reason: t.label);
      expect(kCorrectives[t]!.stability, isNotEmpty, reason: t.label);
    }
  });
}
