import 'dart:convert';

import '../config/test_library.dart';
import '../data/database.dart';

// ---------------- Typo warnings ----------------

/// The range a real result usually falls in, youth through adult. Outside
/// it, the app asks "Is this right?" before saving. It never blocks a value.
const Map<String, (double, double)> kPlausibleRange = {
  'sprint_30yd': (3.2, 7.0),
  'sprint_60yd': (6.0, 12.0),
  'pro_agility': (3.8, 8.0),
  'home_to_first': (3.6, 6.5),
  'exit_velo': (30, 120),
  'bat_speed': (25, 95),
  'velo_infield': (30, 100),
  'velo_outfield': (30, 105),
  'velo_mound': (30, 105),
  'pop_time': (1.7, 3.5),
  'vertical_jump': (6, 45),
  'broad_jump': (30, 130),
  'med_ball_throw': (5, 60),
  'max_squat': (45, 700),
  'max_trap_bar': (45, 800),
  'max_bench': (45, 500),
  'grip': (5, 90),
  'height': (40, 84),
  'weight': (50, 350),
  'wingspan': (40, 90),
};

/// A note about a value that may be a typo. Null when it looks fine.
String? typoWarning(TestDef t, double value, {double? best}) {
  final range = kPlausibleRange[t.id];
  if (range != null && (value < range.$1 || value > range.$2)) {
    return 'Unusual for ${t.name} (usually '
        '${range.$1.toStringAsFixed(t.decimals)} to '
        '${range.$2.toStringAsFixed(t.decimals)} ${t.unit}). Is this right?';
  }
  if (best != null && best > 0 && !isBodyMeasurement(t)) {
    final change = (value - best).abs() / best;
    final better = t.isBetter(value, best);
    // Times rarely improve more than 10%; other tests rarely 25%.
    final limit = t.lowerIsBetter ? 0.10 : 0.25;
    if (better && change > limit) {
      return 'Big jump from their best (${t.format(best)}). Is this right?';
    }
  }
  return null;
}

// ---------------- Test batteries ----------------

/// A named group of tests done on the same day, for example a combine.
class TestBattery {
  const TestBattery({
    required this.id,
    required this.name,
    required this.testIds,
    this.builtIn = false,
  });

  final String id;
  final String name;
  final List<String> testIds;

  /// Built-in presets can't be edited or deleted.
  final bool builtIn;

  List<TestDef> get tests => [for (final id in testIds) ?testById(id)];

  Map<String, Object?> toJson() => {'id': id, 'name': name, 'tests': testIds};

  static TestBattery? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'], name = json['name'], tests = json['tests'];
    if (id is! String || name is! String || tests is! List) return null;
    return TestBattery(
      id: id,
      name: name,
      testIds: [
        for (final t in tests)
          if (t is String && testById(t) != null) t,
      ],
    );
  }
}

const kPresetBatteries = [
  TestBattery(
    id: 'preset_fall_combine',
    name: 'Fall Combine',
    builtIn: true,
    testIds: [
      'sprint_60yd',
      'pro_agility',
      'home_to_first',
      'exit_velo',
      'velo_infield',
      'velo_outfield',
      'vertical_jump',
      'broad_jump',
    ],
  ),
  TestBattery(
    id: 'preset_speed',
    name: 'Speed day',
    builtIn: true,
    testIds: ['sprint_30yd', 'sprint_60yd', 'pro_agility', 'home_to_first'],
  ),
  TestBattery(
    id: 'preset_hitting',
    name: 'Hitting',
    builtIn: true,
    testIds: ['exit_velo', 'bat_speed'],
  ),
  TestBattery(
    id: 'preset_arm',
    name: 'Arm strength',
    builtIn: true,
    testIds: ['velo_infield', 'velo_outfield', 'velo_mound', 'pop_time'],
  ),
  TestBattery(
    id: 'preset_weight_room',
    name: 'Weight room',
    builtIn: true,
    testIds: ['max_squat', 'max_trap_bar', 'max_bench', 'grip'],
  ),
  TestBattery(
    id: 'preset_measurements',
    name: 'Measurements',
    builtIn: true,
    testIds: ['height', 'weight', 'wingspan'],
  ),
];

const _batteriesKey = 'test_batteries';

/// The coach's own batteries, saved in this device's settings.
Future<List<TestBattery>> loadCustomBatteries(AppDatabase db) async {
  final raw = await db.getSetting(_batteriesKey);
  if (raw == null || raw.isEmpty) return [];
  try {
    final list = jsonDecode(raw);
    if (list is! List) return [];
    return [for (final e in list) ?TestBattery.fromJson(e)]
        .where((b) => b.testIds.isNotEmpty)
        .toList();
  } on FormatException {
    return [];
  }
}

Future<void> saveCustomBatteries(AppDatabase db, List<TestBattery> list) => db
    .setSetting(_batteriesKey, jsonEncode([for (final b in list) b.toJson()]));

/// Presets first, then the coach's own.
Future<List<TestBattery>> allBatteries(AppDatabase db) async => [
  ...kPresetBatteries,
  ...await loadCustomBatteries(db),
];

/// Formats a stopwatch reading for a timed test, for example 4.07.
String stopwatchValue(Duration d, int decimals) =>
    (d.inMicroseconds / 1e6).toStringAsFixed(decimals);
