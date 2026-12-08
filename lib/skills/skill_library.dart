/// Skills the coach can grade, grouped into areas, with drills for each.
///
/// Ids are saved in the database: never change an existing id. To add a
/// skill, add an entry. Drill text is original to MBSA Athlete Hub.
library;

/// A drill that works on one skill.
class Drill {
  const Drill(this.name, this.how);

  final String name;

  /// One or two sentences: what to do and what to watch.
  final String how;
}

/// One gradable skill, for example "Bat path".
class SkillDef {
  const SkillDef({
    required this.id,
    required this.name,
    required this.lookFor,
    required this.drills,
    this.sports = const {'baseball', 'softball'},
  });

  final String id;
  final String name;

  /// What a good grade looks like, shown under the name.
  final String lookFor;

  /// First drill builds the technique; second puts it under game speed.
  final List<Drill> drills;

  /// Sports this skill applies to.
  final Set<String> sports;
}

/// A group of skills, for example Hitting.
class SkillArea {
  const SkillArea({
    required this.id,
    required this.name,
    required this.skills,
    this.sports = const {'baseball', 'softball'},
  });

  final String id;
  final String name;
  final List<SkillDef> skills;
  final Set<String> sports;

  /// The skills that apply to [sportId].
  List<SkillDef> skillsFor(String sportId) =>
      skills.where((s) => s.sports.contains(sportId)).toList();
}

const _baseball = {'baseball'};
const _softball = {'softball'};

const List<SkillArea> kSkillAreas = [
  SkillArea(
    id: 'hitting',
    name: 'Hitting',
    skills: [
      SkillDef(
        id: 'hit_stance_load',
        name: 'Stance and load',
        lookFor:
            'Balanced, athletic stance; loads back on time without '
            'drifting or dropping the hands.',
        drills: [
          Drill(
            'Mirror load',
            'Take 15 slow loads in front of a mirror or phone camera. Pause '
                'at the top of each one and check weight on the back inside '
                'thigh and hands at shoulder height.',
          ),
          Drill(
            'Front-toss rhythm',
            'Front toss at a steady pace. The hitter starts the load when the '
                'tosser\'s arm starts back, so the foot is down before the '
                'ball is released.',
          ),
        ],
      ),
      SkillDef(
        id: 'hit_bat_path',
        name: 'Bat path',
        lookFor:
            'Barrel gets on plane early and stays through the zone; '
            'hands stay inside the ball.',
        drills: [
          Drill(
            'Two-tee line',
            'Set one tee at the front of the plate and a second tee a bat '
                'length in front of it. Hit the first ball so it carries '
                'over the second tee without touching it.',
          ),
          Drill(
            'Inside-pitch tee',
            'Tee set on the inner edge, slightly in front. Ten swings driving '
                'it to the pull side gap without rolling over or casting '
                'the hands.',
          ),
        ],
      ),
      SkillDef(
        id: 'hit_timing',
        name: 'Timing',
        lookFor: 'Front foot down on time; adjusts to speed changes.',
        drills: [
          Drill(
            'Call-out toss',
            'Mix firm and soft front tosses. The hitter says "now" out loud '
                'at the moment the front foot should land, then swings only '
                'at strikes.',
          ),
          Drill(
            'Short-distance machine',
            'Pitching machine moved closer to raise the reaction speed. Three '
                'rounds of eight: first just tracking, then swinging.',
          ),
        ],
      ),
      SkillDef(
        id: 'hit_approach',
        name: 'Pitch recognition and approach',
        lookFor: 'Swings at strikes, takes balls, has a plan for the count.',
        drills: [
          Drill(
            'Colored-dot toss',
            'Mark balls with two colors. The tosser calls a color before each '
                'pitch; the hitter swings only at that color.',
          ),
          Drill(
            'Count game',
            'Live at-bats where every round starts at a different count '
                '(0-2, 2-0, 3-2). The hitter says the plan before each pitch.',
          ),
        ],
      ),
      SkillDef(
        id: 'hit_power',
        name: 'Power (separation)',
        lookFor:
            'Hips start before shoulders; strong back-leg drive and a '
            'firm front side.',
        drills: [
          Drill(
            'Step-back swing',
            'Back foot steps behind the front foot, then the hitter strides '
                'and swings. Builds a strong push from the back leg.',
          ),
          Drill(
            'Med ball side toss',
            'Three sets of six rotational throws into a wall from a hitting '
                'stance, hips leading the shoulders.',
          ),
        ],
      ),
      SkillDef(
        id: 'hit_bunt',
        name: 'Bunting and short game',
        lookFor: 'Squares or pivots early, bat angle up, deadens the ball.',
        drills: [
          Drill(
            'Target bunt',
            'Place two cones up each baseline. Ten bunts to each side; the '
                'ball must stop between the cone and the line.',
          ),
          Drill(
            'Late-show bunt',
            'Show bunt late from the full stance off live arms, scoring one '
                'point per bunt that lands in the target.',
          ),
        ],
      ),
      SkillDef(
        id: 'hit_slap',
        name: 'Slapping',
        sports: _softball,
        lookFor:
            'Crossover step on time, stays on top of the ball, can '
            'mix soft and hard slaps.',
        drills: [
          Drill(
            'Crossover footwork',
            'Without a ball, 15 reps of the jab-crossover step toward the '
                'pitcher, finishing with the bat out front and head still.',
          ),
          Drill(
            'Slap-to-zone',
            'Front toss with targets at short and third. The coach calls '
                'soft slap, hard slap or bunt as the toss is released.',
          ),
        ],
      ),
    ],
  ),
  SkillArea(
    id: 'throwing',
    name: 'Throwing',
    skills: [
      SkillDef(
        id: 'thr_arm_action',
        name: 'Arm action and grip',
        lookFor:
            'Four-seam grip, smooth path up, elbow at or above the '
            'shoulder at release.',
        drills: [
          Drill(
            'Knee throws',
            'From one knee at 20 feet, 15 throws focusing on the grip and a '
                'clean arm path to a partner\'s chest.',
          ),
          Drill(
            'Quick four-seam',
            'Partner rolls a ball; fielder finds a four-seam grip in the glove '
                'before throwing. Count clean grips out of ten.',
          ),
        ],
      ),
      SkillDef(
        id: 'thr_footwork',
        name: 'Footwork and direction',
        lookFor:
            'Shoulders and feet line up to the target; front side '
            'leads.',
        drills: [
          Drill(
            'Line throws',
            'Stand on a chalk line pointing to the partner. Feet and front '
                'shoulder stay on the line through the throw.',
          ),
          Drill(
            'Crow hop series',
            'Ten crow-hop throws at 90 feet, landing on a line and following '
                'through toward the target.',
          ),
        ],
      ),
      SkillDef(
        id: 'thr_accuracy',
        name: 'Accuracy',
        lookFor: 'Hits the chest target from different distances.',
        drills: [
          Drill(
            'Target game',
            'Partner holds the glove at the chest. Score 2 for the glove, 1 '
                'for the body. First to 15 points, moving back after each '
                'round.',
          ),
          Drill(
            'Throws on the move',
            'Field a roller to the left and right and throw to a base target. '
                'Track how many are catchable without the receiver moving.',
          ),
        ],
      ),
      SkillDef(
        id: 'thr_strength',
        name: 'Arm strength',
        lookFor: 'Carries the ball with a flat path; velocity for their age.',
        drills: [
          Drill(
            'Long toss build-up',
            'Gradual long toss: start at 45 feet and back up only while '
                'the throws stay on a line. Stop at the first sign of pain.',
          ),
          Drill(
            'Arm care band routine',
            'Before throwing, two rounds of band pull-aparts, external '
                'rotations and W\'s, 12 each, slow and controlled.',
          ),
        ],
      ),
    ],
  ),
  SkillArea(
    id: 'fielding',
    name: 'Fielding',
    skills: [
      SkillDef(
        id: 'fld_ready',
        name: 'Ready position and first step',
        lookFor:
            'Low and balanced at contact; quick first step in the '
            'right direction.',
        drills: [
          Drill(
            'Pre-pitch hop',
            'On the coach\'s swing, the fielder does a small hop and reacts '
                'to a pointed direction. Ten reps each way.',
          ),
          Drill(
            'Fungo reaction',
            'Hard fungo grounders mixed left and right; grade the first step '
                'on each rep.',
          ),
        ],
      ),
      SkillDef(
        id: 'fld_hands',
        name: 'Glove work (hands)',
        lookFor:
            'Glove out front and down, soft hands, catches the ball '
            'in front of the body.',
        drills: [
          Drill(
            'Short hops',
            'Partner throws short hops from 15 feet. Twenty catches, glove '
                'starts on the ground and works up through the ball.',
          ),
          Drill(
            'Paddle or flat glove',
            'Ten grounders with a flat training glove so the bare hand must '
                'cover the ball.',
          ),
        ],
      ),
      SkillDef(
        id: 'fld_footwork',
        name: 'Footwork through the ball',
        lookFor:
            'Rounds the ball, fields with the right-left rhythm, '
            'moves toward the throw.',
        drills: [
          Drill(
            'Right-left-field',
            'Slow rollers. The fielder steps right, left, fields, then shuffles '
                'two steps toward first. No throw, just rhythm.',
          ),
          Drill(
            'Backhand and forehand',
            'Alternating balls to the glove side and backhand; field and '
                'set the feet to throw.',
          ),
        ],
      ),
      SkillDef(
        id: 'fld_transfer',
        name: 'Transfer',
        lookFor: 'Quick glove-to-hand exchange with a good grip.',
        drills: [
          Drill(
            'Partner quick hands',
            'Two players 15 feet apart, catch and throw as fast as possible '
                'for 30 seconds. Count the throws.',
          ),
          Drill(
            'Double-play feed',
            'Grounders to the middle infielder, feed to second, then turn. '
                'Time the ball from glove to throw.',
          ),
        ],
      ),
      SkillDef(
        id: 'fld_fly_balls',
        name: 'Fly balls and routes',
        lookFor:
            'Reads the ball off the bat, drop step, good route, '
            'catches it at the highest point.',
        drills: [
          Drill(
            'Drop-step ladder',
            'Coach points left or right; fielder drop-steps and runs to a '
                'thrown ball over the shoulder. Ten reps each side.',
          ),
          Drill(
            'Gap communication',
            'Two outfielders, balls hit to the gap. The center fielder calls '
                'it; the other backs up.',
          ),
        ],
      ),
    ],
  ),
  SkillArea(
    id: 'pitching',
    name: 'Pitching',
    skills: [
      SkillDef(
        id: 'pit_mechanics',
        name: 'Mechanics and balance',
        sports: _baseball,
        lookFor:
            'Balanced leg lift, stays closed, lands on line, '
            'finishes over the front leg.',
        drills: [
          Drill(
            'Balance pause',
            'Pause at the top of the leg lift for two seconds, then throw. '
                'Ten pitches at half speed.',
          ),
          Drill(
            'Towel drill',
            'Hold a towel in the throwing hand and finish by snapping it at '
                'a glove placed at full stride length.',
          ),
        ],
      ),
      SkillDef(
        id: 'pit_windmill',
        name: 'Windmill mechanics',
        sports: _softball,
        lookFor:
            'Full, fast arm circle; strong drive off the rubber; '
            'stride on the power line.',
        drills: [
          Drill(
            'K drill',
            'Stand at the stride position with the arm up in a K shape. Throw '
                'from that spot so only the bottom of the circle is used.',
          ),
          Drill(
            'Walk-through',
            'Two walking steps into the full motion. Builds momentum toward '
                'the plate.',
          ),
        ],
      ),
      SkillDef(
        id: 'pit_command',
        name: 'Command',
        lookFor: 'Throws strikes and can hit both sides of the plate.',
        drills: [
          Drill(
            'Four-corner bullpen',
            'Catcher sets up on each corner in turn. Five pitches per corner; '
                'record hits.',
          ),
          Drill(
            'Count bullpen',
            'Every pitch is thrown to a called count. Win the at-bat in three '
                'pitches or fewer.',
          ),
        ],
      ),
      SkillDef(
        id: 'pit_velocity',
        name: 'Velocity',
        lookFor: 'Velocity for their age with a repeatable delivery.',
        drills: [
          Drill(
            'Lower-half drive',
            'Three sets of five lateral bounds, holding each landing, before '
                'the bullpen.',
          ),
          Drill(
            'Intent pens',
            'Short bullpen, max effort with full recovery between pitches. '
                'Track velocity if you have a radar gun.',
          ),
        ],
      ),
      SkillDef(
        id: 'pit_offspeed',
        name: 'Off-speed and movement',
        lookFor:
            'A second (and third) pitch thrown for strikes with the '
            'same arm speed.',
        drills: [
          Drill(
            'Spin catch',
            'Short-distance catch with the off-speed grip, watching the spin. '
                'Twenty throws.',
          ),
          Drill(
            'Fastball-change sequence',
            'Bullpen alternating fastball and off-speed to the same spot, '
                'same arm speed both times.',
          ),
        ],
      ),
    ],
  ),
  SkillArea(
    id: 'catching',
    name: 'Catching',
    skills: [
      SkillDef(
        id: 'cat_receiving',
        name: 'Receiving',
        lookFor:
            'Quiet glove, catches the ball in the zone, sticks the '
            'pitch.',
        drills: [
          Drill(
            'Edge sticks',
            'Partner throws to the edges of the zone. Catch and hold for one '
                'second without the glove drifting out.',
          ),
          Drill(
            'Live bullpen receiving',
            'Catch a full bullpen and let the pitcher grade each catch as '
                'quiet or noisy.',
          ),
        ],
      ),
      SkillDef(
        id: 'cat_blocking',
        name: 'Blocking',
        lookFor: 'Drops fast, chest over the ball, keeps it in front.',
        drills: [
          Drill(
            'Drop and recover',
            'No ball: from the stance, drop to block and recover. Ten each '
                'middle, left and right.',
          ),
          Drill(
            'Dirt balls',
            'Coach throws balls in the dirt from 20 feet. Score one for every '
                'ball that stays within three feet.',
          ),
        ],
      ),
      SkillDef(
        id: 'cat_throwing',
        name: 'Throwing out runners',
        lookFor: 'Quick transfer and feet; accurate throw to the bag.',
        drills: [
          Drill(
            'Transfer only',
            'Catch, transfer to the throwing hand and stop. Twenty reps, '
                'working on the grip.',
          ),
          Drill(
            'Timed throws',
            'Full throws to second (or third). Record the pop time on each '
                'rep with a stopwatch.',
          ),
        ],
      ),
      SkillDef(
        id: 'cat_game',
        name: 'Game management',
        lookFor:
            'Calls pitches with a plan, communicates with the pitcher '
            'and infield.',
        drills: [
          Drill(
            'Call the at-bat',
            'During a bullpen, the catcher calls every pitch and explains why '
                'after each at-bat.',
          ),
          Drill(
            'Situation calls',
            'Coach names a situation (runner on second, one out). The catcher '
                'says who covers and what to throw.',
          ),
        ],
      ),
    ],
  ),
  SkillArea(
    id: 'baserunning',
    name: 'Baserunning',
    skills: [
      SkillDef(
        id: 'run_start',
        name: 'First step and acceleration',
        lookFor: 'Explosive first steps out of the box and off the base.',
        drills: [
          Drill(
            'Swing and go',
            'Dry swing, then sprint 10 yards. Five reps with full rest.',
          ),
          Drill(
            'Crossover starts',
            'From a lead or rolling start, crossover step and sprint 15 '
                'yards. Five reps each way.',
          ),
        ],
      ),
      SkillDef(
        id: 'run_turns',
        name: 'Turns and routes',
        lookFor:
            'Banana route, hits the inside corner of the bag, keeps '
            'speed through the turn.',
        drills: [
          Drill(
            'Cone turns',
            'Cones set a route to first. Run five turns, touching the inside '
                'corner, and look for the ball.',
          ),
          Drill(
            'Double race',
            'Timed home-to-second runs. Track the time each week.',
          ),
        ],
      ),
      SkillDef(
        id: 'run_reads',
        name: 'Leads and reads',
        lookFor: 'Good leads, reads the pitcher and the ball off the bat.',
        drills: [
          Drill(
            'Pitcher reads',
            'Coach mixes moves to first and pitches. The runner calls "back" '
                'or "go" as early as possible.',
          ),
          Drill(
            'Ball-in-play reads',
            'From second base, react to balls hit to different spots: freeze, '
                'go or tag up.',
          ),
        ],
      ),
      SkillDef(
        id: 'run_sliding',
        name: 'Sliding',
        lookFor: 'Slides late and low without slowing down early.',
        drills: [
          Drill(
            'Grass slides',
            'On wet grass or a slide mat, ten slides from a jog, then from a '
                'run.',
          ),
          Drill(
            'Pop-up slide',
            'Slide into a base and pop up ready to run, five reps.',
          ),
        ],
      ),
    ],
  ),
];

/// Every skill, by id.
final Map<String, SkillDef> kSkillsById = {
  for (final a in kSkillAreas)
    for (final s in a.skills) s.id: s,
};

SkillDef? skillById(String id) => kSkillsById[id];

SkillArea? areaOfSkill(String skillId) {
  for (final a in kSkillAreas) {
    if (a.skills.any((s) => s.id == skillId)) return a;
  }
  return null;
}

/// Areas (with only the matching skills) for [sportId].
List<SkillArea> areasFor(String sportId) => [
  for (final a in kSkillAreas)
    if (a.sports.contains(sportId) && a.skillsFor(sportId).isNotEmpty)
      SkillArea(
        id: a.id,
        name: a.name,
        sports: a.sports,
        skills: a.skillsFor(sportId),
      ),
];
