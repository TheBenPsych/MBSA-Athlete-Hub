import 'package:material_ui/material_ui.dart';

import '../widgets/placeholder_view.dart';

class TestingScreen extends StatelessWidget {
  const TestingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.timer_outlined,
      title: 'Testing',
      message: 'Record sprint times, velocities, measurements, attendance and notes.',
      phaseLabel: 'Coming in Phase 3',
    );
  }
}
