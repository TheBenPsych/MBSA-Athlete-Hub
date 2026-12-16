import 'package:material_ui/material_ui.dart';

import '../care/care.dart';
import '../data/database.dart';
import '../theme/app_colors.dart';

// ---------------- Client status ----------------

const kClientStatuses = [
  CareOption('lead', 'Lead', Tone.accentAlt, Icons.person_search_outlined),
  CareOption('current', 'Current', Tone.success, Icons.verified_outlined),
  CareOption('paused', 'Paused', Tone.warning, Icons.pause_circle_outline),
  CareOption('former', 'Former', Tone.textSecondary, Icons.history),
];

CareOption clientStatusOption(String code) => kClientStatuses.firstWhere(
  (o) => o.code == code,
  orElse: () => kClientStatuses[1],
);

/// The athlete's client status. When it was never set, archived athletes
/// count as former and everyone else as current (Ben's pick, 2026-12-08).
String clientStatusOf(Athlete a) =>
    a.clientStatus ?? (a.archived ? 'former' : 'current');

// ---------------- Contacts ----------------

const kContactRelations = [
  CareOption('parent', 'Parent', Tone.accentAlt, Icons.family_restroom),
  CareOption('guardian', 'Guardian', Tone.accentAlt, Icons.shield_outlined),
  CareOption('athlete', 'Athlete', Tone.accent, Icons.person_outline),
  CareOption('coach', 'Coach', Tone.success, Icons.sports_outlined),
  CareOption('other', 'Other', Tone.textSecondary, Icons.contacts_outlined),
];

CareOption contactRelation(String code) => kContactRelations.firstWhere(
  (o) => o.code == code,
  orElse: () => kContactRelations.last,
);

// ---------------- Contact log ----------------

const kContactMethods = [
  CareOption('call', 'Call', Tone.accentAlt, Icons.call_outlined),
  CareOption('text', 'Text', Tone.accentAlt, Icons.sms_outlined),
  CareOption('email', 'Email', Tone.accentAlt, Icons.mail_outline),
  CareOption('in_person', 'In person', Tone.accent, Icons.handshake_outlined),
  CareOption('other', 'Other', Tone.textSecondary, Icons.more_horiz),
];

CareOption contactMethod(String code) => kContactMethods.firstWhere(
  (o) => o.code == code,
  orElse: () => kContactMethods.last,
);

// ---------------- Follow-ups ----------------

enum FollowUpWhen {
  overdue('Overdue', Tone.danger),
  today('Today', Tone.accent),
  thisWeek('Next 7 days', Tone.accentAlt),
  later('Later', Tone.textSecondary),
  done('Done', Tone.success);

  const FollowUpWhen(this.label, this.tone);
  final String label;
  final Tone tone;
  Color get color => tone.color;
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Where a follow-up falls compared with [today].
FollowUpWhen followUpWhen(FollowUp f, DateTime today) {
  if (f.doneOn != null) return FollowUpWhen.done;
  final days = _day(f.dueOn).difference(_day(today)).inDays;
  if (days < 0) return FollowUpWhen.overdue;
  if (days == 0) return FollowUpWhen.today;
  if (days <= 7) return FollowUpWhen.thisWeek;
  return FollowUpWhen.later;
}

/// Open follow-ups that need doing today or are late.
List<FollowUp> dueFollowUps(Iterable<FollowUp> open, DateTime today) => [
  for (final f in open)
    if (f.doneOn == null &&
        !f.deleted &&
        followUpWhen(f, today).index <= FollowUpWhen.today.index)
      f,
];

/// The soonest open follow-up for each athlete.
Map<int, FollowUp> nextFollowUpByAthlete(Iterable<FollowUp> open) {
  final result = <int, FollowUp>{};
  for (final f in open) {
    if (f.doneOn != null || f.deleted) continue;
    final cur = result[f.athleteId];
    if (cur == null || f.dueOn.isBefore(cur.dueOn)) result[f.athleteId] = f;
  }
  return result;
}

/// Short "in 3 days" / "2 days late" text for a due date.
String dueText(DateTime due, DateTime today) {
  final days = _day(due).difference(_day(today)).inDays;
  if (days == 0) return 'Today';
  if (days == 1) return 'Tomorrow';
  if (days == -1) return '1 day late';
  if (days < 0) return '${-days} days late';
  return 'In $days days';
}
