import 'package:material_ui/material_ui.dart';

import '../../config/test_library.dart';
import '../../data/app_scope.dart';
import '../../testday/test_day.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'battery_screen.dart';

/// "Test day" card on the Testing page: presets like Fall Combine plus the
/// coach's own batteries.
class BatterySection extends StatefulWidget {
  const BatterySection({super.key});

  @override
  State<BatterySection> createState() => _BatterySectionState();
}

class _BatterySectionState extends State<BatterySection> {
  List<TestBattery>? _custom;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_custom == null) _reload();
  }

  Future<void> _reload() async {
    final list = await loadCustomBatteries(AppScope.of(context));
    if (mounted) setState(() => _custom = list);
  }

  void _open(TestBattery b) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => BatteryScreen(battery: b)));
  }

  Future<void> _edit([TestBattery? existing]) async {
    final result = await showBatteryEditor(context, existing);
    if (result == null || !mounted) return;
    final db = AppScope.of(context);
    final list = [...?_custom];
    final i = list.indexWhere((b) => b.id == result.id);
    if (result.testIds.isEmpty) {
      if (i >= 0) list.removeAt(i);
    } else if (i >= 0) {
      list[i] = result;
    } else {
      list.add(result);
    }
    await saveCustomBatteries(db, list);
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final all = [...kPresetBatteries, ...?_custom];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.xs,
            Space.lg,
            Space.xs,
            Space.sm,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.event_available_outlined,
                size: 18,
                color: AppColors.accentAlt,
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  'Test day (several tests at once)',
                  style: text.titleSmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton.icon(
                key: const Key('new-battery'),
                onPressed: () => _edit(),
                icon: const Icon(Icons.add),
                label: const Text('New'),
              ),
            ],
          ),
        ),
        Wrap(
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            for (final b in all)
              SizedBox(
                width: 240,
                child: Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    key: Key('battery-${b.id}'),
                    onTap: () => _open(b),
                    onLongPress: b.builtIn ? null : () => _edit(b),
                    child: Padding(
                      padding: const EdgeInsets.all(Space.md),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(b.name, style: text.titleSmall),
                                const SizedBox(height: 2),
                                Text(
                                  '${b.testIds.length} tests'
                                  '${b.builtIn ? '' : ' · yours'}',
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (!b.builtIn)
                            IconButton(
                              tooltip: 'Edit',
                              icon: const Icon(Icons.edit_outlined, size: 20),
                              onPressed: () => _edit(b),
                            )
                          else
                            const Icon(
                              Icons.chevron_right,
                              color: AppColors.accent,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Create or edit a custom battery. Returns a battery with no tests when the
/// coach deletes it, or null when they cancel.
Future<TestBattery?> showBatteryEditor(
  BuildContext context,
  TestBattery? existing,
) {
  final name = TextEditingController(text: existing?.name ?? '');
  final picked = <String>{...?existing?.testIds};
  return showDialog<TestBattery>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: Text(existing == null ? 'New test battery' : 'Edit battery'),
        content: SizedBox(
          width: 420,
          child: ListView(
            shrinkWrap: true,
            children: [
              TextField(
                key: const Key('battery-name'),
                controller: name,
                decoration: const InputDecoration(labelText: 'Name'),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: Space.md),
              for (final t in kTests)
                CheckboxListTile(
                  key: Key('battery-test-${t.id}'),
                  dense: true,
                  value: picked.contains(t.id),
                  title: Text(t.name),
                  subtitle: Text(t.category.label),
                  onChanged: (v) => setState(
                    () => v == true ? picked.add(t.id) : picked.remove(t.id),
                  ),
                ),
            ],
          ),
        ),
        actions: [
          if (existing != null)
            TextButton(
              onPressed: () => Navigator.pop(
                c,
                TestBattery(id: existing.id, name: existing.name, testIds: []),
              ),
              style: TextButton.styleFrom(foregroundColor: AppColors.danger),
              child: const Text('Delete'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('battery-save'),
            onPressed: name.text.trim().isEmpty || picked.isEmpty
                ? null
                : () => Navigator.pop(
                    c,
                    TestBattery(
                      id:
                          existing?.id ??
                          'custom_${DateTime.now().millisecondsSinceEpoch}',
                      name: name.text.trim(),
                      // Keep the library order so the screen reads the same
                      // way every time.
                      testIds: [
                        for (final t in kTests)
                          if (picked.contains(t.id)) t.id,
                      ],
                    ),
                  ),
            child: const Text('Save'),
          ),
        ],
      ),
    ),
  );
}
