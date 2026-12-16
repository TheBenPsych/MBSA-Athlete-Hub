import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import '../screens/athletes/athletes_screen.dart';
import '../screens/today/today_screen.dart';
import '../screens/programs/programs_screen.dart';
import '../screens/progress/progress_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/testing/testing_screen.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../sync/sync_service.dart';
import '../update/startup_update_check.dart';

class _Destination {
  const _Destination(this.label, this.icon, this.selectedIcon);
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const _destinations = [
  _Destination('Today', Icons.wb_sunny_outlined, Icons.wb_sunny),
  _Destination('Athletes', Icons.groups_outlined, Icons.groups),
  _Destination('Testing', Icons.timer_outlined, Icons.timer),
  _Destination('Programs', Icons.fitness_center_outlined, Icons.fitness_center),
  _Destination('Progress', Icons.show_chart_outlined, Icons.show_chart),
  _Destination('Settings', Icons.settings_outlined, Icons.settings),
];

/// Main frame of the app: side menu on desktop, bottom tabs on phones.
class AppShell extends StatefulWidget {
  AppShell({super.key, required this.db, bool? checkForUpdates})
    : checkForUpdates = checkForUpdates ?? kUpdatesSupported;

  final AppDatabase db;

  /// Ask about / run the update check when the app opens (Windows and Android).
  final bool checkForUpdates;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  late final SyncService _sync = SyncService(widget.db);
  AppLifecycleListener? _lifecycle;

  @override
  void initState() {
    super.initState();
    // Sync only runs once the coach has set it up in Settings.
    if (_sync.configured) {
      _sync.startAutoSync();
      _lifecycle = AppLifecycleListener(
        onResume: () {
          if (_sync.isOn) _sync.syncNow(quiet: true);
        },
      );
    }
    if (widget.checkForUpdates) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) runStartupUpdateCheck(context, widget.db);
      });
    }
  }

  Widget _page() {
    switch (_index) {
      case 0:
        return const TodayScreen();
      case 1:
        return const AthletesScreen();
      case 2:
        return const TestingScreen();
      case 3:
        return const ProgramsScreen();
      case 4:
        return const ProgressScreen();
      default:
        return SettingsScreen(db: widget.db, sync: _sync);
    }
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    _sync.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= kDesktopBreakpoint;
    final isWide = width >= kWideDesktopBreakpoint;

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              extended: isWide,
              minExtendedWidth: 232,
              labelType: isWide
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              groupAlignment: -0.85,
              leading: Padding(
                padding: const EdgeInsets.fromLTRB(
                  Space.sm,
                  Space.lg,
                  Space.sm,
                  Space.lg,
                ),
                child: _Logo(showName: isWide),
              ),
              destinations: [
                for (final d in _destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label),
                    padding: const EdgeInsets.symmetric(vertical: Space.xs),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: SafeArea(
                child: _TabSwitch(index: _index, child: _page()),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        titleSpacing: Space.md,
        title: const Row(
          children: [
            _Badge(size: 32),
            SizedBox(width: Space.sm + 4),
            Flexible(
              child: Text('MBSA Athlete Hub', overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => Scaffold(
                  appBar: AppBar(title: const Text('Settings')),
                  body: SettingsScreen(db: widget.db, sync: _sync),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: _TabSwitch(index: _index, child: _page()),
      ),
      bottomNavigationBar: NavigationBar(
        // Settings is in the top bar on phones, so the bar has 5 tabs.
        selectedIndex: _index.clamp(0, _destinations.length - 2),
        onDestinationSelected: (i) => setState(() => _index = i),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          for (final d in _destinations.take(_destinations.length - 1))
            NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: d.label,
            ),
        ],
      ),
    );
  }
}

/// Fades and lifts the new main screen in when a tab is picked.
class _TabSwitch extends StatelessWidget {
  const _TabSwitch({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return child;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeIn,
      // Only the new screen is shown while it animates in.
      layoutBuilder: (current, previous) => current ?? const SizedBox(),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, .02),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      ),
      child: KeyedSubtree(key: ValueKey(index), child: child),
    );
  }
}

/// The gold "MB" square used as the app mark.
class _Badge extends StatelessWidget {
  const _Badge({this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Text(
        'MB',
        style: TextStyle(
          color: AppColors.onAccent,
          fontWeight: FontWeight.w900,
          fontSize: size * 0.4,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.showName});

  final bool showName;

  @override
  Widget build(BuildContext context) {
    if (showName) {
      return const SizedBox(
        width: 200,
        child: Row(
          children: [
            _Badge(),
            SizedBox(width: Space.sm + 4),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MBSA',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Athlete Hub',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.accentAlt,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return const Column(
      children: [
        _Badge(),
        SizedBox(height: Space.xs + 2),
        Text(
          'MBSA',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
