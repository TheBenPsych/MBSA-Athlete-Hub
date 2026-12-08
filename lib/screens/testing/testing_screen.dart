import 'package:material_ui/material_ui.dart';

import '../../config/test_library.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import 'battery_section.dart';
import 'import_screen.dart';
import 'fms_entry_screen.dart';
import 'fms_guide_screen.dart';
import 'test_entry_screen.dart';
import 'test_picker.dart';

/// Testing home: the FMS screen and the performance test library.
class TestingScreen extends StatelessWidget {
  const TestingScreen({super.key});

  IconData _icon(TestCategory c) => switch (c) {
    TestCategory.speed => Icons.directions_run,
    TestCategory.hitting => Icons.sports_baseball_outlined,
    TestCategory.throwing => Icons.speed,
    TestCategory.power => Icons.bolt,
    TestCategory.strength => Icons.fitness_center,
    TestCategory.body => Icons.straighten,
  };

  Future<void> _startFms(BuildContext context) async {
    final athlete = await pickAthlete(context);
    if (athlete == null || !context.mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => FmsEntryScreen(athlete: athlete)),
    );
  }

  void _openTest(BuildContext context, TestDef t) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => TestEntryScreen(test: t)));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return PageBody(
      child: ListView(
        padding: const EdgeInsets.all(Space.lg),
        children: [
          Text('Testing', style: text.headlineSmall),
          const SizedBox(height: Space.xs),
          const Text(
            'Pick a test to enter results for many athletes at once.',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: Space.lg),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _startFms(context),
              child: Padding(
                padding: const EdgeInsets.all(Space.md + 4),
                child: Row(
                  children: [
                    const IconTile(icon: Icons.accessibility_new, size: 48),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('FMS movement screen', style: text.titleMedium),
                          const SizedBox(height: 2),
                          const Text(
                            'Score the 7 tests, see flags, and get a '
                            '4-week corrective program.',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.accent),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const FmsGuideScreen()),
              ),
              icon: const Icon(Icons.menu_book_outlined),
              label: const Text('FMS guide: what each test means'),
            ),
          ),
          const BatterySection(),
          const SizedBox(height: Space.sm),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              key: const Key('import-csv'),
              leading: const Icon(
                Icons.upload_file_outlined,
                color: AppColors.accentAlt,
              ),
              title: const Text('Import from Blast, Rapsodo or HitTrax'),
              subtitle: const Text(
                'Bring in exit velo, bat speed and pitch velo from a CSV '
                'export. Keeps the best of each day.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => startCsvImport(context),
            ),
          ),
          for (final cat in TestCategory.values) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                Space.xs,
                Space.lg,
                Space.xs,
                Space.sm,
              ),
              child: Row(
                children: [
                  Icon(_icon(cat), size: 18, color: AppColors.accentAlt),
                  const SizedBox(width: Space.sm),
                  Text(
                    cat.label,
                    style: text.titleSmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (final (i, t)
                      in kTests.where((t) => t.category == cat).indexed) ...[
                    if (i > 0) const Divider(indent: Space.md),
                    ListTile(
                      title: Text(t.name),
                      subtitle: Text(
                        t.lowerIsBetter
                            ? 'Lower is better · ${t.unit}'
                            : (isBodyMeasurement(t)
                                  ? 'Measurement · ${t.unit}'
                                  : 'Higher is better · ${t.unit}'),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openTest(context, t),
                    ),
                  ],
                ],
              ),
            ),
          ],
          const SizedBox(height: Space.xl),
        ],
      ),
    );
  }
}
