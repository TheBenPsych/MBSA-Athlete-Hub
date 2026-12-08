import 'package:material_ui/material_ui.dart';

import '../../data/app_scope.dart';
import '../../data/database.dart';
import '../../util/format.dart';
import 'program_detail_screen.dart';

/// Starts a 4-week program for [athleteId] from an FMS screen or a skill
/// grading, then opens it. If this source already has a running program,
/// that one is opened instead.
Future<void> startProgram(
  BuildContext context, {
  required int athleteId,
  required String kind,
  required String sourceRef,
  required String title,
}) async {
  final db = AppScope.of(context);
  final existing = (await db.allPrograms()).where(
    (p) => p.sourceRef == sourceRef && p.finishedOn == null,
  );
  final int id;
  if (existing.isNotEmpty) {
    id = existing.first.id;
  } else {
    id = await db.addProgram(
      AssignedProgramsCompanion.insert(
        athleteId: athleteId,
        kind: kind,
        sourceRef: sourceRef,
        title: title,
        startedOn: dateOnly(DateTime.now()),
      ),
    );
  }
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        existing.isNotEmpty
            ? 'This program is already running.'
            : 'Program started. Find it on the Programs tab.',
      ),
    ),
  );
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => ProgramDetailScreen(programId: id)),
  );
}

/// App-bar button for result screens.
class StartProgramButton extends StatelessWidget {
  const StartProgramButton({
    super.key,
    required this.athleteId,
    required this.kind,
    required this.sourceRef,
    required this.title,
  });

  final int athleteId;
  final String kind;
  final String sourceRef;
  final String title;

  @override
  Widget build(BuildContext context) => IconButton(
    key: const Key('start-program'),
    tooltip: 'Start this program (track sessions)',
    icon: const Icon(Icons.play_circle_outline),
    onPressed: () => startProgram(
      context,
      athleteId: athleteId,
      kind: kind,
      sourceRef: sourceRef,
      title: title,
    ),
  );
}
