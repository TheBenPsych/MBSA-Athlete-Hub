import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../config/sports.dart';
import '../data/database.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.db});

  final AppDatabase db;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  List<String>? _enabled;
  String _version = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final enabled = await widget.db.getEnabledSportIds();
    String version = '';
    try {
      final info = await PackageInfo.fromPlatform();
      version = '${info.version} (build ${info.buildNumber})';
    } catch (_) {
      // Not available in some test environments.
    }
    if (!mounted) return;
    setState(() {
      _enabled = enabled;
      _version = version;
    });
  }

  Future<void> _toggle(String id, bool on) async {
    final current = List<String>.of(_enabled ?? const []);
    if (on) {
      if (!current.contains(id)) current.add(id);
    } else {
      // Keep at least one sport turned on.
      if (current.length <= 1) return;
      current.remove(id);
    }
    await widget.db.setEnabledSportIds(current);
    setState(() => _enabled = current);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final enabled = _enabled;
    return ListView(
      padding: const EdgeInsets.all(Space.md),
      children: [
        Text(
          'Settings',
          style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: Space.md),
        _Section(
          title: 'Sports',
          subtitle: 'Turn on the sports your academy trains.',
          child: enabled == null
              ? const Padding(
                  padding: EdgeInsets.all(Space.md),
                  child: Center(child: CircularProgressIndicator()),
                )
              : Column(
                  children: [
                    for (final sport in kSports)
                      SwitchListTile(
                        key: ValueKey('sport-${sport.id}'),
                        title: Text(sport.name),
                        value: enabled.contains(sport.id),
                        onChanged: (on) => _toggle(sport.id, on),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: Space.md),
        const _Section(
          title: 'Privacy',
          subtitle:
              'All athlete data is saved only on this device. '
              'Nothing is sent anywhere. PIN lock arrives in Phase 6.',
        ),
        const SizedBox(height: Space.md),
        _Section(
          title: 'About',
          subtitle: _version.isEmpty
              ? 'MBSA Athlete Hub'
              : 'MBSA Athlete Hub, version $_version',
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.subtitle, this.child});

  final String title;
  final String subtitle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: text.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: Space.xs),
            Text(
              subtitle,
              style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
            ?child,
          ],
        ),
      ),
    );
  }
}
