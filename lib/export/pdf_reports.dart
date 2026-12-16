import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../config/test_library.dart';
import '../data/athlete_ext.dart';
import '../data/database.dart';
import '../fms/fms.dart';
import '../fms/fms_program.dart';
import '../skills/grading.dart';
import '../skills/sessions.dart';
import '../skills/skill_library.dart';
import '../reports/report_card.dart';
import '../util/format.dart';

// Print colors: white paper, black ink, small gold and teal accents.
final _gold = PdfColor.fromHex('#C99600');
final _teal = PdfColor.fromHex('#0F8C7E');
final _ink = PdfColor.fromHex('#111111');
final _muted = PdfColor.fromHex('#5F5F66');
final _line = PdfColor.fromHex('#D9D9DE');
final _band = PdfColor.fromHex('#0B0B0C');

pw.Widget _header(String title, String subtitle) => pw.Container(
  padding: const pw.EdgeInsets.fromLTRB(18, 14, 18, 14),
  decoration: pw.BoxDecoration(
    color: _band,
    borderRadius: pw.BorderRadius.circular(6),
  ),
  child: pw.Row(
    children: [
      pw.Container(
        width: 30,
        height: 30,
        alignment: pw.Alignment.center,
        decoration: pw.BoxDecoration(
          color: PdfColor.fromHex('#F5B700'),
          borderRadius: pw.BorderRadius.circular(7),
        ),
        child: pw.Text(
          'MB',
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: _band,
            fontSize: 12,
          ),
        ),
      ),
      pw.SizedBox(width: 12),
      pw.Expanded(
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              title,
              style: pw.TextStyle(
                color: PdfColors.white,
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.Text(
              subtitle,
              style: pw.TextStyle(
                color: PdfColor.fromHex('#2DD4BF'),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
      pw.Text(
        'MBSA Athlete Hub',
        style: pw.TextStyle(color: PdfColor.fromHex('#F5B700'), fontSize: 10),
      ),
    ],
  ),
);

pw.Widget _section(String title) => pw.Padding(
  padding: const pw.EdgeInsets.only(top: 16, bottom: 6),
  child: pw.Text(
    title,
    style: pw.TextStyle(
      fontSize: 13,
      fontWeight: pw.FontWeight.bold,
      color: _teal,
    ),
  ),
);

pw.Widget _footer(pw.Context ctx) => pw.Row(
  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  children: [
    pw.Text(
      'Printed ${formatDate(DateTime.now())}. Private: contains athlete information.',
      style: pw.TextStyle(fontSize: 8, color: _muted),
    ),
    pw.Text(
      'Page ${ctx.pageNumber} of ${ctx.pagesCount}',
      style: pw.TextStyle(fontSize: 8, color: _muted),
    ),
  ],
);

pw.TextStyle get _cellStyle => pw.TextStyle(fontSize: 9.5, color: _ink);
pw.TextStyle get _headStyle =>
    pw.TextStyle(fontSize: 9, color: _muted, fontWeight: pw.FontWeight.bold);

pw.Widget _table(
  List<String> head,
  List<List<String>> rows, {
  Set<int> right = const {},
}) {
  return pw.TableHelper.fromTextArray(
    headers: head,
    data: rows,
    border: null,
    headerStyle: _headStyle,
    cellStyle: _cellStyle,
    headerDecoration: pw.BoxDecoration(
      border: pw.Border(bottom: pw.BorderSide(color: _line)),
    ),
    rowDecoration: pw.BoxDecoration(
      border: pw.Border(bottom: pw.BorderSide(color: _line, width: 0.5)),
    ),
    cellPadding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 4),
    cellAlignments: {for (final i in right) i: pw.Alignment.centerRight},
    headerAlignments: {for (final i in right) i: pw.Alignment.centerRight},
  );
}

/// One-athlete report: profile, best results, latest FMS.
Future<Uint8List> athleteReportPdf(
  Athlete a,
  List<TestResult> results,
  List<FmsScreen> screens,
) async {
  final doc = pw.Document(title: '${a.fullName} report', author: 'MBSA');
  final byTest = <String, List<TestResult>>{};
  for (final r in results) {
    byTest.putIfAbsent(r.testId, () => []).add(r);
  }
  final rows = <List<String>>[];
  for (final t in kTests) {
    final list = byTest[t.id];
    if (list == null) continue;
    list.sort((x, y) => y.testedOn.compareTo(x.testedOn));
    final best = list.reduce((x, y) => t.isBetter(y.value, x.value) ? y : x);
    rows.add([
      t.name,
      t.unit,
      best.value.toStringAsFixed(t.decimals),
      list.first.value.toStringAsFixed(t.decimals),
      formatDate(list.first.testedOn),
      '${list.length}',
    ]);
  }
  final latest = screens.isEmpty ? null : screens.first;
  final info = [
    if (a.positionList.isNotEmpty) 'Positions: ${a.positionList.join(', ')}',
    if (a.age != null) 'Age ${a.age} (${a.ageGroup})',
    if (a.team.isNotEmpty) 'Team: ${a.team}',
    if (a.bats != null || a.throws != null)
      'Bats/throws: ${a.bats ?? '-'}/${a.throws ?? '-'}',
  ].join('   ');

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.letter,
      margin: const pw.EdgeInsets.all(36),
      footer: _footer,
      build: (ctx) => [
        _header(a.fullName, 'Athlete report  |  ${formatDate(DateTime.now())}'),
        pw.SizedBox(height: 10),
        pw.Text(info, style: pw.TextStyle(fontSize: 10, color: _muted)),
        _section('Test results'),
        if (rows.isEmpty)
          pw.Text('No tests recorded yet.', style: _cellStyle)
        else
          _table(
            ['Test', 'Unit', 'Best', 'Latest', 'Latest date', 'Tests'],
            rows,
            right: {2, 3, 5},
          ),
        _section('Movement screen (FMS)'),
        if (latest == null)
          pw.Text('No movement screen yet.', style: _cellStyle)
        else ...[
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(
                '${latest.toScores().total}',
                style: pw.TextStyle(
                  fontSize: 28,
                  fontWeight: pw.FontWeight.bold,
                  color: _gold,
                ),
              ),
              pw.SizedBox(width: 6),
              pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 4),
                child: pw.Text(
                  'out of 21  |  ${formatDate(latest.screenedOn)}'
                  '${screens.length > 1 ? '  |  ${_signed(latest.toScores().total - screens[1].toScores().total)} since ${formatDate(screens[1].screenedOn)}' : ''}',
                  style: pw.TextStyle(fontSize: 10, color: _muted),
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 6),
          _fmsScoreTable(latest.toScores()),
          pw.SizedBox(height: 6),
          for (final f in fmsFlags(latest.toScores()))
            pw.Bullet(text: f.message, style: _cellStyle),
        ],
        if (a.notes.isNotEmpty) ...[
          _section('Notes'),
          pw.Text(a.notes, style: _cellStyle),
        ],
      ],
    ),
  );
  return doc.save();
}

String _signed(int n) => n >= 0 ? '+$n' : '$n';

pw.Widget _fmsScoreTable(FmsScores s) => _table(
  ['Test', 'Left', 'Right', 'Score'],
  [
    for (final t in FmsTest.values)
      [
        t.label + (s.clearingPain(t) ? ' (clearing pain)' : ''),
        t.bilateral ? '${s.sides(t).$1}' : '',
        t.bilateral ? '${s.sides(t).$2}' : '',
        '${s.score(t)}',
      ],
  ],
  right: {1, 2, 3},
);

String _ryg(String? c) => switch (c) {
  'red' => 'Red',
  'yellow' => 'Yellow',
  'green' => 'Green',
  _ => '',
};

String _pain(bool? p) => p == null ? '' : (p ? '+ (pain)' : '-');

/// The screen laid out like the paper score sheet (MBSA styling).
pw.Widget fmsScoreSheet(Athlete a, FmsScreen screen) {
  final s = screen.toScores();
  final head = pw.TextStyle(
    fontSize: 9,
    fontWeight: pw.FontWeight.bold,
    color: PdfColors.white,
  );
  final clearStyle = pw.TextStyle(fontSize: 9, color: _teal);
  pw.Widget cell(String t, {pw.TextStyle? style, bool right = false}) =>
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: pw.Text(
          t,
          style: style ?? _cellStyle,
          textAlign: right ? pw.TextAlign.right : pw.TextAlign.left,
        ),
      );
  final rows = <pw.TableRow>[
    pw.TableRow(
      decoration: pw.BoxDecoration(color: _band),
      children: [
        cell('Screen', style: head),
        cell('Side', style: head),
        cell('Raw score', style: head),
        cell('Final score', style: head),
        cell('Comments', style: head),
      ],
    ),
  ];
  void test(FmsTest t) {
    final (l, r) = s.sides(t);
    final sides = t.bilateral ? [('R', r), ('L', l)] : [('', l)];
    for (final (i, (side, raw)) in sides.indexed) {
      rows.add(
        pw.TableRow(
          children: [
            cell(i == 0 ? t.label : ''),
            cell(side),
            cell('$raw', right: true),
            cell(i == 0 ? '${s.score(t)}' : '', right: true),
            cell(i == 0 ? screen.comment(t) : ''),
          ],
        ),
      );
    }
  }

  void clearing(String name, List<(String, String)> sides) {
    for (final (i, (side, value)) in sides.indexed) {
      rows.add(
        pw.TableRow(
          children: [
            cell(i == 0 ? name : '', style: clearStyle),
            cell(side, style: clearStyle),
            cell(value, style: clearStyle),
            cell(''),
            cell(''),
          ],
        ),
      );
    }
  }

  test(FmsTest.deepSquat);
  test(FmsTest.hurdleStep);
  test(FmsTest.inlineLunge);
  clearing('  Ankle clearing: pain +/-', [
    ('R', _pain(screen.ankleClearingPainR)),
    ('L', _pain(screen.ankleClearingPainL)),
  ]);
  clearing('  Ankle clearing: mobility R-Y-G', [
    ('R', _ryg(screen.ankleMobilityR)),
    ('L', _ryg(screen.ankleMobilityL)),
  ]);
  test(FmsTest.shoulderMobility);
  final perSide = screen.shoulderClearingPainL != null;
  clearing(
    '  Shoulder clearing +/-',
    perSide
        ? [
            ('R', _pain(screen.shoulderClearingPainR)),
            ('L', _pain(screen.shoulderClearingPainL)),
          ]
        : [('', _pain(screen.shoulderClearingPain))],
  );
  test(FmsTest.activeStraightLegRaise);
  test(FmsTest.trunkStabilityPushUp);
  clearing('  Extension clearing +/-', [
    ('', _pain(screen.extensionClearingPain)),
  ]);
  test(FmsTest.rotaryStability);
  clearing('  Flexion clearing +/-', [('', _pain(screen.flexionClearingPain))]);
  rows.add(
    pw.TableRow(
      decoration: pw.BoxDecoration(color: _band),
      children: [
        cell('Total screen score', style: head),
        cell('', style: head),
        cell('', style: head),
        cell(
          '${s.total} / 21',
          style: head.copyWith(color: PdfColor.fromHex('#F5B700')),
          right: true,
        ),
        cell('', style: head),
      ],
    ),
  );

  String num(double? v) => v == null
      ? '-'
      : '${v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1)} in';
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Wrap(
        spacing: 18,
        runSpacing: 4,
        children: [
          for (final (k, v) in [
            ('Name', a.fullName),
            ('Date', formatDate(screen.screenedOn)),
            ('DOB', a.birthDate == null ? '-' : formatDate(a.birthDate!)),
            (
              'Age',
              a.birthDate == null
                  ? '-'
                  : '${ageOn(a.birthDate!, screen.screenedOn)}',
            ),
            ('Sex', a.sex == null ? '-' : sexLabel(a.sex)),
            ('Tibia height', num(screen.tibiaHeight)),
            ('Hand length', num(screen.handLength)),
          ])
            pw.RichText(
              text: pw.TextSpan(
                children: [
                  pw.TextSpan(
                    text: '$k: ',
                    style: pw.TextStyle(fontSize: 9.5, color: _muted),
                  ),
                  pw.TextSpan(text: v, style: _cellStyle),
                ],
              ),
            ),
        ],
      ),
      pw.SizedBox(height: 8),
      pw.Table(
        border: pw.TableBorder.all(color: _line, width: 0.6),
        columnWidths: const {
          0: pw.FlexColumnWidth(3.2),
          1: pw.FixedColumnWidth(30),
          2: pw.FixedColumnWidth(60),
          3: pw.FixedColumnWidth(60),
          4: pw.FlexColumnWidth(3),
        },
        children: rows,
      ),
    ],
  );
}

/// The 4-week corrective program from one FMS screen.
Future<Uint8List> fmsProgramPdf(Athlete a, FmsScreen screen) async {
  final s = screen.toScores();
  final program = buildFmsProgram(s);
  final doc = pw.Document(title: '${a.fullName} FMS program', author: 'MBSA');
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.letter,
      margin: const pw.EdgeInsets.all(36),
      footer: _footer,
      build: (ctx) => [
        _header(
          '${a.fullName}: 4-week program',
          'From FMS screen on ${formatDate(screen.screenedOn)}  |  total ${s.total}/21',
        ),
        pw.SizedBox(height: 10),
        _section('Score sheet'),
        fmsScoreSheet(a, screen),
        if (screen.notes.isNotEmpty)
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 6),
            child: pw.Text('Notes: ${screen.notes}', style: _cellStyle),
          ),
        _section('Program'),
        pw.Text(
          program.summary,
          style: pw.TextStyle(fontSize: 11, color: _ink),
        ),
        for (final f in fmsFlags(s))
          pw.Bullet(text: f.message, style: _cellStyle),
        if (program.swaps.isNotEmpty) ...[
          _section('Lift swaps'),
          _table(
            ['Avoid', 'Do instead', 'Why'],
            [
              for (final w in program.swaps) [w.avoid, w.instead, w.reason],
            ],
          ),
        ],
        for (final week in program.weeks) ...[
          _section('Week ${week.week}: ${week.focus}'),
          for (final b in week.blocks) ...[
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 4, bottom: 2),
              child: pw.Text(
                b.note == null ? b.title : '${b.title}  (${b.note})',
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                  color: _ink,
                ),
              ),
            ),
            _table(
              ['Exercise', 'Sets x reps', 'Done'],
              [
                for (final e in b.exercises)
                  [
                    e.note == null ? e.name : '${e.name} (${e.note})',
                    e.dose,
                    '[  ]',
                  ],
              ],
              right: {1},
            ),
          ],
        ],
        pw.SizedBox(height: 12),
        pw.Text(
          'Coaching guide, not medical advice. Anyone with pain should see a '
          'medical professional.',
          style: pw.TextStyle(fontSize: 8.5, color: _muted),
        ),
      ],
    ),
  );
  return doc.save();
}

/// Skill grades and the 4-week development program from one grading.
Future<Uint8List> skillProgramPdf(
  Athlete a,
  SkillGrading now,
  SkillGrading? before,
  SkillProgram program,
) async {
  final scale = now.scale;
  final doc = pw.Document(
    title: '${a.fullName} development program',
    author: 'MBSA',
  );
  String change(String skillId) {
    if (before == null) return '';
    final d = skillChange(now.values, before.values, skillId);
    if (d == null) return '';
    final v = scale == GradeScale.scout
        ? d.round().toString()
        : (d / 15).toStringAsFixed(1);
    return d > 0 ? '+$v' : v;
  }

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.letter,
      margin: const pw.EdgeInsets.all(36),
      footer: _footer,
      build: (ctx) => [
        _header(
          '${a.fullName}: development program',
          'Skill grading on ${formatDate(now.gradedOn)}  |  ${scale.label}',
        ),
        pw.SizedBox(height: 10),
        pw.Text(
          'Overall ${showOnScale(scale, now.average)}'
          '${before == null ? '' : '  (last grading ${formatDate(before.gradedOn)}: ${showOnScale(scale, before.average)})'}',
          style: pw.TextStyle(fontSize: 11, color: _ink),
        ),
        if (!program.isEmpty) ...[
          _section('Focus for the next 4 weeks'),
          for (final g in program.focus)
            pw.Bullet(
              text:
                  '${skillById(g.skillId)!.name}: ${g.value} '
                  '(${gradeLabel(g.scale, g.value)})',
              style: _cellStyle,
            ),
          if (program.strengths.isNotEmpty)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 4),
              child: pw.Text(
                'Strengths to keep: ${program.strengths.map((g) => skillById(g.skillId)!.name).join(', ')}',
                style: pw.TextStyle(fontSize: 9.5, color: _muted),
              ),
            ),
          for (final (weeks, phase) in const [
            ('Weeks 1-2', 'Build the skill'),
            ('Weeks 3-4', 'Game speed'),
          ]) ...[
            _section('$weeks: $phase (3 short sessions a week)'),
            _table(
              ['Drill', 'Skill', 'How', 'Done'],
              [
                for (final d in program.drills.where((d) => d.weeks == weeks))
                  [d.drill.name, d.skill.name, d.drill.how, '[  ] [  ] [  ]'],
              ],
            ),
          ],
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 6),
            child: pw.Text(
              'Grade again after week 4 to see the change.',
              style: pw.TextStyle(fontSize: 9.5, color: _muted),
            ),
          ),
        ],
        _section('All grades'),
        _table(
          ['Area', 'Skill', 'Grade', 'Meaning', if (before != null) 'Change'],
          [
            for (final g in now.values)
              if (skillById(g.skillId) != null)
                [
                  areaOfSkill(g.skillId)!.name,
                  skillById(g.skillId)!.name,
                  '${g.value}',
                  gradeLabel(g.scale, g.value),
                  if (before != null) change(g.skillId),
                ],
          ],
          right: {2, if (before != null) 4},
        ),
        if (now.note.isNotEmpty) ...[
          _section('Note'),
          pw.Text(now.note, style: _cellStyle),
        ],
      ],
    ),
  );
  return doc.save();
}

// ---------------- Player card and parent report card ----------------

pw.Widget _statTile(TestStory st) => pw.Container(
  width: 165,
  padding: const pw.EdgeInsets.all(10),
  decoration: pw.BoxDecoration(
    border: pw.Border.all(color: _line),
    borderRadius: pw.BorderRadius.circular(6),
  ),
  child: pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(st.test.name, style: pw.TextStyle(fontSize: 9, color: _muted)),
      pw.SizedBox(height: 2),
      pw.Text(
        st.test.format(st.best),
        style: pw.TextStyle(
          fontSize: 20,
          fontWeight: pw.FontWeight.bold,
          color: _gold,
        ),
      ),
      pw.Text(
        'Best  |  latest ${st.test.format(st.latest)}',
        style: pw.TextStyle(fontSize: 8, color: _muted),
      ),
      if (st.topPercent != null)
        pw.Text(
          'Top ${st.topPercent}% of ${st.groupSize} at MBSA in age group',
          style: pw.TextStyle(fontSize: 8, color: _teal),
        ),
    ],
  ),
);

/// A one-page player card: best numbers, FMS and skill grade.
Future<Uint8List> playerCardPdf({
  required Athlete athlete,
  required List<TestStory> stories,
  FmsScreen? latestFms,
  String? skillSummary,
  Uint8List? photo,
}) async {
  final a = athlete;
  final doc = pw.Document(title: '${a.fullName} player card', author: 'MBSA');
  final info = [
    if (a.positionList.isNotEmpty) a.positionList.join(' / '),
    if (a.age != null) 'Age ${a.age} (${a.ageGroup})',
    if (a.team.isNotEmpty) a.team,
    if (a.bats != null || a.throws != null)
      'B/T ${a.bats ?? '-'}/${a.throws ?? '-'}',
    a.sportName,
  ].join('   |   ');
  final performance = stories
      .where((s) => !isBodyMeasurement(s.test))
      .take(9)
      .toList();
  final body = stories.where((s) => isBodyMeasurement(s.test)).toList();
  doc.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.letter,
      margin: const pw.EdgeInsets.all(36),
      build: (ctx) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          _header(a.fullName, 'Player card  |  ${formatDate(DateTime.now())}'),
          pw.SizedBox(height: 10),
          if (photo != null)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Container(
                width: 84,
                height: 84,
                decoration: pw.BoxDecoration(
                  shape: pw.BoxShape.circle,
                  border: pw.Border.all(
                    color: PdfColor.fromHex('#F5B700'),
                    width: 2,
                  ),
                  image: pw.DecorationImage(
                    image: pw.MemoryImage(photo),
                    fit: pw.BoxFit.cover,
                  ),
                ),
              ),
            ),
          pw.Text(info, style: pw.TextStyle(fontSize: 11, color: _ink)),
          if (body.isNotEmpty)
            pw.Text(
              body
                  .map((b) => '${b.test.name} ${b.test.format(b.latest)}')
                  .join('   '),
              style: pw.TextStyle(fontSize: 9, color: _muted),
            ),
          _section('Best numbers'),
          if (performance.isEmpty)
            pw.Text('No tests recorded yet.', style: _cellStyle)
          else
            pw.Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final st in performance) _statTile(st)],
            ),
          if (latestFms != null || skillSummary != null) ...[
            _section('Movement and skills'),
            pw.Row(
              children: [
                if (latestFms != null)
                  pw.Expanded(
                    child: pw.Text(
                      'FMS ${latestFms.toScores().total} / 21  '
                      '(${formatDate(latestFms.screenedOn)})',
                      style: pw.TextStyle(fontSize: 12, color: _ink),
                    ),
                  ),
                if (skillSummary != null)
                  pw.Expanded(
                    child: pw.Text(
                      skillSummary,
                      style: pw.TextStyle(fontSize: 12, color: _ink),
                    ),
                  ),
              ],
            ),
          ],
          pw.Spacer(),
          pw.Text(
            'Numbers are from MBSA testing. "Top %" compares best results with '
            'other MBSA athletes in the same age group.',
            style: pw.TextStyle(fontSize: 8, color: _muted),
          ),
          pw.SizedBox(height: 4),
          _footer(ctx),
        ],
      ),
    ),
  );
  return doc.save();
}

/// A friendly progress report for parents.
Future<Uint8List> parentReportPdf({
  required Athlete athlete,
  required String periodLabel,
  required List<TestStory> stories,
  String coachMessage = '',
  FmsScreen? fmsNow,
  FmsScreen? fmsBefore,
  String? skillsLine,
  List<String> nextSteps = const [],
  String? programLine,
  DateTime? nextRetest,
}) async {
  final a = athlete;
  final doc = pw.Document(
    title: '${a.fullName} progress report',
    author: 'MBSA',
  );
  final compared = stories.where((s) => s.baseline != null).toList();
  final improved = compared.where((s) => s.improved).length;
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.letter,
      margin: const pw.EdgeInsets.all(36),
      footer: _footer,
      build: (ctx) => [
        _header(
          '${a.firstName}\'s progress report',
          '$periodLabel  |  ${formatDate(DateTime.now())}',
        ),
        pw.SizedBox(height: 10),
        if (compared.isNotEmpty)
          pw.Text(
            '${a.firstName} improved in $improved of ${compared.length} '
            'tests we can compare.',
            style: pw.TextStyle(
              fontSize: 13,
              fontWeight: pw.FontWeight.bold,
              color: _ink,
            ),
          ),
        if (coachMessage.trim().isNotEmpty) ...[
          _section("Coach's message"),
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border(left: pw.BorderSide(color: _gold, width: 3)),
            ),
            child: pw.Text(coachMessage.trim(), style: _cellStyle),
          ),
        ],
        _section('Test results'),
        if (stories.isEmpty)
          pw.Text('No tests recorded yet.', style: _cellStyle)
        else
          _table(
            ['Test', 'Before', 'Now', 'Change', 'Best ever'],
            [
              for (final st in stories)
                [
                  st.test.name,
                  st.baseline == null
                      ? '-'
                      : '${st.test.format(st.baseline!)} (${formatDate(st.baselineOn!)})',
                  '${st.test.format(st.latest)} (${formatDate(st.latestOn)})',
                  st.changeWords,
                  st.test.format(st.best),
                ],
            ],
            right: {4},
          ),
        if (fmsNow != null) ...[
          _section('Movement screen (FMS)'),
          pw.Text(
            'Score ${fmsNow.toScores().total} out of 21 on ${formatDate(fmsNow.screenedOn)}'
            '${fmsBefore == null ? '' : ' (was ${fmsBefore.toScores().total} on ${formatDate(fmsBefore.screenedOn)})'}. '
            'Higher means the body moves more freely and with more control.',
            style: _cellStyle,
          ),
        ],
        if (skillsLine != null) ...[
          _section('Skills'),
          pw.Text(skillsLine, style: _cellStyle),
        ],
        if (programLine != null) ...[
          _section('Training program'),
          pw.Text(programLine, style: _cellStyle),
        ],
        if (nextSteps.isNotEmpty) ...[
          _section('What we are working on next'),
          for (final n in nextSteps) pw.Bullet(text: n, style: _cellStyle),
        ],
        if (nextRetest != null) ...[
          pw.SizedBox(height: 10),
          pw.Text(
            'Next re-test around ${formatDate(nextRetest)}.',
            style: pw.TextStyle(fontSize: 10, color: _teal),
          ),
        ],
      ],
    ),
  );
  return doc.save();
}
