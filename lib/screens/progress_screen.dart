import 'package:material_ui/material_ui.dart';

import '../widgets/placeholder_view.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderView(
      icon: Icons.show_chart,
      title: 'Progress',
      message: 'See charts over time and compare athletes and teams.',
      phaseLabel: 'Coming in Phase 4',
    );
  }
}
