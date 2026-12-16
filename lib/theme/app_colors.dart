import 'package:material_ui/material_ui.dart';

/// One full set of app colors. The app has two: Dugout Dark (the default)
/// and Dugout Light, picked in Settings.
class AppPalette {
  const AppPalette({
    required this.brightness,
    required this.accent,
    required this.accentFill,
    required this.onAccent,
    required this.accentAlt,
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.success,
    required this.warning,
    required this.caution,
    required this.danger,
  });

  final Brightness brightness;

  /// MBSA gold for text, icons, outlines and stat numbers.
  final Color accent;

  /// MBSA gold for filled buttons and badges (with [onAccent] on top).
  final Color accentFill;
  final Color onAccent;

  /// MBSA teal.
  final Color accentAlt;
  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color success;
  final Color warning;
  final Color caution;
  final Color danger;

  bool get isDark => brightness == Brightness.dark;
}

/// Dugout Dark in MBSA gold, teal and black. The app's main look.
const kDugoutDark = AppPalette(
  brightness: Brightness.dark,
  accent: Color(0xFFF5B700),
  accentFill: Color(0xFFF5B700),
  onAccent: Color(0xFF0B0B0C),
  accentAlt: Color(0xFF2DD4BF),
  background: Color(0xFF0B0B0C),
  surface: Color(0xFF141416),
  surfaceRaised: Color(0xFF1C1C1F),
  border: Color(0xFF26262B),
  textPrimary: Color(0xFFF5F5F4),
  textSecondary: Color(0xFFA1A1AA),
  success: Color(0xFF4ADE80),
  warning: Color(0xFFFB923C),
  caution: Color(0xFFEAB308),
  danger: Color(0xFFF87171),
);

/// Dugout Light: white background for bright gyms and outdoors. Gold text
/// is a deeper gold so it stays readable on white (WCAG AA); buttons keep
/// the bright MBSA gold.
const kDugoutLight = AppPalette(
  brightness: Brightness.light,
  accent: Color(0xFF9A6500),
  accentFill: Color(0xFFF5B700),
  onAccent: Color(0xFF0B0B0C),
  accentAlt: Color(0xFF0F766E),
  background: Color(0xFFF6F6F4),
  surface: Color(0xFFFFFFFF),
  surfaceRaised: Color(0xFFEFEFEC),
  border: Color(0xFFDCDCD7),
  textPrimary: Color(0xFF111113),
  textSecondary: Color(0xFF55555D),
  success: Color(0xFF15803D),
  warning: Color(0xFFB45309),
  caution: Color(0xFFA16207),
  danger: Color(0xFFB91C1C),
);

/// The app's colors, read from the look picked in Settings.
///
/// Change brand colors in [kDugoutDark] and [kDugoutLight] only. Everything
/// else in the app reads from here, so colors are never `const` in widgets.
abstract final class AppColors {
  /// The look in use now. Change it with [AppLook.choose], which also
  /// redraws the app.
  static AppPalette palette = kDugoutDark;

  static AppPalette get _p => palette;

  // ---- MBSA brand ----
  /// MBSA gold: stat numbers, selected things, gold text and icons.
  static Color get accent => _p.accent;

  /// MBSA gold for filled buttons and badges.
  static Color get accentFill => _p.accentFill;

  /// MBSA teal: secondary highlights, icons, badges, links.
  static Color get accentAlt => _p.accentAlt;

  /// Teal at low strength, for soft backgrounds behind teal icons.
  static Color get accentAltSoft => _p.accentAlt.withValues(alpha: .15);

  // ---- Surfaces ----
  static Color get background => _p.background;
  static Color get surface => _p.surface;
  static Color get surfaceRaised => _p.surfaceRaised;
  static Color get border => _p.border;

  // ---- Text ----
  static Color get textPrimary => _p.textPrimary;
  static Color get textSecondary => _p.textSecondary;
  static Color get onAccent => _p.onAccent;

  // ---- Status ----
  static Color get success => _p.success;
  static Color get warning => _p.warning;

  /// Yellow for the middle rank (green / yellow / red).
  static Color get caution => _p.caution;
  static Color get danger => _p.danger;
}

/// A named color that follows the current look. For fixed lists and enums,
/// which can't hold a color that changes.
enum Tone {
  accent,
  accentAlt,
  success,
  warning,
  caution,
  danger,
  textSecondary;

  Color get color => switch (this) {
    Tone.accent => AppColors.accent,
    Tone.accentAlt => AppColors.accentAlt,
    Tone.success => AppColors.success,
    Tone.warning => AppColors.warning,
    Tone.caution => AppColors.caution,
    Tone.danger => AppColors.danger,
    Tone.textSecondary => AppColors.textSecondary,
  };
}
