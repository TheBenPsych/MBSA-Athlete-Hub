import '../config/test_library.dart';
import '../data/athlete_ext.dart';
import '../data/database.dart';

// ---------------- CSV reading ----------------

/// Reads CSV text into rows. Handles quotes, commas or semicolons, Windows
/// line endings and the byte-order mark Excel adds.
List<List<String>> parseCsv(String text) {
  var s = text;
  if (s.startsWith('﻿')) s = s.substring(1);
  final firstLine = s.split('\n').first;
  final sep = firstLine.split(';').length > firstLine.split(',').length
      ? ';'
      : (firstLine.contains('\t') && !firstLine.contains(',') ? '\t' : ',');
  final rows = <List<String>>[];
  var row = <String>[];
  final cell = StringBuffer();
  var quoted = false;
  for (var i = 0; i < s.length; i++) {
    final c = s[i];
    if (quoted) {
      if (c == '"') {
        if (i + 1 < s.length && s[i + 1] == '"') {
          cell.write('"');
          i++;
        } else {
          quoted = false;
        }
      } else {
        cell.write(c);
      }
    } else if (c == '"') {
      quoted = true;
    } else if (c == sep) {
      row.add(cell.toString().trim());
      cell.clear();
    } else if (c == '\n' || c == '\r') {
      if (c == '\r' && i + 1 < s.length && s[i + 1] == '\n') i++;
      row.add(cell.toString().trim());
      cell.clear();
      if (row.any((x) => x.isNotEmpty)) rows.add(row);
      row = <String>[];
    } else {
      cell.write(c);
    }
  }
  row.add(cell.toString().trim());
  if (row.any((x) => x.isNotEmpty)) rows.add(row);
  return rows;
}

String _norm(String h) => h
    .toLowerCase()
    .replaceAll(RegExp(r'\(.*?\)'), '')
    .replaceAll(RegExp(r'[^a-z0-9]'), '');

/// Reads a date like 2026-12-08, 12/08/2026, 12/8/26 or 2026-12-08 14:03.
DateTime? parseFlexibleDate(String raw) {
  final s = raw.trim();
  if (s.isEmpty) return null;
  var m = RegExp(r'^(\d{4})[-/.](\d{1,2})[-/.](\d{1,2})').firstMatch(s);
  if (m != null) {
    return _date(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
  }
  m = RegExp(r'^(\d{1,2})[-/.](\d{1,2})[-/.](\d{2,4})').firstMatch(s);
  if (m != null) {
    var y = int.parse(m[3]!);
    if (y < 100) y += 2000;
    return _date(y, int.parse(m[1]!), int.parse(m[2]!));
  }
  return null;
}

DateTime? _date(int y, int mo, int d) {
  if (mo < 1 || mo > 12 || d < 1 || d > 31 || y < 2000 || y > 2100) {
    return null;
  }
  return DateTime(y, mo, d);
}

// ---------------- Detecting the source ----------------

enum ImportSource {
  blast('Blast Motion'),
  rapsodoHitting('Rapsodo hitting'),
  rapsodoPitching('Rapsodo pitching'),
  hittrax('HitTrax'),
  other('Other spreadsheet');

  const ImportSource(this.label);
  final String label;
}

/// Which column holds what. Column numbers start at 0; -1 means none.
class ImportMapping {
  ImportMapping({
    required this.source,
    required this.dateCol,
    required this.playerCol,
    required this.metrics,
  });

  final ImportSource source;
  int dateCol;
  int playerCol;

  /// Column -> test id. Only checked ones are imported.
  final Map<int, String> metrics;
}

const _dateNames = {
  'date',
  'sessiondate',
  'datetime',
  'timestamp',
  'created',
  'createddate',
  'swingdate',
  'pitchdate',
  'time',
};
const _playerNames = {
  'player',
  'playername',
  'batter',
  'battername',
  'hitter',
  'name',
  'username',
  'user',
  'athlete',
  'athletename',
  'pitcher',
  'pitchername',
  'fullname',
};
const _exitVelo = {
  'exitvelocity',
  'exitvelo',
  'exitspeed',
  'ev',
  'velo',
  'ballspeed',
  'maxexitvelocity',
};
const _batSpeed = {'batspeed', 'maxbatspeed', 'peakbatspeed'};
const _pitchVelo = {'velocity', 'pitchspeed', 'releasespeed', 'speed', 'velo'};

/// The first column whose name is in [names], trying names in order.
int _find(List<String> norm, Set<String> names) {
  for (final name in names) {
    final i = norm.indexOf(name);
    if (i >= 0) return i;
  }
  return -1;
}

/// Guesses the source and the columns from the header row.
ImportMapping guessMapping(List<String> headers) {
  final n = [for (final h in headers) _norm(h)];
  bool has(String x) => n.contains(x);
  final ImportSource source;
  if (has('attackangle') ||
      has('peakhandspeed') ||
      has('ontableplane') ||
      has('timetocontact')) {
    source = ImportSource.blast;
  } else if (has('totalspin') ||
      has('spinefficiency') ||
      has('pitchtype') ||
      has('truespin')) {
    source = ImportSource.rapsodoPitching;
  } else if (has('res') || has('pts') || (has('la') && has('dist'))) {
    source = ImportSource.hittrax;
  } else if (has('launchangle') && _find(n, _exitVelo) >= 0) {
    source = ImportSource.rapsodoHitting;
  } else {
    source = ImportSource.other;
  }
  final metrics = <int, String>{};
  final bat = _find(n, _batSpeed);
  if (bat >= 0) metrics[bat] = 'bat_speed';
  if (source == ImportSource.rapsodoPitching) {
    final v = _find(n, _pitchVelo);
    if (v >= 0) metrics[v] = 'velo_mound';
  } else if (source != ImportSource.blast) {
    final ev = _find(n, _exitVelo);
    if (ev >= 0) metrics[ev] = 'exit_velo';
  }
  return ImportMapping(
    source: source,
    dateCol: _find(n, _dateNames),
    playerCol: _find(n, _playerNames),
    metrics: metrics,
  );
}

/// Tests that make sense to import from these devices.
const kImportableTests = [
  'exit_velo',
  'bat_speed',
  'velo_mound',
  'velo_infield',
  'velo_outfield',
  'pop_time',
];

// ---------------- Matching names ----------------

String _key(String s) => s.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');

/// Finds the athlete a name in the file belongs to: "Ava Lopez",
/// "Lopez, Ava" or "ava lopez" all match. Null when unsure.
Athlete? matchAthlete(String name, List<Athlete> athletes) {
  final raw = name.trim();
  if (raw.isEmpty) return null;
  String flipped = raw;
  if (raw.contains(',')) {
    final parts = raw.split(',');
    flipped = '${parts.sublist(1).join(' ')} ${parts.first}';
  }
  final k = _key(flipped);
  final hits = athletes.where((a) => _key(a.fullName) == k).toList();
  return hits.length == 1 ? hits.first : null;
}

// ---------------- Building the results ----------------

/// One result to add: the best value of that day.
class ImportRow {
  const ImportRow({
    required this.athleteId,
    required this.testId,
    required this.day,
    required this.value,
    required this.count,
  });

  final int athleteId;
  final String testId;
  final DateTime day;
  final double value;

  /// How many rows (swings, pitches) it came from.
  final int count;
}

class ImportPlan {
  const ImportPlan({
    required this.rows,
    required this.skippedNoDate,
    required this.skippedNoAthlete,
    required this.alreadySaved,
  });

  final List<ImportRow> rows;
  final int skippedNoDate;
  final int skippedNoAthlete;

  /// Days that already have the same result saved (not added again).
  final int alreadySaved;
}

/// Turns the file rows into one best result per athlete, test and day.
/// [athleteForName] maps a name in the file to an athlete id (or null to
/// skip). With no player column, every row goes to [singleAthleteId].
ImportPlan buildImportPlan({
  required List<List<String>> dataRows,
  required ImportMapping mapping,
  required Map<String, int?> athleteForName,
  int? singleAthleteId,
  DateTime? fallbackDay,
  List<TestResult> existing = const [],
}) {
  final best = <(int, String, DateTime), (double, int)>{};
  var noDate = 0, noAthlete = 0;
  for (final r in dataRows) {
    String at(int c) => c >= 0 && c < r.length ? r[c] : '';
    final day = mapping.dateCol >= 0
        ? parseFlexibleDate(at(mapping.dateCol))
        : fallbackDay;
    if (day == null) {
      noDate++;
      continue;
    }
    final athleteId = mapping.playerCol >= 0
        ? athleteForName[at(mapping.playerCol).trim()]
        : singleAthleteId;
    if (athleteId == null) {
      noAthlete++;
      continue;
    }
    for (final e in mapping.metrics.entries) {
      final t = testById(e.value);
      final v = double.tryParse(at(e.key).replaceAll(',', '.'));
      if (t == null || v == null || v <= 0) continue;
      final key = (athleteId, t.id, day);
      final cur = best[key];
      if (cur == null) {
        best[key] = (v, 1);
      } else {
        best[key] = (t.isBetter(v, cur.$1) ? v : cur.$1, cur.$2 + 1);
      }
    }
  }
  final saved = {
    for (final x in existing)
      if (!x.deleted)
        (
          x.athleteId,
          x.testId,
          DateTime(x.testedOn.year, x.testedOn.month, x.testedOn.day),
          x.value,
        ),
  };
  var dupes = 0;
  final rows = <ImportRow>[];
  for (final e in best.entries) {
    final (a, t, d) = e.key;
    if (saved.contains((a, t, d, e.value.$1))) {
      dupes++;
      continue;
    }
    rows.add(
      ImportRow(
        athleteId: a,
        testId: t,
        day: d,
        value: e.value.$1,
        count: e.value.$2,
      ),
    );
  }
  rows.sort((x, y) => x.day.compareTo(y.day));
  return ImportPlan(
    rows: rows,
    skippedNoDate: noDate,
    skippedNoAthlete: noAthlete,
    alreadySaved: dupes,
  );
}
