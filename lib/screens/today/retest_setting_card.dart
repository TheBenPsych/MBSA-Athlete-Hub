import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../today/today.dart';
import '../../widgets/common.dart';

/// Settings card: how long before a test is due again on the Today page.
class RetestSettingCard extends StatefulWidget {
  const RetestSettingCard({super.key, required this.db});

  final AppDatabase db;

  @override
  State<RetestSettingCard> createState() => _RetestSettingCardState();
}

class _RetestSettingCardState extends State<RetestSettingCard> {
  int? _weeks;

  @override
  void initState() {
    super.initState();
    loadRetestWeeks(widget.db).then((w) {
      if (mounted) setState(() => _weeks = w);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      icon: Icons.replay,
      title: 'Re-test reminders',
      subtitle:
          'Show a test, FMS screen or skill grading as due on the Today page '
          'after this long. Former and paused clients are left out.',
      child: _weeks == null
          ? null
          : SegmentedButton<int>(
              segments: [
                for (final w in kRetestWeekChoices)
                  ButtonSegment(value: w, label: Text('$w weeks')),
              ],
              selected: {_weeks!},
              showSelectedIcon: false,
              onSelectionChanged: (v) async {
                setState(() => _weeks = v.first);
                await saveRetestWeeks(widget.db, v.first);
              },
            ),
    );
  }
}
