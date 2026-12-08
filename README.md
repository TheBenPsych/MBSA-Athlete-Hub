# MBSA Athlete Hub

The athlete tracking and training program app for **MBSA (Munoz Baseball Softball Academy)**.

It runs on **Windows computers** and **Android phones/tablets**. All athlete data is saved **only on your device**. Nothing is sent to the internet.

> **Status:** Version 0.2. Add athletes, record tests (30-yd, 5-10-5, exit velo and more), run an FMS screen and get a 4-week corrective program. Progress charts, full program builder and backups are coming. See the [roadmap](docs/roadmap.md).

---

## Download the app

1. Go to the **[Releases page](https://github.com/TheBenPsych/MBSA-Athlete-Hub/releases/latest)**.
2. Scroll to **Assets** at the bottom of the newest release.
3. Click the file for your device:
   - **Windows:** `MBSA-Athlete-Hub-Setup-<version>.exe`
   - **Android:** `MBSA-Athlete-Hub-<version>.apk`

## Install on Windows

1. Double-click the `MBSA-Athlete-Hub-Setup-...exe` file you downloaded (it is usually in your **Downloads** folder).
2. If a blue box says **"Windows protected your PC"**: click **More info**, then click **Run anyway**.
   (This shows because the app is new and not yet "signed" by Microsoft. It is safe.)
3. Click **Next** through the installer, then **Install**, then **Finish**.
4. Open **MBSA Athlete Hub** from the Start menu (or the desktop shortcut).

No admin password is needed. To uninstall: **Settings → Apps → Installed apps → MBSA Athlete Hub → Uninstall**.

## Install on Android

1. On your phone, open this page in Chrome and download the `.apk` file from the Releases page.
2. Tap the downloaded file (pull down the notification bar, or open the **Files** app → **Downloads**).
3. If asked, tap **Settings** and turn on **Allow from this source**, then go back and tap **Install**.
4. If Google Play Protect warns you, tap **More details → Install anyway**.
5. Open **MBSA Athlete Hub** from your apps.

## Quick start

1. **Athletes** tab → **Add athlete**. Only first and last name are required.
2. **Testing** tab → tap a test (for example **30-yd sprint**) → type each athlete's result → **Save**.
3. **Testing** tab → **FMS movement screen** → pick an athlete → tap a score for each test → **Save and see program**.
4. Open an athlete to see their best results, personal bests, FMS history and program.

## Updating

Download and install the newest file the same way. Your data stays in place.

> **Early versions only:** until the Android signing key is set up, Android may say "App not installed" when updating. If so, uninstall the old version first. (There is no athlete data to lose yet.)

## Your data and privacy

- Data is stored on the device in a local database. No account, no cloud, no tracking.
- Android cloud backup is turned off for this app so athletes' info (including minors) is not copied to Google.
- Backup/restore to a file and a PIN lock come in Phase 6.

## More information

- [Roadmap](docs/roadmap.md): what's done and what's next
- [Decisions](docs/decisions.md): every choice we've made and why
- [Design style guide](docs/design/style-guide.md)
- [Changelog](CHANGELOG.md): what changed in each version
- [Developer notes](docs/development.md)
