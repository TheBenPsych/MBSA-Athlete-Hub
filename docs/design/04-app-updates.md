# Design Sheet 04: Built-in app updates

**Purpose:** Let the app find, download and install its own new versions, only with the coach's permission.

**Mockup:** [`mockups/04-app-updates.html`](mockups/04-app-updates.html) (also as a live preview: https://claude.ai/artifact/2omdNukEBRHmZVjAH84TAy)

## Start-up question (asked once)
- Dialog: **Check for updates automatically?** with a plain-English note: only the version check is sent, never athlete data.
- **Yes, check** → saves "on" and checks now. **No thanks** → saves "off". Never asked again; change it in Settings.

## Settings › App updates card
- Teal icon tile, title "App updates", one-line privacy note.
- Switch **Check for updates automatically** ("Once each time the app opens").
- Button **Check for updates now** (works even with the switch off), spinner while checking.
- "Last checked 2026-12-08 09:12" (or "Never checked") and a result line: "You have the latest version (0.3.0)", "Version 0.4.0 is available." or the problem (for example "No internet connection.").
- Privacy card text updated to mention the update check.

## Update dialog
- Gold download icon, title **Version X is ready**, "You have Y. Your athletes and results are kept when you update."
- **What's new**: the release notes from CHANGELOG (headings in teal, bullet list).
- **Later** closes. **Download and install** shows a progress bar and percentage; **Cancel** stops the download.
- Errors in red under the notes (no internet, damaged download, Android permission needed).

## How installing works
- **Windows (installed with Setup .exe):** downloads the new Setup file, checks its SHA-256 fingerprint, closes the app, installs quietly, then reopens the app.
- **Windows portable zip:** button reads **Open download page** and opens the GitHub release page.
- **Android:** downloads the APK, then Android's own install screen appears. The first time, Android asks to allow "Install unknown apps" for MBSA Athlete Hub. Updates only install over the old version once the Android signing key is set up ([android-signing.md](../android-signing.md)).

## Desktop vs phone
Same dialogs and card; dialogs are at most 520 px wide on desktop and full width on phones. Buttons are at least 48 px tall.

## Privacy
- One request to `api.github.com/repos/TheBenPsych/MBSA-Athlete-Hub/releases/latest` with the User-Agent "MBSA-Athlete-Hub-updater". No athlete data, no device id, no account.
- Downloads are only accepted from this repository's own release files.

**Status:** Built in v0.3.0.
