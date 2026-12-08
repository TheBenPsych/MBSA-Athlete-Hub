import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import '../screens/athletes_screen.dart';
import '../screens/programs_screen.dart';
import '../screens/progress_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/testing_screen.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class _Destination {
  const _Destination(this.label, this.icon, this.selectedIcon);
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const _destinations = [
  _Destination('Athletes', Icons.groups_outlined, Icons.groups),
  _Destination('Testing', Icons.timer_outlined, Icons.timer),
  _Destination('Programs', Icons.fitness_center_outlined, Icons.fitness_center),
  _Destination('Progress', Icons.show_chart_outlined, Icons.show_chart),
  _Destination('Settings', Icons.settings_outlined, Icons.settings),
];

/// Main frame of the app: side menu on desktop, bottom tabs on phones.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.db});

  final AppDatabase db;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  Widget _page() {
    switch (_index) {
      case 0:
        return const AthletesScreen();
      case 1:
        return const TestingScreen();
      case 2:
        return const ProgramsScreen();
      case 3:
        return const ProgressScreen();
      default:
        return SettingsScreen(db: widget.db);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= kDesktopBreakpoint;

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              labelType: NavigationRailLabelType.all,
              leading: const Padding(
                padding: EdgeInsets.symmetric(vertical: Space.md),
                child: _Logo(),
              ),
              destinations: [
                for (final d in _destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: _page()),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('MBSA Athlete Hub')),
      body: _page(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          for (final d in _destinations)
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

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            'MB',
            style: TextStyle(
              color: AppColors.onAccent,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(height: Space.xs),
        const Text(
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
