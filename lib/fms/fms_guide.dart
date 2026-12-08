import 'fms.dart';

/// Plain-language explanations of each movement screen test.
/// Written for coaches, parents and athletes who are new to screening.
class FmsTestInfo {
  const FmsTestInfo({
    required this.checks,
    required this.howTo,
    required this.score3,
    required this.score2,
    required this.score1,
    required this.whyItMatters,
  });

  /// What the test looks at, in one or two sentences.
  final String checks;

  /// Short setup and how the athlete moves.
  final String howTo;

  /// What each score looks like. 0 is always pain.
  final String score3;
  final String score2;
  final String score1;

  /// Why a baseball or softball player should care.
  final String whyItMatters;
}

const String kScore0 =
    'Pain anywhere during the test. Stop, score 0, and refer to a medical '
    'professional.';

const Map<FmsTest, FmsTestInfo> kFmsGuide = {
  FmsTest.deepSquat: FmsTestInfo(
    checks:
        'Whether the hips, knees, ankles, upper back and shoulders can all '
        'work together to sit into a deep, balanced squat.',
    howTo:
        'Feet about shoulder width, a dowel held overhead with arms straight. '
        'Squat as deep as possible, keeping heels down and the dowel overhead.',
    score3:
        'Heels stay down, thighs go below the knees, torso stays upright '
        'and the dowel stays over the feet.',
    score2: 'Can only do the score-3 squat with the heels raised on a board.',
    score1: 'Cannot reach a good squat even with the heels raised.',
    whyItMatters:
        'Catchers live in a deep squat, and every hitter and fielder needs '
        'hips and ankles that bend freely to stay low and load into the legs.',
  ),
  FmsTest.hurdleStep: FmsTestInfo(
    checks:
        'Balance on one leg while the other hip lifts and steps over a '
        'hurdle, without the body tipping or twisting.',
    howTo:
        'Stand behind a string set to shin height, dowel across the '
        'shoulders. Step one foot over, touch the heel, and return. '
        'Score each leg.',
    score3:
        'Hips, knees and ankles stay in line, the body stays tall and still, '
        'and the dowel stays level.',
    score2:
        'Completes the step but with some wobble, leaning, or the knee or '
        'foot drifting out of line.',
    score1: 'Touches the hurdle, loses balance, or cannot complete the step.',
    whyItMatters:
        'Pitching, hitting and running all happen on one leg at a time. '
        'This shows if a player can stay stable on the stance leg.',
  ),
  FmsTest.inlineLunge: FmsTestInfo(
    checks:
        'Control of the hips and trunk in a split stance, with the feet '
        'lined up heel to toe, plus ankle and hip flexibility.',
    howTo:
        'Feet on a straight line, one in front of the other. Dowel held '
        'behind the back touching the head, upper back and tailbone. Lower '
        'the back knee to touch behind the front heel. Score each side.',
    score3:
        'The dowel keeps all three contact points, the torso stays upright '
        'and the knee touches behind the heel.',
    score2:
        'Completes the lunge but the dowel loses contact, the torso leans '
        'or the feet do not stay on the line.',
    score1: 'Loses balance or cannot complete the lunge.',
    whyItMatters:
        'The stride into a pitch or swing is a narrow split stance. Players '
        'who cannot control it leak power and stress the hips and lower back.',
  ),
  FmsTest.shoulderMobility: FmsTestInfo(
    checks:
        'How far each shoulder can reach up and over and down and behind, '
        'plus how well the upper back moves.',
    howTo:
        'Make fists with thumbs inside. In one smooth motion, reach one fist '
        'over the shoulder and the other up the back. Measure the gap '
        'between the fists against the athlete\'s hand length. Score each '
        'side (named by the arm on top).',
    score3: 'Fists end up within one hand length of each other.',
    score2: 'Fists end up within one and a half hand lengths.',
    score1: 'Fists are more than one and a half hand lengths apart.',
    whyItMatters:
        'Throwing needs the shoulder and upper back to move freely. Limited '
        'shoulder range often shows up as elbow or shoulder soreness.',
  ),
  FmsTest.activeStraightLegRaise: FmsTestInfo(
    checks:
        'How high one leg can lift while the other leg stays flat, which '
        'shows hamstring flexibility and core control together.',
    howTo:
        'Lie on the back, arms at the sides, a board under the knees. Lift '
        'one straight leg as high as possible while the other stays down. '
        'Note where the ankle of the raised leg lines up on the down leg. '
        'Score each side.',
    score3: 'The raised ankle passes the middle of the down thigh.',
    score2: 'The raised ankle lands between mid-thigh and the knee.',
    score1: 'The raised ankle stays below the knee.',
    whyItMatters:
        'Sprinting, fielding ground balls and a long stride all need the '
        'hamstrings to lengthen while the core holds the pelvis still.',
  ),
  FmsTest.trunkStabilityPushUp: FmsTestInfo(
    checks:
        'Whether the trunk stays rigid as one unit while the arms push the '
        'body up, without the hips sagging or lagging.',
    howTo:
        'Lie face down, hands shoulder width. The harder position has the '
        'hands higher (up by the forehead); the easier one has them lower '
        '(by the chin). Start position depends on age and sex, as set in '
        'your screening training. Push up so the whole body rises together.',
    score3: 'Rises as one solid piece with the hands in the harder position.',
    score2:
        'Rises as one solid piece only with the hands in the easier position.',
    score1: 'Cannot rise as one piece even in the easier position.',
    whyItMatters:
        'Power from the legs has to pass through the core to the bat or ball. '
        'A trunk that bends under load loses speed and strains the back.',
  ),
  FmsTest.rotaryStability: FmsTestInfo(
    checks:
        'Control of the trunk while the arms and legs move in opposite '
        'directions, the core skill behind rotation.',
    howTo:
        'On hands and knees over a board. Reach the opposite arm and leg out '
        'and bring the elbow to the knee. If that is not possible, try the '
        'same-side arm and leg. Score each side.',
    score3: 'Does the harder same-side arm and leg rep with control.',
    score2: 'Does the opposite arm and leg rep with control.',
    score1: 'Cannot do the opposite arm and leg rep with control.',
    whyItMatters:
        'Hitting and throwing are rotation. Players need a stable core to '
        'turn fast without twisting the lower back.',
  ),
};

/// Clearing tests: quick pain checks done after the main tests.
class ClearingInfo {
  const ClearingInfo(this.name, this.affects, this.howTo);
  final String name;
  final FmsTest affects;
  final String howTo;
}

const List<ClearingInfo> kClearingTests = [
  ClearingInfo(
    'Shoulder clearing',
    FmsTest.shoulderMobility,
    'Place a palm on the opposite shoulder and lift the elbow as high as '
        'possible. Pain means shoulder mobility scores 0.',
  ),
  ClearingInfo(
    'Spinal extension clearing',
    FmsTest.trunkStabilityPushUp,
    'Lie face down and press the chest up with the hips staying on the floor. '
        'Pain means the trunk stability push-up scores 0.',
  ),
  ClearingInfo(
    'Spinal flexion clearing',
    FmsTest.rotaryStability,
    'From hands and knees, sit back onto the heels and reach the arms '
        'forward. Pain means rotary stability scores 0.',
  ),
];

/// Short intro shown at the top of the guide.
const String kFmsIntro =
    'A movement screen is a quick check of how well an athlete moves, not '
    'how strong or fast they are. Seven tests look at mobility (how far '
    'joints move) and stability (how well the body controls that movement). '
    'Each test is scored from 0 to 3. The total is out of 21.';

const List<(String, String)> kFmsScoreKey = [
  ('3', 'Does the movement cleanly, as described.'),
  ('2', 'Gets it done, but with a compensation (wobble, lean, heel lift).'),
  ('1', 'Cannot do the movement.'),
  ('0', 'Pain at any point. Refer out and do not train that pattern.'),
];

const List<String> kFmsReadingTheResults = [
  'Left and right sides are scored separately. The lower side counts.',
  'A difference between left and right is worth fixing first, even if both '
      'scores are 2 or 3.',
  'A total of 14 or lower suggests building movement quality before heavy '
      'loading.',
  'The program works on the lowest scores in a set order: leg raise and '
      'shoulder first (mobility), then core control, then the bigger '
      'patterns (lunge, hurdle step, squat).',
  'Re-screen after about 4 weeks to see what changed.',
];

const String kFmsDisclaimer =
    'This guide helps coaches and families understand the screen. It is not '
    'medical advice and does not replace an evaluation by a licensed '
    'professional.';
