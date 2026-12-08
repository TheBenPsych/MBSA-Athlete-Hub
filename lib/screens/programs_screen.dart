import 'package:material_ui/material_ui.dart';

import '../widgets/placeholder_view.dart';

class ProgramsScreen extends StatelessWidget {
  const ProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.fitness_center_outlined,
      title: 'Programs',
      message: 'Build training programs for an athlete or a group.',
      phaseLabel: 'Coming in Phase 5',
    );
  }
}
