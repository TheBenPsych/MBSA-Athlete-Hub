# Developer notes

- **Flutter** 3.50.2 (stable). Material widgets come from `package:material_ui/material_ui.dart`.
- **Database:** Drift on SQLite (`lib/data/database.dart`). After changing tables run
  `dart run build_runner build --delete-conflicting-outputs` and commit `database.g.dart`.
  Bump `schemaVersion` and add a migration step; never drop user data. Ask Ben before changing the database format.
- **Sports** are config (`lib/config/sports.dart`), never hardcode baseball.
- **Theme:** `lib/theme/app_colors.dart` (brand colors), `lib/theme/app_theme.dart`.
- **Checks** (`.github/workflows/ci.yml`): generated code up to date, `dart format`, `flutter analyze`, `flutter test`.
- **Releases** (`.github/workflows/build-release.yml`): bump `version:` in `pubspec.yaml` and add a matching
  `## [x.y.z]` section to `CHANGELOG.md`. On merge to `main`, a GitHub Release `vx.y.z` is published with
  the Windows installer, portable zip and APK.
- **Updater** (`lib/update/`): reads `releases/latest` from GitHub, picks the Setup .exe or .apk, checks the SHA-256 digest, then
  runs the installer silently (Windows, `installer.iss` reopens the app when `WizardSilent`) or hands the APK to Android's
  installer through `MainActivity.kt` (channel `mbsa/updater`, FileProvider for `cache/updates/`). Keep release asset names
  (`MBSA-Athlete-Hub-Setup-x.y.z.exe`, `MBSA-Athlete-Hub-x.y.z.apk`) stable or update `assetFor`.
- **Workflow:** branch → PR → merge when checks pass. Record decisions in `docs/decisions.md`, design sheets in `docs/design/`.
