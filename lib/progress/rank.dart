import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Where an athlete's best sits in their age group at MBSA.
enum RankTier {
  top('Top third', Icons.arrow_upward),
  middle('Middle', Icons.remove),
  lower('Lower third', Icons.arrow_downward);

  const RankTier(this.label, this.icon);
  final String label;
  final IconData icon;

  /// Green, yellow or red. Always shown with a word and an icon too.
  Color get color => switch (this) {
    RankTier.top => AppColors.success,
    RankTier.middle => AppColors.caution,
    RankTier.lower => AppColors.danger,
  };
}

/// Tier for a "top X%" rank (1 to 100), split in thirds.
RankTier rankTier(int topPercent) {
  if (topPercent <= 33) return RankTier.top;
  if (topPercent <= 67) return RankTier.middle;
  return RankTier.lower;
}

/// Words for a rank, for example "Top 20% · 15U" or "Middle · 15U".
String rankWords(int topPercent, String group) {
  final tier = rankTier(topPercent);
  return tier == RankTier.top
      ? 'Top $topPercent% · $group'
      : '${tier.label} · $group';
}

/// A colored dot, an arrow and words for the athlete's age-group rank.
class RankChip extends StatelessWidget {
  const RankChip({super.key, required this.topPercent, required this.group});

  final int topPercent;
  final String group;

  @override
  Widget build(BuildContext context) {
    final tier = rankTier(topPercent);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 4),
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: tier.color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(tier.icon, size: 13, color: tier.color),
        ),
        const SizedBox(width: 2),
        Flexible(
          child: Text(
            rankWords(topPercent, group),
            style: TextStyle(
              color: tier.color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
