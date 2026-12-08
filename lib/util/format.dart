const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// "Dec 7, 2026"
String formatDate(DateTime d) => '${_months[d.month - 1]} ${d.day}, ${d.year}';

/// Date with the time removed.
DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Whole years between [birth] and [on].
int ageOn(DateTime birth, DateTime on) {
  var age = on.year - birth.year;
  if (on.month < birth.month ||
      (on.month == birth.month && on.day < birth.day)) {
    age--;
  }
  return age;
}

/// Age groups used for filters.
const List<String> kAgeGroups = [
  '8U',
  '10U',
  '12U',
  '14U',
  'High school',
  'Adult',
];

String ageGroupFor(int age) {
  if (age <= 8) return '8U';
  if (age <= 10) return '10U';
  if (age <= 12) return '12U';
  if (age <= 14) return '14U';
  if (age <= 18) return 'High school';
  return 'Adult';
}

/// Parses a number typed by the coach. Accepts "6.8", "6,8", " 78 ".
double? parseNumber(String raw) {
  final t = raw.trim().replaceAll(',', '.');
  if (t.isEmpty) return null;
  return double.tryParse(t);
}
