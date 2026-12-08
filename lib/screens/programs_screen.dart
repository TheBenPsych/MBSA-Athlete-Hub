import 'package:material_ui/material_ui.dart';

import '../widgets/placeholder_view.dart';

class ProgramsScreen extends StatelessWidget {
  const ProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.fitness_center_outlined,
      title: 'Programs',
      message:
          'Full program builder for athletes and groups is coming. '
          'FMS-based programs are ready now: open an athlete and add an FMS screen.',
      phaseLabel: 'Coming in Phase 5',
    );
  }
}
