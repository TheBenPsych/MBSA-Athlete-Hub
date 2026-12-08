import 'package:material_ui/material_ui.dart';

/// Dugout Dark color palette.
///
/// To switch to the real MBSA academy colors, change [accent] and
/// [accentAlt] below. Everything else in the app reads from here.
abstract final class AppColors {
  // ---- Brand accents (PLACEHOLDERS until academy colors are chosen) ----
  /// Main accent: buttons, selected tabs, highlights. "Scoreboard Amber".
  static const Color accent = Color(0xFFFFB020);

  /// Second accent: links, secondary highlights. "Chalk Cyan".
  static const Color accentAlt = Color(0xFF38D9F5);

  // ---- Dugout Dark surfaces ----
  static const Color background = Color(0xFF0E1116);
  static const Color surface = Color(0xFF161B22);
  static const Color surfaceRaised = Color(0xFF1F2630);
  static const Color border = Color(0xFF2A3340);

  // ---- Text ----
  static const Color textPrimary = Color(0xFFE8EDF2);
  static const Color textSecondary = Color(0xFF9AA7B4);
  static const Color onAccent = Color(0xFF0E1116);

  // ---- Status ----
  static const Color success = Color(0xFF3DDC84);
  static const Color warning = Color(0xFFFFD166);
  static const Color danger = Color(0xFFFF5C5C);
}
