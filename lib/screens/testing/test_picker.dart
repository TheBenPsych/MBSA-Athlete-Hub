import 'package:material_ui/material_ui.dart';

import '../../config/test_library.dart';
import '../../data/app_scope.dart';
import '../../data/athlete_ext.dart';
import '../../data/database.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Bottom sheet to choose a test from the library.
Future<TestDef?> pickTest(BuildContext context) {
  return showModalBottomSheet<TestDef>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    builder: (ctx) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(ctx).height * 0.8,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(bottom: Space.md),
          children: [
            for (final cat in TestCategory.values) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  Space.lg,
                  Space.md,
                  Space.lg,
                  Space.xs,
                ),
                child: Text(
                  cat.label,
                  style: TextStyle(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              for (final t in kTests.where((t) => t.category == cat))
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: Space.lg,
                  ),
                  title: Text(t.name),
                  trailing: Text(
                    t.unit,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  onTap: () => Navigator.of(ctx).pop(t),
                ),
            ],
          ],
        ),
      ),
    ),
  );
}

/// Bottom sheet to choose one active athlete, with search.
Future<Athlete?> pickAthlete(BuildContext context) async {
  final athletes = await AppScope.of(context).activeAthletes();
  if (!context.mounted) return null;
  if (athletes.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add an athlete first (Athletes tab).')),
    );
    return null;
  }
  return showModalBottomSheet<Athlete>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    builder: (ctx) => _AthletePicker(athletes: athletes),
  );
}

class _AthletePicker extends StatefulWidget {
  const _AthletePicker({required this.athletes});
  final List<Athlete> athletes;

  @override
  State<_AthletePicker> createState() => _AthletePickerState();
}

class _AthletePickerState extends State<_AthletePicker> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final shown = widget.athletes
        .where((a) => a.fullName.toLowerCase().contains(_q.toLowerCase()))
        .toList();
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.8,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                child: TextField(
                  autofocus: widget.athletes.length > 8,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Find athlete',
                  ),
                  onChanged: (v) => setState(() => _q = v),
                ),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final a in shown)
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: Space.lg,
                        ),
                        leading: AthleteAvatar(
                          initials: a.initials,
                          athleteId: a.id,
                          size: 36,
                        ),
                        title: Text(a.fullName),
                        subtitle: a.summary.isEmpty ? null : Text(a.summary),
                        onTap: () => Navigator.of(context).pop(a),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
