/// Sports the app can be set up for.
///
/// Nothing in the app should assume baseball only: screens read the
/// enabled sports from settings and use the positions listed here.
/// Adding a sport later means adding one entry to [kSports].
class SportConfig {
  const SportConfig({
    required this.id,
    required this.name,
    required this.positions,
  });

  /// Stable id saved in the database. Never change an existing id.
  final String id;
  final String name;
  final List<String> positions;
}

const List<SportConfig> kSports = [
  SportConfig(
    id: 'baseball',
    name: 'Baseball',
    positions: [
      'P',
      'C',
      '1B',
      '2B',
      '3B',
      'SS',
      'LF',
      'CF',
      'RF',
      'DH',
      'UTIL',
    ],
  ),
  SportConfig(
    id: 'softball',
    name: 'Softball',
    positions: [
      'P',
      'C',
      '1B',
      '2B',
      '3B',
      'SS',
      'LF',
      'CF',
      'RF',
      'DP',
      'FLEX',
      'UTIL',
    ],
  ),
];

/// Used when nothing is saved yet.
const List<String> kDefaultEnabledSportIds = ['baseball'];

SportConfig? sportById(String id) {
  for (final s in kSports) {
    if (s.id == id) return s;
  }
  return null;
}
