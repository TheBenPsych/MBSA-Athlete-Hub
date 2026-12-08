import '../care/care.dart';
import '../clients/clients.dart';
import '../config/test_library.dart';
import '../data/database.dart';
import '../programs/programs.dart';

/// Settings key: weeks after which a test, FMS screen or skill grading is
/// due again.
const kRetestWeeksKey = 'retest_weeks';
const kDefaultRetestWeeks = 6;
const kRetestWeekChoices = [4, 6, 8, 12];

Future<int> loadRetestWeeks(AppDatabase db) async {
  final v = int.tryParse(await db.getSetting(kRetestWeeksKey) ?? '');
  return kRetestWeekChoices.contains(v) ? v! : kDefaultRetestWeeks;
}

Future<void> saveRetestWeeks(AppDatabase db, int weeks) =>
    db.setSetting(kRetestWeeksKey, '$weeks');

/// Something an athlete is due to redo.
class RetestItem {
  const RetestItem({
    required this.label,
    required this.last,
    this.test,
    this.kind = 'test',
  });

  /// Test name, "FMS screen" or "Skill grading".
  final String label;
  final DateTime last;
  final TestDef? test;

  /// test, fms or skill.
  final String kind;
}

class AthleteRetests {
  const AthleteRetests(this.athlete, this.items);
  final Athlete athlete;
  final List<RetestItem> items;

  DateTime get oldest =>
      items.map((i) => i.last).reduce((a, b) => a.isBefore(b) ? a : b);
}

class PersonalBest {
  const PersonalBest(this.athlete, this.test, this.result, this.previous);
  final Athlete athlete;
  final TestDef test;
  final TestResult result;
  final double previous;
}

/// Everything the Today page shows.
class TodayData {
  const TodayData({
    required this.followUps,
    required this.retests,
    required this.programsToRecheck,
    required this.unavailable,
    required this.personalBests,
    required this.athletes,
  });

  /// Open follow-ups due today or late.
  final List<FollowUp> followUps;
  final List<AthleteRetests> retests;
  final List<AssignedProgram> programsToRecheck;

  /// Athletes who are Out or Limited.
  final Map<Athlete, Availability> unavailable;

  /// New personal bests in the last 7 days, newest first.
  final List<PersonalBest> personalBests;
  final Map<int, Athlete> athletes;

  bool get isEmpty =>
      followUps.isEmpty &&
      retests.isEmpty &&
      programsToRecheck.isEmpty &&
      unavailable.isEmpty &&
      personalBests.isEmpty;
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Is this client still training with us (not former, paused or archived)?
bool isTraining(Athlete a) =>
    !a.archived &&
    !a.deleted &&
    const {'current', 'lead'}.contains(clientStatusOf(a));

TodayData buildToday({
  required DateTime now,
  required int retestWeeks,
  required List<Athlete> athletes,
  required List<TestResult> results,
  required List<FmsScreen> screens,
  required List<SkillGrade> grades,
  required List<FollowUp> openFollowUps,
  required List<AssignedProgram> programs,
  required List<Injury> openInjuries,
}) {
  final today = _day(now);
  final dueAfter = retestWeeks * 7;
  final byId = {for (final a in athletes) a.id: a};
  final training = {
    for (final a in athletes)
      if (isTraining(a)) a.id: a,
  };

  // ---- Re-tests ----
  final lastTest = <(int, String), DateTime>{};
  for (final r in results) {
    if (r.deleted) continue;
    final key = (r.athleteId, r.testId);
    final cur = lastTest[key];
    if (cur == null || r.testedOn.isAfter(cur)) lastTest[key] = r.testedOn;
  }
  final items = <int, List<RetestItem>>{};
  void add(int athleteId, RetestItem item) {
    if (!training.containsKey(athleteId)) return;
    if (today.difference(_day(item.last)).inDays < dueAfter) return;
    items.putIfAbsent(athleteId, () => []).add(item);
  }

  for (final e in lastTest.entries) {
    final t = testById(e.key.$2);
    if (t == null || isBodyMeasurement(t)) continue;
    add(e.key.$1, RetestItem(label: t.name, last: e.value, test: t));
  }
  final lastFms = <int, DateTime>{};
  for (final s in screens) {
    if (s.deleted) continue;
    final cur = lastFms[s.athleteId];
    if (cur == null || s.screenedOn.isAfter(cur)) {
      lastFms[s.athleteId] = s.screenedOn;
    }
  }
  for (final e in lastFms.entries) {
    add(e.key, RetestItem(label: 'FMS screen', last: e.value, kind: 'fms'));
  }
  final lastGrade = <int, DateTime>{};
  for (final g in grades) {
    if (g.deleted) continue;
    final cur = lastGrade[g.athleteId];
    if (cur == null || g.gradedOn.isAfter(cur)) {
      lastGrade[g.athleteId] = g.gradedOn;
    }
  }
  for (final e in lastGrade.entries) {
    add(
      e.key,
      RetestItem(label: 'Skill grading', last: e.value, kind: 'skill'),
    );
  }
  final retests = [
    for (final e in items.entries)
      AthleteRetests(
        training[e.key]!,
        e.value..sort((a, b) => a.last.compareTo(b.last)),
      ),
  ]..sort((a, b) => a.oldest.compareTo(b.oldest));

  // ---- Personal bests in the last 7 days ----
  final sorted = results.where((r) => !r.deleted).toList()
    ..sort((a, b) {
      final c = a.testedOn.compareTo(b.testedOn);
      return c != 0 ? c : a.id.compareTo(b.id);
    });
  final best = <(int, String), double>{};
  final pbs = <PersonalBest>[];
  for (final r in sorted) {
    final t = testById(r.testId);
    final a = byId[r.athleteId];
    if (t == null || a == null || isBodyMeasurement(t)) continue;
    final key = (r.athleteId, r.testId);
    final prev = best[key];
    if (prev == null || t.isBetter(r.value, prev)) {
      best[key] = r.value;
      if (prev != null &&
          today.difference(_day(r.testedOn)).inDays <= 7 &&
          !a.archived) {
        pbs.add(PersonalBest(a, t, r, prev));
      }
    }
  }

  // ---- Availability ----
  final avail = availabilityByAthlete(
    openInjuries.where((i) => training.containsKey(i.athleteId)),
  );

  return TodayData(
    followUps: [
      for (final f in dueFollowUps(openFollowUps, now))
        if (byId.containsKey(f.athleteId)) f,
    ],
    retests: retests,
    programsToRecheck: [
      for (final p in programs)
        if (!p.deleted &&
            byId.containsKey(p.athleteId) &&
            programProgress(p, now).recheckDue)
          p,
    ],
    unavailable: {for (final e in avail.entries) training[e.key]!: e.value},
    personalBests: pbs.reversed.toList(),
    athletes: byId,
  );
}

/// Loads everything and builds the Today page data. The reads run side by
/// side so the page appears quickly.
Future<TodayData> loadToday(AppDatabase db, DateTime now) async {
  final r = await Future.wait<Object>([
    loadRetestWeeks(db),
    db.allAthletes(),
    db.allResults(),
    db.allFmsScreens(),
    db.allSkillGrades(),
    db.watchOpenFollowUps().first,
    db.allPrograms(),
    db.watchOpenInjuries().first,
  ]);
  return buildToday(
    now: now,
    retestWeeks: r[0] as int,
    athletes: r[1] as List<Athlete>,
    results: r[2] as List<TestResult>,
    screens: r[3] as List<FmsScreen>,
    grades: r[4] as List<SkillGrade>,
    openFollowUps: r[5] as List<FollowUp>,
    programs: r[6] as List<AssignedProgram>,
    openInjuries: r[7] as List<Injury>,
  );
}
