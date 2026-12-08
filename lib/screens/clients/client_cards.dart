import 'package:material_ui/material_ui.dart';

import '../../clients/clients.dart';
import '../../data/app_scope.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';
import '../care/care_forms.dart';
import 'client_forms.dart';

/// A small colored badge for a client status.
class ClientStatusPill extends StatelessWidget {
  const ClientStatusPill(this.code, {super.key});

  final String code;

  @override
  Widget build(BuildContext context) {
    final o = clientStatusOption(code);
    return Pill(text: o.label, color: o.color);
  }
}

/// Profile card: client status and the people to contact.
class ClientCard extends StatelessWidget {
  const ClientCard({super.key, required this.athlete});

  final Athlete athlete;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final a = athlete;
    final status = clientStatusOf(a);
    return StreamBuilder<List<ClientContact>>(
      stream: db.watchContactsForAthlete(a.id),
      builder: (context, snap) {
        final contacts = snap.data ?? const <ClientContact>[];
        return SectionCard(
          icon: Icons.badge_outlined,
          title: 'Client',
          subtitle: 'Status and the people to contact.',
          trailing: FilledButton.tonalIcon(
            key: const Key('add-contact'),
            onPressed: () => showContactForm(context, db, athleteId: a.id),
            icon: const Icon(Icons.add),
            label: const Text('Contact'),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CareChoice(
                keyPrefix: 'client-status',
                options: kClientStatuses,
                value: status,
                onChanged: (v) => db.setClientStatus(a.id, v),
              ),
              if (a.clientStatus == null)
                const Padding(
                  padding: EdgeInsets.only(top: Space.xs),
                  child: Text(
                    'Not set yet, so it follows Archive. Tap one to set it.',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
              const SizedBox(height: Space.sm),
              if (a.guardianName.isNotEmpty || a.guardianPhone.isNotEmpty)
                _ContactRow(
                  icon: Icons.shield_outlined,
                  title: a.guardianName.isEmpty ? 'Guardian' : a.guardianName,
                  subtitle: [
                    'Guardian (profile)',
                    if (a.guardianPhone.isNotEmpty) a.guardianPhone,
                    if (a.guardianEmail.isNotEmpty) a.guardianEmail,
                  ].join(' · '),
                ),
              for (final c in contacts)
                _ContactRow(
                  icon: contactRelation(c.relation).icon,
                  title: c.name,
                  subtitle: [
                    contactRelation(c.relation).label,
                    if (c.phone.isNotEmpty) c.phone,
                    if (c.email.isNotEmpty) c.email,
                    if (c.notes.isNotEmpty) c.notes,
                  ].join(' · '),
                  onTap: () =>
                      showContactForm(context, db, athleteId: a.id, contact: c),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: AppColors.accentAlt),
    title: Text(title),
    subtitle: Text(
      subtitle,
      style: const TextStyle(color: AppColors.textSecondary),
    ),
    trailing: onTap == null ? null : const Icon(Icons.edit_outlined, size: 18),
    onTap: onTap,
  );
}

/// One follow-up with a done box.
class FollowUpTile extends StatelessWidget {
  const FollowUpTile({super.key, required this.followUp, this.athleteName});

  final FollowUp followUp;

  /// Shown on the all-clients list.
  final String? athleteName;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final f = followUp;
    final today = DateTime.now();
    final when = followUpWhen(f, today);
    final done = f.doneOn != null;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Checkbox(
        key: Key('follow-up-done-${f.id}'),
        value: done,
        onChanged: (v) => db.setFollowUpDone(f.id, v ?? false),
      ),
      title: Text(
        athleteName == null ? f.reason : '$athleteName: ${f.reason}',
        style: TextStyle(
          decoration: done ? TextDecoration.lineThrough : null,
          color: done ? AppColors.textSecondary : null,
        ),
      ),
      subtitle: Text(
        done
            ? 'Done ${formatDate(f.doneOn!)}'
            : '${formatDate(f.dueOn)} · ${dueText(f.dueOn, today)}',
        style: TextStyle(color: done ? AppColors.textSecondary : when.color),
      ),
      onTap: () =>
          showFollowUpForm(context, db, athleteId: f.athleteId, followUp: f),
    );
  }
}

/// Profile card: follow-ups to do for this client.
class FollowUpsCard extends StatefulWidget {
  const FollowUpsCard({super.key, required this.athlete});

  final Athlete athlete;

  @override
  State<FollowUpsCard> createState() => _FollowUpsCardState();
}

class _FollowUpsCardState extends State<FollowUpsCard> {
  bool _showDone = false;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final a = widget.athlete;
    return StreamBuilder<List<FollowUp>>(
      stream: db.watchFollowUpsForAthlete(a.id),
      builder: (context, snap) {
        final all = snap.data ?? const <FollowUp>[];
        final open = all.where((f) => f.doneOn == null).toList();
        final done = all.where((f) => f.doneOn != null).toList().reversed;
        return SectionCard(
          icon: Icons.event_note_outlined,
          title: 'Follow-ups',
          subtitle: open.isEmpty
              ? 'Nothing to do. Add one to get a reminder on the list.'
              : '${open.length} open. Tick one when it is done.',
          trailing: FilledButton.tonalIcon(
            key: const Key('add-follow-up'),
            onPressed: () => showFollowUpForm(context, db, athleteId: a.id),
            icon: const Icon(Icons.add),
            label: const Text('Add'),
          ),
          child: all.isEmpty
              ? null
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final f in open) FollowUpTile(followUp: f),
                    if (done.isNotEmpty)
                      TextButton(
                        onPressed: () => setState(() => _showDone = !_showDone),
                        child: Text(
                          _showDone
                              ? 'Hide done'
                              : 'Show done (${done.length})',
                        ),
                      ),
                    if (_showDone)
                      for (final f in done) FollowUpTile(followUp: f),
                  ],
                ),
        );
      },
    );
  }
}

/// Profile card: calls, texts, emails and meetings with this client.
class ContactLogCard extends StatefulWidget {
  const ContactLogCard({super.key, required this.athlete});

  final Athlete athlete;

  @override
  State<ContactLogCard> createState() => _ContactLogCardState();
}

class _ContactLogCardState extends State<ContactLogCard> {
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final a = widget.athlete;
    return StreamBuilder<List<ContactLog>>(
      stream: db.watchContactLogsForAthlete(a.id),
      builder: (context, snap) {
        final logs = snap.data ?? const <ContactLog>[];
        final shown = _showAll ? logs : logs.take(5).toList();
        return SectionCard(
          icon: Icons.forum_outlined,
          title: 'Contact log',
          subtitle: logs.isEmpty
              ? 'Keep track of calls, texts and talks with the family.'
              : 'Last contact ${formatDate(logs.first.loggedOn)}.',
          trailing: FilledButton.tonalIcon(
            key: const Key('add-log'),
            onPressed: () => showContactLogForm(context, db, athleteId: a.id),
            icon: const Icon(Icons.add),
            label: const Text('Log'),
          ),
          child: logs.isEmpty
              ? null
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final l in shown)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          contactMethod(l.method).icon,
                          color: AppColors.accentAlt,
                        ),
                        title: Text(l.summary),
                        subtitle: Text(
                          [
                            formatDate(l.loggedOn),
                            contactMethod(l.method).label,
                            if (l.withWhom.isNotEmpty) 'with ${l.withWhom}',
                          ].join(' · '),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        onTap: () => showContactLogForm(
                          context,
                          db,
                          athleteId: a.id,
                          log: l,
                        ),
                      ),
                    if (logs.length > shown.length)
                      TextButton(
                        onPressed: () => setState(() => _showAll = true),
                        child: Text('Show all ${logs.length}'),
                      ),
                  ],
                ),
        );
      },
    );
  }
}
