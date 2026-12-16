import '../backup/backup_card.dart';
import 'today/retest_setting_card.dart';

import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../config/sports.dart';
import '../data/database.dart';
import '../sync/sync_service.dart';
import '../sync/sync_widgets.dart';
import '../widgets/common.dart';
import '../theme/app_colors.dart';
import '../theme/app_look.dart';
import '../theme/app_theme.dart';
import '../update/update_dialogs.dart';
import '../update/updater.dart';
import '../security/pin_settings_card.dart';
import '../export/export_actions.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.db, this.sync});

  final AppDatabase db;

  /// Null in tests that don't need sync.
  final SyncService? sync;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  List<String>? _enabled;
  String _version = '';
  late final Updater _updater = Updater(widget.db);
  bool _autoUpdate = false;
  DateTime? _lastCheck;
  bool _checking = false;
  String? _updateStatus;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final enabled = await widget.db.getEnabledSportIds();
    final auto = await _updater.autoCheckSetting();
    final last = await _updater.lastCheck();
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
      _autoUpdate = auto ?? false;
      _lastCheck = last;
    });
  }

  Future<void> _setAutoUpdate(bool on) async {
    await _updater.setAutoCheck(on);
    if (mounted) setState(() => _autoUpdate = on);
  }

  Future<void> _checkNow() async {
    setState(() {
      _checking = true;
      _updateStatus = null;
    });
    final check = await _updater.check();
    final last = await _updater.lastCheck();
    if (!mounted) return;
    setState(() {
      _checking = false;
      _lastCheck = last;
      if (check.error != null) {
        _updateStatus = check.error;
      } else if (check.hasUpdate) {
        _updateStatus = 'Version ${check.release!.version} is available.';
      } else {
        _updateStatus =
            'You have the latest version '
            '(${check.currentVersion}).';
      }
    });
    if (check.hasUpdate && mounted) {
      await showUpdateDialog(context, _updater, check);
    }
  }

  String _lastCheckText() {
    final last = _lastCheck;
    if (last == null) return 'Never checked';
    final l = last.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return 'Last checked ${l.year}-${two(l.month)}-${two(l.day)} '
        '${two(l.hour)}:${two(l.minute)}';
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
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            Text('Settings', style: text.headlineSmall),
            const SizedBox(height: Space.lg),
            SectionCard(
              icon: Icons.contrast,
              title: 'Look',
              subtitle:
                  'Dark is easy on the eyes indoors. Light is easier to read '
                  'outdoors or in a bright gym. Saved on this device.',
              child: Align(
                alignment: Alignment.centerLeft,
                child: SegmentedButton<bool>(
                  key: const Key('look-switch'),
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('Dark'),
                      icon: Icon(Icons.dark_mode_outlined),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('Light'),
                      icon: Icon(Icons.light_mode_outlined),
                    ),
                  ],
                  selected: {AppLook.isLight},
                  onSelectionChanged: (s) async {
                    await AppLook.choose(widget.db, light: s.first);
                    if (mounted) setState(() {});
                  },
                ),
              ),
            ),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.sports_baseball_outlined,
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
                            contentPadding: EdgeInsets.zero,
                            title: Text(sport.name),
                            value: enabled.contains(sport.id),
                            onChanged: (on) => _toggle(sport.id, on),
                          ),
                      ],
                    ),
            ),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.system_update_alt,
              title: 'App updates',
              subtitle:
                  'Get new versions from GitHub, where MBSA Athlete Hub is '
                  'published. Only the version check is sent: no athlete data.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SwitchListTile(
                    key: const ValueKey('auto-update-switch'),
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Check for updates automatically'),
                    subtitle: const Text('Once each time the app opens'),
                    value: _autoUpdate,
                    onChanged: _setAutoUpdate,
                  ),
                  const SizedBox(height: Space.sm),
                  Wrap(
                    spacing: Space.md,
                    runSpacing: Space.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      OutlinedButton.icon(
                        key: const ValueKey('check-updates-now'),
                        onPressed: _checking ? null : _checkNow,
                        icon: _checking
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.refresh),
                        label: Text(
                          _checking ? 'Checking…' : 'Check for updates now',
                        ),
                      ),
                      Text(
                        _lastCheckText(),
                        style: text.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  if (_updateStatus != null) ...[
                    const SizedBox(height: Space.sm),
                    Text(_updateStatus!, key: const ValueKey('update-status')),
                  ],
                ],
              ),
            ),
            if (widget.sync != null) ...[
              const SizedBox(height: Space.md),
              SyncCard(sync: widget.sync!),
            ],
            const SizedBox(height: Space.md),
            PinSettingsCard(db: widget.db),
            const SizedBox(height: Space.md),
            BackupCard(db: widget.db),
            const SizedBox(height: Space.md),
            RetestSettingCard(db: widget.db),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.file_download_outlined,
              title: 'Export data',
              subtitle: 'Spreadsheet files (CSV) that open in Excel or Google Sheets.',
              child: Wrap(
                spacing: Space.sm,
                runSpacing: Space.sm,
                children: [
                  for (final (key, label) in const [
                    ('athletes', 'Athletes'),
                    ('results', 'Test results'),
                    ('fms', 'FMS screens'),
                    ('skills', 'Skill grades'),
                    ('injuries', 'Injuries'),
                    ('notes', 'Coach notes'),
                    ('clients', 'Client list'),
                    ('contact_log', 'Contact log'),
                  ])
                    OutlinedButton.icon(
                      onPressed: () => exportCsv(context, widget.db, key),
                      icon: const Icon(Icons.table_view_outlined),
                      label: Text(label),
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            const SectionCard(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy',
              subtitle:
                  'All athlete data is saved on this device. Nothing is sent '
                  'anywhere unless you turn it on: the update check, and Sync, '
                  'which keeps a passphrase-locked copy in your own Google '
                  'Drive that Google cannot read.',
            ),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.info_outline,
              title: 'About',
              subtitle: _version.isEmpty
                  ? 'MBSA Athlete Hub'
                  : 'MBSA Athlete Hub, version $_version',
            ),
          ],
        ),
      ),
    );
  }
}
