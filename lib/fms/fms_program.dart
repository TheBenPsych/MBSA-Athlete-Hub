import 'fms.dart';

/// One exercise line in a program.
class ProgramExercise {
  const ProgramExercise(this.name, this.dose, {this.note});
  final String name;
  final String dose;
  final String? note;
}

class ProgramBlock {
  const ProgramBlock(this.title, this.exercises, {this.note});
  final String title;
  final String? note;
  final List<ProgramExercise> exercises;
}

class ProgramWeek {
  const ProgramWeek(this.week, this.focus, this.blocks);
  final int week;
  final String focus;
  final List<ProgramBlock> blocks;
}

/// A lift to avoid and what to do instead.
class LiftSwap {
  const LiftSwap(this.avoid, this.instead, this.reason);
  final String avoid;
  final String instead;
  final String reason;
}

class FmsProgram {
  const FmsProgram({
    required this.focus,
    required this.swaps,
    required this.weeks,
    required this.summary,
  });

  final List<FmsTest> focus;
  final List<LiftSwap> swaps;
  final List<ProgramWeek> weeks;
  final String summary;
}

/// Corrective drills for each pattern: [mobility] for weeks 1-2,
/// [stability] for weeks 3-4. Edit these to match how MBSA coaches.
class Correctives {
  const Correctives(this.mobility, this.stability);
  final List<ProgramExercise> mobility;
  final List<ProgramExercise> stability;
}

const Map<FmsTest, Correctives> kCorrectives = {
  FmsTest.activeStraightLegRaise: Correctives(
    [
      ProgramExercise('Active leg lowering with strap', '2 x 8 each side'),
      ProgramExercise('Supine hamstring floss', '2 x 10 each side'),
      ProgramExercise('Toe-touch progression (heels elevated)', '2 x 8'),
    ],
    [
      ProgramExercise('Leg lowering, no strap', '3 x 8 each side'),
      ProgramExercise('Single-leg RDL to a box (bodyweight)', '3 x 6 each'),
      ProgramExercise('Dead bug', '3 x 8 each side'),
    ],
  ),
  FmsTest.shoulderMobility: Correctives(
    [
      ProgramExercise('Open book T-spine rotation', '2 x 8 each side'),
      ProgramExercise('Quadruped T-spine rotation', '2 x 8 each side'),
      ProgramExercise('Sleeper stretch (gentle)', '2 x 30s each side'),
    ],
    [
      ProgramExercise('Wall slides with lift-off', '3 x 10'),
      ProgramExercise('Half-kneeling band pull-apart', '3 x 12'),
      ProgramExercise('Prone Y-T-W', '2 x 8 each letter'),
    ],
  ),
  FmsTest.rotaryStability: Correctives(
    [
      ProgramExercise('Quadruped rock-back', '2 x 10'),
      ProgramExercise('Bird dog (hands and knees)', '2 x 8 each side'),
    ],
    [
      ProgramExercise('Bird dog with 3s hold', '3 x 6 each side'),
      ProgramExercise('Half-kneeling Pallof press', '3 x 8 each side'),
      ProgramExercise('Bear crawl hold', '3 x 20s'),
    ],
  ),
  FmsTest.trunkStabilityPushUp: Correctives(
    [
      ProgramExercise('Front plank', '3 x 20s'),
      ProgramExercise(
        'Hands-elevated push-up',
        '2 x 8',
        note: 'Body in one line',
      ),
    ],
    [
      ProgramExercise('Plank with shoulder taps', '3 x 10 each side'),
      ProgramExercise('Push-up, lowering hands each week', '3 x 8'),
      ProgramExercise('Dead bug with band pull-down', '3 x 8 each side'),
    ],
  ),
  FmsTest.inlineLunge: Correctives(
    [
      ProgramExercise('Half-kneeling hip flexor stretch', '2 x 30s each side'),
      ProgramExercise('Half-kneeling ankle rocks', '2 x 10 each side'),
    ],
    [
      ProgramExercise('Split squat (dowel on back)', '3 x 6 each side'),
      ProgramExercise('Half-kneeling chop and lift', '3 x 8 each side'),
      ProgramExercise('Reverse lunge to balance', '3 x 6 each side'),
    ],
  ),
  FmsTest.hurdleStep: Correctives(
    [
      ProgramExercise('Standing hip CARs', '2 x 5 each side'),
      ProgramExercise('90/90 hip switches', '2 x 8'),
    ],
    [
      ProgramExercise('Single-leg balance, knee up, 20s', '3 x each side'),
      ProgramExercise('Mini-hurdle step-overs (slow)', '3 x 6 each side'),
      ProgramExercise('Step-up with knee drive', '3 x 6 each side'),
    ],
  ),
  FmsTest.deepSquat: Correctives(
    [
      ProgramExercise('Ankle dorsiflexion wall rocks', '2 x 10 each side'),
      ProgramExercise('Squat-to-stand toe grab', '2 x 8'),
      ProgramExercise('Goblet squat hold at bottom', '2 x 20s'),
    ],
    [
      ProgramExercise('Goblet squat to box', '3 x 8'),
      ProgramExercise('Overhead dowel squat (heels elevated)', '3 x 6'),
      ProgramExercise('Cossack squat', '2 x 5 each side'),
    ],
  ),
};

const _generalWarmUp = [
  ProgramExercise('Easy jog or skips', '3 min'),
  ProgramExercise('World\'s greatest stretch', '1 x 5 each side'),
  ProgramExercise('Glute bridge', '1 x 10'),
];

/// Lifts to avoid for a low score (0 or 1) on each pattern.
List<LiftSwap> fmsLiftSwaps(FmsScores s) {
  final swaps = <LiftSwap>[];
  bool low(FmsTest t) => s.score(t) <= 1;
  if (low(FmsTest.deepSquat)) {
    swaps.add(
      const LiftSwap(
        'Heavy back squat',
        'Goblet squat or box squat',
        'Deep squat scored low',
      ),
    );
  }
  if (low(FmsTest.activeStraightLegRaise)) {
    swaps.add(
      const LiftSwap(
        'Deadlift from the floor',
        'Trap bar deadlift (high handles) or RDL to a box',
        'Leg raise scored low',
      ),
    );
  }
  if (low(FmsTest.shoulderMobility)) {
    swaps.add(
      const LiftSwap(
        'Overhead pressing',
        'Landmine press',
        'Shoulder mobility scored low',
      ),
    );
  }
  if (low(FmsTest.trunkStabilityPushUp) || low(FmsTest.rotaryStability)) {
    swaps.add(
      const LiftSwap(
        'Heavy loaded carries and max-effort lifts',
        'Lighter loads with a 3s pause, focus on bracing',
        'Core stability scored low',
      ),
    );
  }
  if (low(FmsTest.inlineLunge) || low(FmsTest.hurdleStep)) {
    swaps.add(
      const LiftSwap(
        'Loaded walking lunges',
        'Split squat (bodyweight or light dumbbells)',
        'Single-leg pattern scored low',
      ),
    );
  }
  return swaps;
}

/// Builds a 4-week corrective plan from a screen.
FmsProgram buildFmsProgram(FmsScores s) {
  final focus = fmsFocus(s);
  final swaps = fmsLiftSwaps(s);

  if (s.painful.isNotEmpty && focus.isEmpty) {
    return FmsProgram(
      focus: const [],
      swaps: swaps,
      weeks: const [],
      summary:
          'Pain was found. Refer out before starting a corrective program.',
    );
  }

  List<ProgramBlock> blocksFor({required bool stabilityPhase}) {
    final correctives = <ProgramExercise>[
      for (final t in focus)
        ...(stabilityPhase
            ? kCorrectives[t]!.stability
            : kCorrectives[t]!.mobility),
    ];
    return [
      const ProgramBlock('Warm-up', _generalWarmUp),
      ProgramBlock(
        stabilityPhase ? 'Correctives: control' : 'Correctives: mobility',
        correctives,
        note: focus.isEmpty
            ? null
            : 'Focus: ${focus.map((t) => t.label).join(', ')}',
      ),
      ProgramBlock(
        'Strength',
        const [
          ProgramExercise('Main lower-body lift', '3 x 5'),
          ProgramExercise('Main upper-body pull', '3 x 8'),
          ProgramExercise('Main upper-body push', '3 x 8'),
        ],
        note: swaps.isEmpty
            ? 'Train normally.'
            : 'Use the lift swaps listed above.',
      ),
    ];
  }

  final weeks = [
    ProgramWeek(
      1,
      'Learn the drills, easy effort',
      blocksFor(stabilityPhase: false),
    ),
    ProgramWeek(
      2,
      'Same drills, smoother reps',
      blocksFor(stabilityPhase: false),
    ),
    ProgramWeek(
      3,
      'Add control and stability',
      blocksFor(stabilityPhase: true),
    ),
    ProgramWeek(
      4,
      'Own it, then re-screen at the end of the week',
      blocksFor(stabilityPhase: true),
    ),
  ];

  final summary = focus.isEmpty
      ? 'No weak patterns found. Keep the warm-up and train normally.'
      : 'Main focus: ${focus.map((t) => t.label).join(' and ')}. '
            'Train 2 to 3 days a week, then re-screen after week 4.';

  return FmsProgram(focus: focus, swaps: swaps, weeks: weeks, summary: summary);
}
