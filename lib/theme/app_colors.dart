import 'package:material_ui/material_ui.dart';

/// Dugout Dark palette in MBSA colors: gold, teal and black.
///
/// Change brand colors here only. Everything else in the app reads from
/// this file.
abstract final class AppColors {
  // ---- MBSA brand ----
  /// MBSA gold: main buttons, selected tab, stat numbers.
  static const Color accent = Color(0xFFF5B700);

  /// MBSA teal: secondary highlights, icons, badges, links.
  static const Color accentAlt = Color(0xFF2DD4BF);

  /// Teal at low strength, for soft backgrounds behind teal icons.
  static const Color accentAltSoft = Color(0x262DD4BF);

  // ---- Black surfaces ----
  static const Color background = Color(0xFF0B0B0C);
  static const Color surface = Color(0xFF141416);
  static const Color surfaceRaised = Color(0xFF1C1C1F);
  static const Color border = Color(0xFF26262B);

  // ---- Text ----
  static const Color textPrimary = Color(0xFFF5F5F4);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color onAccent = Color(0xFF0B0B0C);

  // ---- Status ----
  static const Color success = Color(0xFF4ADE80);
  static const Color warning = Color(0xFFFB923C);

  /// Yellow for the middle rank (green / yellow / red).
  static const Color caution = Color(0xFFEAB308);
  static const Color danger = Color(0xFFF87171);
}
