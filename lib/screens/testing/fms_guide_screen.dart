import 'package:material_ui/material_ui.dart';

import '../../fms/fms.dart';
import '../../fms/fms_guide.dart';
import '../../fms/fms_program.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';

/// Full plain-language guide to the movement screen.
class FmsGuideScreen extends StatelessWidget {
  const FmsGuideScreen({super.key, this.open});

  /// Test to show expanded when the page opens.
  final FmsTest? open;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('FMS guide')),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            Text('How the movement screen works', style: text.headlineSmall),
            const SizedBox(height: Space.sm),
            Text(
              kFmsIntro,
              style: text.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: Space.lg),
            SectionCard(
              icon: Icons.format_list_numbered,
              title: 'Scores',
              child: Column(
                children: [
                  for (final (n, d) in kFmsScoreKey)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 28,
                            child: Text(
                              n,
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 18,
                                color: scoreColor(int.parse(n)),
                              ),
                            ),
                          ),
                          Expanded(child: Text(d)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            Text(
              'The 7 tests',
              style: text.titleMedium?.copyWith(color: AppColors.accent),
            ),
            const SizedBox(height: Space.sm),
            for (final t in FmsTest.values)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.sm),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      key: PageStorageKey('guide-${t.name}'),
                      initiallyExpanded: open == t,
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: Space.md,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(
                        Space.md,
                        0,
                        Space.md,
                        Space.md,
                      ),
                      title: Text(
                        t.label,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        t.bilateral ? 'Scored left and right' : 'One score',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      expandedCrossAxisAlignment: CrossAxisAlignment.start,
                      children: [FmsTestInfoBody(test: t)],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.healing_outlined,
              title: 'Clearing tests',
              subtitle:
                  'Quick pain checks. They are not scored, but pain on one '
                  'makes the matching test a 0.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final c in kClearingTests)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${c.name} · affects ${c.affects.label}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            c.howTo,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            SectionCard(
              icon: Icons.lightbulb_outline,
              title: 'Reading the results',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final line in kFmsReadingTheResults)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 7, right: 10),
                            child: Icon(
                              Icons.circle,
                              size: 6,
                              color: AppColors.accentAlt,
                            ),
                          ),
                          Expanded(child: Text(line)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            const Text(
              kFmsDisclaimer,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: Space.xl),
          ],
        ),
      ),
    );
  }
}

Color scoreColor(int v) => switch (v) {
  0 => AppColors.danger,
  1 => AppColors.warning,
  2 => AppColors.textPrimary,
  _ => AppColors.success,
};

/// The explanation for one test: what it checks, how, scores, why, drills.
class FmsTestInfoBody extends StatelessWidget {
  const FmsTestInfoBody({super.key, required this.test});

  final FmsTest test;

  @override
  Widget build(BuildContext context) {
    final info = kFmsGuide[test]!;
    final drills = kCorrectives[test]!;
    Widget heading(String s) => Padding(
      padding: const EdgeInsets.only(top: Space.md, bottom: Space.xs),
      child: Text(
        s,
        style: const TextStyle(
          color: AppColors.accentAlt,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
    Widget scoreLine(int n, String d) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            child: Text(
              '$n',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: scoreColor(n),
              ),
            ),
          ),
          Expanded(child: Text(d)),
        ],
      ),
    );
    Widget drill(ProgramExercise e) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(e.name)),
          Text(
            e.dose,
            style: const TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading('What it checks'),
        Text(info.checks),
        heading('How to do it'),
        Text(info.howTo),
        heading('How to score it'),
        scoreLine(3, info.score3),
        scoreLine(2, info.score2),
        scoreLine(1, info.score1),
        scoreLine(0, kScore0),
        heading('Why it matters for players'),
        Text(info.whyItMatters),
        heading('Corrective drills if it scores low'),
        const Text(
          'Weeks 1–2 (mobility)',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        for (final e in drills.mobility) drill(e),
        const SizedBox(height: Space.xs),
        const Text(
          'Weeks 3–4 (control)',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        for (final e in drills.stability) drill(e),
      ],
    );
  }
}

/// Bottom sheet with one test's explanation and a link to the full guide.
Future<void> showFmsInfo(BuildContext context, FmsTest test) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    builder: (ctx) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(ctx).height * 0.85,
          maxWidth: kMaxContentWidth,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.lg),
          children: [
            Row(
              children: [
                const IconTile(icon: Icons.info_outline),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Text(
                    test.label,
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => FmsGuideScreen(open: test),
                    ),
                  );
                },
                icon: const Icon(Icons.menu_book_outlined),
                label: const Text('Open the full FMS guide'),
              ),
            ),
            FmsTestInfoBody(test: test),
          ],
        ),
      ),
    ),
  );
}
