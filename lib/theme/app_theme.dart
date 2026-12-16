import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Spacing scale (multiples of 4) used across the app.
abstract final class Space {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

/// Corner rounding used across the app.
abstract final class Radii {
  static const double sm = 10;
  static const double md = 16;
  static const double pill = 999;
}

/// Width at which the app switches from phone layout to desktop layout.
const double kDesktopBreakpoint = 800;

/// Content width at which lists and details sit side by side
/// (tablets in landscape, desktop windows).
const double kTwoPaneBreakpoint = 1000;

/// Width at which the desktop side menu shows labels next to icons.
const double kWideDesktopBreakpoint = 1200;

/// Widest that page content grows, so it stays easy to read on big screens.
const double kMaxContentWidth = 960;

/// Font for stat numbers: a tall, bold scoreboard face built into the app
/// (assets/fonts), so nothing is downloaded.
const String kScoreboardFont = 'BarlowCondensed';

/// Big, bright numbers for stats (sprint times, exit velo, etc.).
/// Tabular figures keep digits lined up in tables.
TextStyle get kStatNumberStyle => TextStyle(
  fontFamily: kScoreboardFont,
  fontSize: 38,
  height: 1.05,
  fontWeight: FontWeight.w800,
  color: AppColors.accent,
  fontFeatures: const [FontFeature.tabularFigures()],
);

/// Screens fade and slide in gently on every platform.
const kPageTransitions = PageTransitionsTheme(
  builders: {
    TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
    TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
    TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
    TargetPlatform.macOS: FadeForwardsPageTransitionsBuilder(),
    TargetPlatform.iOS: FadeForwardsPageTransitionsBuilder(),
  },
);

/// The app theme in the look in use now (see [AppColors.palette]).
ThemeData buildDugoutDarkTheme() => buildAppTheme();

/// Builds the theme from the current palette, dark or light.
ThemeData buildAppTheme() {
  final brightness = AppColors.palette.brightness;
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.accentFill,
        brightness: brightness,
      ).copyWith(
        primary: AppColors.accent,
        onPrimary: AppColors.onAccent,
        secondary: AppColors.accentAlt,
        onSecondary: AppColors.onAccent,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
        onSurfaceVariant: AppColors.textSecondary,
        outline: AppColors.border,
        outlineVariant: AppColors.border,
        error: AppColors.danger,
      );

  final base = ThemeData(useMaterial3: true, brightness: brightness);
  final textTheme = base.textTheme
      .apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      )
      .copyWith(
        headlineSmall: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.accentFill,
        foregroundColor: AppColors.onAccent,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.accentFill,
      foregroundColor: AppColors.onAccent,
    ),
    colorScheme: scheme,
    textTheme: textTheme,
    scaffoldBackgroundColor: AppColors.background,
    splashFactory: InkSparkle.splashFactory,
    pageTransitionsTheme: kPageTransitions,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.md),
        side: BorderSide(color: AppColors.border),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.border,
      space: 1,
      thickness: 1,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? AppColors.onAccent
            : AppColors.textSecondary,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? AppColors.accentAlt
            : AppColors.surfaceRaised,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? AppColors.accentAlt
            : AppColors.border,
      ),
    ),
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: Space.md),
      minVerticalPadding: Space.sm,
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.accentFill,
      selectedIconTheme: IconThemeData(color: AppColors.onAccent),
      unselectedIconTheme: IconThemeData(color: AppColors.textSecondary),
      selectedLabelTextStyle: TextStyle(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
      unselectedLabelTextStyle: TextStyle(color: AppColors.textSecondary),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AppColors.accentFill,
      height: 72,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? AppColors.onAccent
              : AppColors.textSecondary,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 12,
          color: states.contains(WidgetState.selected)
              ? AppColors.textPrimary
              : AppColors.textSecondary,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
        ),
      ),
    ),
  );
}
