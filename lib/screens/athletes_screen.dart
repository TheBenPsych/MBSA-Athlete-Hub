import 'package:material_ui/material_ui.dart';

import '../widgets/placeholder_view.dart';

class AthletesScreen extends StatelessWidget {
  const AthletesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.groups_outlined,
      title: 'Athletes',
      message: 'Add athletes, their positions, teams and guardian contacts.',
      phaseLabel: 'Coming in Phase 2',
    );
  }
}
