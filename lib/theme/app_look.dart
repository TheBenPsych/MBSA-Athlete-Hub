import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import 'app_colors.dart';

/// Dark or light look, picked in Settings and saved on this device.
abstract final class AppLook {
  static const _key = 'app_look';

  /// The look in use. The app rebuilds its theme when this changes.
  static final ValueNotifier<AppPalette> current = ValueNotifier(
    AppColors.palette,
  );

  static bool get isLight => !AppColors.palette.isDark;

  /// Reads the saved look. Call before the app starts, so it opens in it.
  static Future<void> load(AppDatabase db) async {
    final saved = await db.getSetting(_key);
    _set(saved == 'light' ? kDugoutLight : kDugoutDark);
  }

  /// Switches to light ([light] true) or dark, saves it and redraws the app.
  static Future<void> choose(AppDatabase db, {required bool light}) async {
    _set(light ? kDugoutLight : kDugoutDark);
    _redrawEverything();
    await db.setSetting(_key, light ? 'light' : 'dark');
  }

  static void _set(AppPalette p) {
    AppColors.palette = p;
    current.value = p;
    SystemChrome.setSystemUIOverlayStyle(
      p.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
    );
  }

  /// Colors are read while building, so every screen (including ones
  /// underneath, and parts that never change) is built again.
  static void _redrawEverything() {
    void mark(Element e) {
      e.markNeedsBuild();
      e.visitChildren(mark);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(mark);
  }
}
