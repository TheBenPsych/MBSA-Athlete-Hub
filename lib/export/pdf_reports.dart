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
