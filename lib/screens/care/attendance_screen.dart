import 'package:material_ui/material_ui.dart';

import '../../care/care.dart';
import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../util/format.dart';
import '../../widgets/common.dart';

/// Take attendance for one day: one tap per athlete.
class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key, this.day});

  final DateTime? day;

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  late DateTime _day = dateOnly(widget.day ?? DateTime.now());
  String _query = '';

  void _shiftDay(int days) =>
      setState(() => _day = dateOnly(_day.add(Duration(days: days))));

  @override
  Widget build(BuildContext context) {
    final db = AppScope.of(context);
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Attendance')),
      body: PageBody(
        child: StreamBuilder<List<Athlete>>(
          stream: db.watchAthletes(),
          builder: (context, athletesSnap) {
            return StreamBuilder<Map<int, AttendanceRecord>>(
              stream: db.watchAttendanceOn(_day),
              builder: (context, marksSnap) {
                if (!athletesSnap.hasData || !marksSnap.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final marks = marksSnap.data!;
                final q = _query.trim().toLowerCase();
                final athletes = athletesSnap.data!
                    .where(
                      (a) => q.isEmpty || a.fullName.toLowerCase().contains(q),
                    )
                    .toList();
                final counts = {
                  for (final o in kAttendanceOptions)
                    o.code: marks.values
                        .where((m) => m.status == o.code)
                        .length,
                };
                return ListView(
                  padding: const EdgeInsets.fromLTRB(
                    Space.lg,
                    Space.md,
                    Space.lg,
                    Space.xl,
                  ),
                  children: [
                    Row(
                      children: [
                        IconButton(
                          tooltip: 'Day before',
                          onPressed: () => _shiftDay(-1),
                          icon: const Icon(Icons.chevron_left),
                        ),
                        Expanded(
                          child: TextButton.icon(
                            key: const Key('attendance-day'),
                            onPressed: () async {
                              final d = await pickDay(context, _day);
                              if (d != null) setState(() => _day = dateOnly(d));
                            },
                            icon: const Icon(Icons.event),
                            label: Text(
                              formatDate(_day),
                              style: text.titleMedium,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Next day',
                          onPressed: () => _shiftDay(1),
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.sm),
                    Wrap(
                      spacing: Space.sm,
                      runSpacing: Space.sm,
                      children: [
                        for (final o in kAttendanceOptions)
                          Pill(
                            text: '${o.label} ${counts[o.code]}',
                            color: o.color,
                          ),
                        Pill(
                          text:
                              'Not marked ${athletesSnap.data!.length - marks.length}',
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.md),
                    TextField(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Find an athlete',
                      ),
                      onChanged: (v) => setState(() => _query = v),
                    ),
                    const SizedBox(height: Space.md),
                    if (athletesSnap.data!.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(Space.lg),
                        child: Text(
                          'Add athletes first, then take attendance here.',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    for (final a in athletes)
                      _AttendanceRow(
                        athlete: a,
                        status: marks[a.id]?.status,
                        onPick: (code) => db.setAttendance(
                          a.id,
                          _day,
                          marks[a.id]?.status == code ? null : code,
                        ),
                      ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _AttendanceRow extends StatelessWidget {
  const _AttendanceRow({
    required this.athlete,
    required this.status,
    required this.onPick,
  });

  final Athlete athlete;
  final String? status;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final name = Row(
      children: [
        AthleteAvatar(initials: athlete.initials),
        const SizedBox(width: Space.md),
        Expanded(
          child: Text(
            athlete.fullName,
            style: const TextStyle(fontWeight: FontWeight.w600),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
    final buttons = Wrap(
      spacing: Space.xs + 2,
      runSpacing: Space.xs + 2,
      children: [
        for (final o in kAttendanceOptions)
          _MarkButton(
            key: Key('mark-${athlete.id}-${o.code}'),
            option: o,
            selected: status == o.code,
            onTap: () => onPick(o.code),
          ),
      ],
    );
    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      child: Padding(
        padding: const EdgeInsets.all(Space.sm + 4),
        child: LayoutBuilder(
          builder: (context, c) => c.maxWidth >= 640
              ? Row(
                  children: [
                    Expanded(child: name),
                    buttons,
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    name,
                    const SizedBox(height: Space.sm),
                    buttons,
                  ],
                ),
        ),
      ),
    );
  }
}

class _MarkButton extends StatelessWidget {
  const _MarkButton({
    super.key,
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final CareOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected
            ? option.color.withValues(alpha: 0.2)
            : AppColors.surfaceRaised,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.pill),
          side: BorderSide(
            color: selected ? option.color : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48, minWidth: 76),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    option.icon,
                    size: 18,
                    color: selected ? option.color : AppColors.textSecondary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    option.label,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: selected ? option.color : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
