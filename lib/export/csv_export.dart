import '../care/care.dart';
import '../clients/clients.dart';
import '../config/test_library.dart';
import '../skills/grading.dart';
import '../skills/skill_library.dart';
import '../data/athlete_ext.dart';
import '../data/database.dart';
import '../util/format.dart';

/// Builds CSV text that opens cleanly in Excel and Google Sheets.
String toCsv(List<List<Object?>> rows) {
  String cell(Object? v) {
    final s = v == null ? '' : v.toString();
    // Stop spreadsheet apps from running text as a formula.
    final safe =
        RegExp(r'^[=+\-@\t\r]').hasMatch(s) && double.tryParse(s) == null
        ? "'$s"
        : s;
    if (safe.contains(RegExp(r'[",\n\r]'))) {
      return '"${safe.replaceAll('"', '""')}"';
    }
    return safe;
  }

  return '${rows.map((r) => r.map(cell).join(',')).join('\r\n')}\r\n';
}

String _isoDay(DateTime? d) => d == null
    ? ''
    : '${d.year.toString().padLeft(4, '0')}-'
          '${d.month.toString().padLeft(2, '0')}-'
          '${d.day.toString().padLeft(2, '0')}';

String athletesCsv(List<Athlete> athletes) => toCsv([
  [
    'First name',
    'Last name',
    'Birth date',
    'Age',
    'Age group',
    'Sport',
    'Positions',
    'Bats',
    'Throws',
    'Team',
    'School',
    'Phone',
    'Email',
    'Guardian',
    'Guardian phone',
    'Guardian email',
    'Archived',
    'Notes',
  ],
  for (final a in athletes)
    [
      a.firstName,
      a.lastName,
      _isoDay(a.birthDate),
      a.age,
      a.ageGroup,
      a.sportName,
      a.positionList.join(' '),
      a.bats,
      a.throws,
      a.team,
      a.school,
      a.phone,
      a.email,
      a.guardianName,
      a.guardianPhone,
      a.guardianEmail,
      a.archived ? 'yes' : 'no',
      a.notes,
    ],
]);

String resultsCsv(List<Athlete> athletes, List<TestResult> results) {
  final byId = {for (final a in athletes) a.id: a};
  final sorted = [...results]
    ..sort((x, y) {
      final c = x.testedOn.compareTo(y.testedOn);
      return c != 0 ? c : x.id.compareTo(y.id);
    });
  return toCsv([
    [
      'Date',
      'First name',
      'Last name',
      'Test',
      'Category',
      'Value',
      'Unit',
      'Note',
    ],
    for (final r in sorted)
      if (byId[r.athleteId] != null)
        [
          _isoDay(r.testedOn),
          byId[r.athleteId]!.firstName,
          byId[r.athleteId]!.lastName,
          testById(r.testId)?.name ?? r.testId,
          testById(r.testId)?.category.label ?? '',
          r.value,
          testById(r.testId)?.unit ?? '',
          r.note,
        ],
  ]);
}

String fmsCsv(List<Athlete> athletes, List<FmsScreen> screens) {
  final byId = {for (final a in athletes) a.id: a};
  return toCsv([
    [
      'Date',
      'First name',
      'Last name',
      'Total',
      'Deep squat',
      'Hurdle step L',
      'Hurdle step R',
      'Inline lunge L',
      'Inline lunge R',
      'Shoulder mobility L',
      'Shoulder mobility R',
      'ASLR L',
      'ASLR R',
      'Trunk stability push-up',
      'Rotary stability L',
      'Rotary stability R',
      'Shoulder clearing pain',
      'Extension clearing pain',
      'Flexion clearing pain',
      'Notes',
    ],
    for (final s in screens)
      if (byId[s.athleteId] != null)
        [
          _isoDay(s.screenedOn),
          byId[s.athleteId]!.firstName,
          byId[s.athleteId]!.lastName,
          s.toScores().total,
          s.deepSquat,
          s.hurdleStepL,
          s.hurdleStepR,
          s.inlineLungeL,
          s.inlineLungeR,
          s.shoulderMobilityL,
          s.shoulderMobilityR,
          s.aslrL,
          s.aslrR,
          s.trunkStabilityPushUp,
          s.rotaryStabilityL,
          s.rotaryStabilityR,
          s.shoulderClearingPain ? 'yes' : 'no',
          s.extensionClearingPain ? 'yes' : 'no',
          s.flexionClearingPain ? 'yes' : 'no',
          s.notes,
        ],
  ]);
}

/// File name like "MBSA-test-results-2026-12-08.csv".
String injuriesCsv(List<Athlete> athletes, List<Injury> rows) {
  final byId = {for (final a in athletes) a.id: a};
  return toCsv([
    [
      'Started',
      'First name',
      'Last name',
      'Where',
      'Status',
      'Restrictions',
      'Expected back',
      'Cleared',
      'What happened',
    ],
    for (final r in rows)
      if (byId[r.athleteId] != null)
        [
          _isoDay(r.startedOn),
          byId[r.athleteId]!.firstName,
          byId[r.athleteId]!.lastName,
          r.bodyPart,
          injuryStatus(r.status).label,
          r.restrictions,
          _isoDay(r.expectedReturn),
          _isoDay(r.clearedOn),
          r.description,
        ],
  ]);
}

String notesCsv(List<Athlete> athletes, List<CoachNote> rows) {
  final byId = {for (final a in athletes) a.id: a};
  return toCsv([
    ['Date', 'First name', 'Last name', 'Type', 'Note'],
    for (final r in rows)
      if (byId[r.athleteId] != null)
        [
          _isoDay(r.notedOn),
          byId[r.athleteId]!.firstName,
          byId[r.athleteId]!.lastName,
          noteCategory(r.category).label,
          r.body,
        ],
  ]);
}

String skillGradesCsv(List<Athlete> athletes, List<SkillGrade> rows) {
  final byId = {for (final a in athletes) a.id: a};
  return toCsv([
    [
      'Date',
      'First name',
      'Last name',
      'Area',
      'Skill',
      'Grade',
      'Scale',
      'Meaning',
      'On 20-80',
      'Note',
    ],
    for (final r in rows)
      if (byId[r.athleteId] != null)
        [
          _isoDay(r.gradedOn),
          byId[r.athleteId]!.firstName,
          byId[r.athleteId]!.lastName,
          areaOfSkill(r.skillId)?.name ?? '',
          skillById(r.skillId)?.name ?? r.skillId,
          r.value,
          r.scale,
          gradeLabel(GradeScale.fromCode(r.scale), r.value),
          toScout(GradeScale.fromCode(r.scale), r.value).round(),
          r.note,
        ],
  ]);
}

String exportFileName(String what, String ext) =>
    'MBSA-$what-${_isoDay(DateTime.now())}.$ext';

/// Today's date for headers.
String todayLabel() => formatDate(DateTime.now());

/// One row per client with status, contacts, next follow-up and last contact.
String clientsCsv(
  List<Athlete> athletes,
  List<ClientContact> contacts,
  List<FollowUp> followUps,
  List<ContactLog> logs,
) {
  final next = nextFollowUpByAthlete(followUps);
  final lastContact = <int, DateTime>{};
  for (final l in logs) {
    final cur = lastContact[l.athleteId];
    if (cur == null || l.loggedOn.isAfter(cur)) {
      lastContact[l.athleteId] = l.loggedOn;
    }
  }
  return toCsv([
    [
      'First name',
      'Last name',
      'Status',
      'Team',
      'Athlete phone',
      'Athlete email',
      'Guardian',
      'Guardian phone',
      'Guardian email',
      'Other contacts',
      'Next follow-up',
      'Follow-up reason',
      'Last contact',
    ],
    for (final a in athletes)
      [
        a.firstName,
        a.lastName,
        clientStatusOption(clientStatusOf(a)).label,
        a.team,
        a.phone,
        a.email,
        a.guardianName,
        a.guardianPhone,
        a.guardianEmail,
        [
          for (final c in contacts)
            if (c.athleteId == a.id)
              [
                c.name,
                '(${contactRelation(c.relation).label})',
                if (c.phone.isNotEmpty) c.phone,
                if (c.email.isNotEmpty) c.email,
              ].join(' '),
        ].join('; '),
        _isoDay(next[a.id]?.dueOn),
        next[a.id]?.reason ?? '',
        _isoDay(lastContact[a.id]),
      ],
  ]);
}

String contactLogCsv(List<Athlete> athletes, List<ContactLog> rows) {
  final byId = {for (final a in athletes) a.id: a};
  return toCsv([
    ['Date', 'First name', 'Last name', 'How', 'With', 'Summary'],
    for (final r in rows)
      if (byId[r.athleteId] != null)
        [
          _isoDay(r.loggedOn),
          byId[r.athleteId]!.firstName,
          byId[r.athleteId]!.lastName,
          contactMethod(r.method).label,
          r.withWhom,
          r.summary,
        ],
  ]);
}
