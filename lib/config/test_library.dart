/// The performance tests the app knows about.
///
/// Each test has a stable [id] that is saved in the database. Never change
/// an existing id; add new tests at the end of their category instead.
enum TestCategory {
  speed('Speed & agility'),
  hitting('Hitting'),
  throwing('Throwing'),
  power('Power'),
  strength('Strength'),
  body('Body');

  const TestCategory(this.label);
  final String label;
}

class TestDef {
  const TestDef({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.lowerIsBetter,
    this.decimals = 1,
    this.hint,
  });

  final String id;
  final String name;
  final TestCategory category;

  /// Short unit shown next to numbers, for example "s", "mph", "in", "lb".
  final String unit;

  /// True for times (faster is better). False for speeds, distances, loads.
  final bool lowerIsBetter;

  /// How many decimals to show.
  final int decimals;

  /// Optional note shown when entering the test.
  final String? hint;

  String format(double value) => '${value.toStringAsFixed(decimals)} $unit';

  /// True if [candidate] beats [current].
  bool isBetter(double candidate, double current) =>
      lowerIsBetter ? candidate < current : candidate > current;
}

const List<TestDef> kTests = [
  // Speed & agility
  TestDef(
    id: 'sprint_30yd',
    name: '30-yd sprint',
    category: TestCategory.speed,
    unit: 's',
    lowerIsBetter: true,
    decimals: 2,
  ),
  TestDef(
    id: 'sprint_60yd',
    name: '60-yd sprint',
    category: TestCategory.speed,
    unit: 's',
    lowerIsBetter: true,
    decimals: 2,
  ),
  TestDef(
    id: 'pro_agility',
    name: '5-10-5 pro agility',
    category: TestCategory.speed,
    unit: 's',
    lowerIsBetter: true,
    decimals: 2,
  ),
  TestDef(
    id: 'home_to_first',
    name: 'Home to 1st',
    category: TestCategory.speed,
    unit: 's',
    lowerIsBetter: true,
    decimals: 2,
  ),
  // Hitting
  TestDef(
    id: 'exit_velo',
    name: 'Exit velocity',
    category: TestCategory.hitting,
    unit: 'mph',
    lowerIsBetter: false,
    hint: 'Best of the round (tee or front toss).',
  ),
  TestDef(
    id: 'bat_speed',
    name: 'Bat speed',
    category: TestCategory.hitting,
    unit: 'mph',
    lowerIsBetter: false,
  ),
  // Throwing
  TestDef(
    id: 'velo_infield',
    name: 'Infield velocity',
    category: TestCategory.throwing,
    unit: 'mph',
    lowerIsBetter: false,
  ),
  TestDef(
    id: 'velo_outfield',
    name: 'Outfield velocity',
    category: TestCategory.throwing,
    unit: 'mph',
    lowerIsBetter: false,
  ),
  TestDef(
    id: 'velo_mound',
    name: 'Mound velocity',
    category: TestCategory.throwing,
    unit: 'mph',
    lowerIsBetter: false,
  ),
  TestDef(
    id: 'pop_time',
    name: 'Catcher pop time',
    category: TestCategory.throwing,
    unit: 's',
    lowerIsBetter: true,
    decimals: 2,
  ),
  // Power
  TestDef(
    id: 'vertical_jump',
    name: 'Vertical jump',
    category: TestCategory.power,
    unit: 'in',
    lowerIsBetter: false,
  ),
  TestDef(
    id: 'broad_jump',
    name: 'Broad jump',
    category: TestCategory.power,
    unit: 'in',
    lowerIsBetter: false,
  ),
  TestDef(
    id: 'med_ball_throw',
    name: 'Med ball rotational throw',
    category: TestCategory.power,
    unit: 'ft',
    lowerIsBetter: false,
  ),
  // Strength
  TestDef(
    id: 'max_squat',
    name: 'Back squat (max)',
    category: TestCategory.strength,
    unit: 'lb',
    lowerIsBetter: false,
    decimals: 0,
  ),
  TestDef(
    id: 'max_trap_bar',
    name: 'Trap bar deadlift (max)',
    category: TestCategory.strength,
    unit: 'lb',
    lowerIsBetter: false,
    decimals: 0,
  ),
  TestDef(
    id: 'max_bench',
    name: 'Bench press (max)',
    category: TestCategory.strength,
    unit: 'lb',
    lowerIsBetter: false,
    decimals: 0,
  ),
  TestDef(
    id: 'grip',
    name: 'Grip strength',
    category: TestCategory.strength,
    unit: 'kg',
    lowerIsBetter: false,
  ),
  // Body
  TestDef(
    id: 'height',
    name: 'Height',
    category: TestCategory.body,
    unit: 'in',
    lowerIsBetter: false,
  ),
  TestDef(
    id: 'weight',
    name: 'Body weight',
    category: TestCategory.body,
    unit: 'lb',
    lowerIsBetter: false,
  ),
  TestDef(
    id: 'wingspan',
    name: 'Wingspan',
    category: TestCategory.body,
    unit: 'in',
    lowerIsBetter: false,
  ),
];

TestDef? testById(String id) {
  for (final t in kTests) {
    if (t.id == id) return t;
  }
  return null;
}

/// Tests that are measurements, where "personal best" makes no sense.
bool isBodyMeasurement(TestDef t) => t.category == TestCategory.body;
