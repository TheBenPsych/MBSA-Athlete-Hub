/// Movement screen scoring (FMS-style).
///
/// Seven tests are scored 0 to 3. Tests done on both sides keep the left
/// and right scores; the test score is the lower of the two. Three clearing
/// tests check for pain: pain on a clearing test makes the matching test 0.
library;

enum FmsTest {
  deepSquat('Deep squat', bilateral: false),
  hurdleStep('Hurdle step', bilateral: true),
  inlineLunge('Inline lunge', bilateral: true),
  shoulderMobility('Shoulder mobility', bilateral: true),
  activeStraightLegRaise('Active straight leg raise', bilateral: true),
  trunkStabilityPushUp('Trunk stability push-up', bilateral: false),
  rotaryStability('Rotary stability', bilateral: true);

  const FmsTest(this.label, {required this.bilateral});
  final String label;
  final bool bilateral;
}

/// The order to work on weak patterns: mobility first, then stability,
/// then the big movement patterns.
const List<FmsTest> kFmsPriorityOrder = [
  FmsTest.activeStraightLegRaise,
  FmsTest.shoulderMobility,
  FmsTest.rotaryStability,
  FmsTest.trunkStabilityPushUp,
  FmsTest.inlineLunge,
  FmsTest.hurdleStep,
  FmsTest.deepSquat,
];

/// One athlete's screen: raw scores as entered.
class FmsScores {
  const FmsScores({
    required this.deepSquat,
    required this.hurdleStepL,
    required this.hurdleStepR,
    required this.inlineLungeL,
    required this.inlineLungeR,
    required this.shoulderMobilityL,
    required this.shoulderMobilityR,
    required this.aslrL,
    required this.aslrR,
    required this.trunkStabilityPushUp,
    required this.rotaryStabilityL,
    required this.rotaryStabilityR,
    this.shoulderClearingPain = false,
    this.extensionClearingPain = false,
    this.flexionClearingPain = false,
    this.ankleClearingPainL = false,
    this.ankleClearingPainR = false,
    this.ankleMobilityL,
    this.ankleMobilityR,
  });

  final int deepSquat;
  final int hurdleStepL;
  final int hurdleStepR;
  final int inlineLungeL;
  final int inlineLungeR;
  final int shoulderMobilityL;
  final int shoulderMobilityR;
  final int aslrL;
  final int aslrR;
  final int trunkStabilityPushUp;
  final int rotaryStabilityL;
  final int rotaryStabilityR;

  /// Pain on the shoulder clearing test: shoulder mobility scores 0.
  final bool shoulderClearingPain;

  /// Pain on the spinal extension clearing test: push-up scores 0.
  final bool extensionClearingPain;

  /// Pain on the spinal flexion clearing test: rotary stability scores 0.
  final bool flexionClearingPain;

  /// Pain on the ankle clearing test (score sheet, under inline lunge).
  /// It does not change a score; it is a referral flag.
  final bool ankleClearingPainL;
  final bool ankleClearingPainR;

  /// Ankle clearing mobility: 'red', 'yellow' or 'green' (null = not done).
  final String? ankleMobilityL;
  final String? ankleMobilityR;

  /// Left and right raw scores for [t]. One-sided tests return the same
  /// number twice.
  (int left, int right) sides(FmsTest t) => switch (t) {
    FmsTest.deepSquat => (deepSquat, deepSquat),
    FmsTest.hurdleStep => (hurdleStepL, hurdleStepR),
    FmsTest.inlineLunge => (inlineLungeL, inlineLungeR),
    FmsTest.shoulderMobility => (shoulderMobilityL, shoulderMobilityR),
    FmsTest.activeStraightLegRaise => (aslrL, aslrR),
    FmsTest.trunkStabilityPushUp => (
      trunkStabilityPushUp,
      trunkStabilityPushUp,
    ),
    FmsTest.rotaryStability => (rotaryStabilityL, rotaryStabilityR),
  };

  /// True if a clearing test showed pain for [t].
  bool clearingPain(FmsTest t) => switch (t) {
    FmsTest.shoulderMobility => shoulderClearingPain,
    FmsTest.trunkStabilityPushUp => extensionClearingPain,
    FmsTest.rotaryStability => flexionClearingPain,
    _ => false,
  };

  /// Final 0 to 3 score for [t].
  int score(FmsTest t) {
    if (clearingPain(t)) return 0;
    final (l, r) = sides(t);
    return l < r ? l : r;
  }

  /// Total out of 21.
  int get total => FmsTest.values.fold(0, (sum, t) => sum + score(t));

  /// True if left and right differ on [t].
  bool isAsymmetric(FmsTest t) {
    if (!t.bilateral) return false;
    final (l, r) = sides(t);
    return l != r;
  }

  /// Tests with pain (score 0).
  List<FmsTest> get painful =>
      FmsTest.values.where((t) => score(t) == 0).toList();

  List<FmsTest> get asymmetries => FmsTest.values.where(isAsymmetric).toList();

  static bool isValidScore(int v) => v >= 0 && v <= 3;
}

/// Total at or below this is flagged.
const int kFmsLowTotal = 14;

enum FlagLevel { stop, caution, info }

class FmsFlag {
  const FmsFlag(this.level, this.message);
  final FlagLevel level;
  final String message;
}

List<FmsFlag> fmsFlags(FmsScores s) {
  final flags = <FmsFlag>[];
  for (final t in s.painful) {
    flags.add(
      FmsFlag(
        FlagLevel.stop,
        'Pain on ${t.label}. Refer to a medical professional and do not '
        'load this pattern until cleared.',
      ),
    );
  }
  for (final t in s.asymmetries) {
    final (l, r) = s.sides(t);
    flags.add(
      FmsFlag(
        FlagLevel.caution,
        '${t.label}: left $l, right $r. Work the weaker side first.',
      ),
    );
  }
  for (final (side, pain) in [
    ('left', s.ankleClearingPainL),
    ('right', s.ankleClearingPainR),
  ]) {
    if (pain) {
      flags.add(
        FmsFlag(
          FlagLevel.stop,
          'Pain on the $side ankle clearing test. Refer to a medical '
          'professional before loading lunges, squats or jumps.',
        ),
      );
    }
  }
  for (final (side, color) in [
    ('Left', s.ankleMobilityL),
    ('Right', s.ankleMobilityR),
  ]) {
    if (color == 'red') {
      flags.add(
        FmsFlag(
          FlagLevel.caution,
          '$side ankle mobility is red (limited). Add ankle mobility work '
          'before deep squats and lunges.',
        ),
      );
    } else if (color == 'yellow') {
      flags.add(
        FmsFlag(
          FlagLevel.info,
          '$side ankle mobility is yellow (borderline). Keep an eye on it.',
        ),
      );
    }
  }
  if (s.total <= kFmsLowTotal) {
    flags.add(
      FmsFlag(
        FlagLevel.caution,
        'Total ${s.total}/21 is $kFmsLowTotal or lower. Build movement '
        'quality before heavy loading.',
      ),
    );
  }
  if (flags.isEmpty) {
    flags.add(
      const FmsFlag(
        FlagLevel.info,
        'No pain, no left/right differences. Good to train normally.',
      ),
    );
  }
  return flags;
}

/// The patterns to work on, most important first (at most [max]).
///
/// Painful patterns are left out: they need a referral, not correctives.
/// After that, any test scored 1 or with a left/right difference is a
/// target, taken in [kFmsPriorityOrder]. If none, any test scored 2.
List<FmsTest> fmsFocus(FmsScores s, {int max = 2}) {
  final eligible = kFmsPriorityOrder.where((t) => s.score(t) > 0).toList();
  final primary = eligible
      .where((t) => s.score(t) == 1 || s.isAsymmetric(t))
      .toList();
  final pool = primary.isNotEmpty
      ? primary
      : eligible.where((t) => s.score(t) == 2).toList();
  return pool.take(max).toList();
}
