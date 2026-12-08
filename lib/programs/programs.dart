import '../data/database.dart';

/// How far along a started program is.
class ProgramProgress {
  const ProgramProgress({
    required this.total,
    required this.done,
    required this.week,
    required this.finished,
    required this.recheckDue,
  });

  /// Sessions in the whole program, for example 12 (4 weeks x 3).
  final int total;
  final int done;

  /// Calendar week the program is in now (1 based), capped at its length.
  final int week;
  final bool finished;

  /// All sessions done or the weeks are over: time to re-screen or regrade.
  final bool recheckDue;

  double get fraction => total == 0 ? 0 : (done / total).clamp(0, 1);
}

ProgramProgress programProgress(AssignedProgram p, DateTime today) {
  final total = p.weeks * p.sessionsPerWeek;
  final start = DateTime(p.startedOn.year, p.startedOn.month, p.startedOn.day);
  final now = DateTime(today.year, today.month, today.day);
  final days = now.difference(start).inDays;
  final week = days < 0 ? 1 : (days ~/ 7 + 1).clamp(1, p.weeks);
  final finished = p.finishedOn != null;
  final overTime = days >= p.weeks * 7;
  return ProgramProgress(
    total: total,
    done: p.sessionsDone.clamp(0, total),
    week: week,
    finished: finished,
    recheckDue: !finished && (p.sessionsDone >= total || overTime),
  );
}

/// What re-checking means for this kind of program.
String recheckLabel(String kind) =>
    kind == 'fms' ? 'Re-screen (FMS)' : 'Regrade skills';

/// The coach's extra drills, one per line, without blank lines.
List<String> coachDrillLines(String raw) => [
  for (final l in raw.split('\n'))
    if (l.trim().isNotEmpty) l.trim(),
];
