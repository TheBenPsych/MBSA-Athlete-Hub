# MBSA Athlete Hub

The athlete tracking and training program app for **MBSA (Munoz Baseball Softball Academy)**.

It runs on **Windows computers** and **Android phones/tablets**. All athlete data is saved **on your device**. Nothing is sent to the internet unless you turn on the update check or Sync.

> **Status:** Version 0.14. Athletes, testing and test days, FMS with programs, skill grading with development programs, progress charts, injuries and notes, PIN lock, exports and encrypted Google Drive sync. Client Manager with follow-ups, trackable programs, password-locked backups, a Today page, player cards and parent reports, and imports from Blast, Rapsodo and HitTrax. See the [roadmap](docs/roadmap.md).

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

1. The app opens on **Today**: what's due and new personal bests. On phones, **Settings** is the gear at the top right.
2. **Athletes** tab → **Add athlete**. Only first and last name are required.
3. **Testing** tab → tap a test (for example **30-yd sprint**) → type each athlete's result → **Save**.
4. Testing day: **Testing** tab → **Fall Combine** (or another battery under Test day) → type everyone's results → **Save all**. Orange notes mean "double-check this number".
5. **Testing** tab → **FMS movement screen** → pick an athlete → tap a score for each test → **Save and see program**.
6. Open an athlete to see their best results, personal bests, FMS history and program.
7. On an athlete's page: **Log injury** to mark them Limited or Out, and **Add** under Coach notes for dated notes.
8. On an athlete's page: **Grade** under Skill grades to grade skills and get a 4-week development program.
9. Clients: on an athlete's page, the **Client**, **Follow-ups** and **Contact log** cards. The **Follow-ups** button on the Athletes tab lists everything due.
10. **Programs** tab → **Start a program** → tap **+** after each session.
11. **Settings** → **Make a backup** every couple of weeks. Keep the file and its password safe.
12. On an athlete's page: **Player card** and **Parent report** make printouts you can share with families.
13. **Testing** tab → **Import from Blast, Rapsodo or HitTrax** → pick the CSV file you exported → check the columns and names → **Add**.
14. Printing and spreadsheets: the PDF button on an athlete's page or FMS result; **Settings** → **Export data** for CSV files.

## Updating

**From version 0.3.0 on, the app updates itself.**

1. The first time the app opens it asks **Check for updates automatically?** Tap **Yes, check** (you can change this later).
2. When a new version is out, a box shows **What's new**. Tap **Download and install**.
   - **Windows:** the app closes, installs the update and opens again by itself.
   - **Android:** tap **Install** on Android's screen. The first time, Android asks you to allow **Install unknown apps** for MBSA Athlete Hub: turn it on, go back, and tap **Download and install** again.
3. To check any time: **Settings** → **App updates** → **Check for updates now**.

Only the version check goes online, never athlete data. Your data stays in place when you update.

If you use the **portable** Windows copy, the update button opens the download page instead: download the new zip and unzip it over the old folder.

> **Android, until the signing key is set up:** Android may say "App not installed" when updating. Do **not** uninstall to get around it, because uninstalling deletes the athletes saved on that phone. Set up the signing key first ([docs/android-signing.md](docs/android-signing.md)).

## Your data and privacy

- Data is stored on the device in a local database. No tracking or analytics.
- The app only goes online for things you switch on: the update check (the request for the latest version number) and **Sync**.
- **Sync** (optional) keeps a copy in a hidden folder of your own Google Drive, locked with a passphrase only you know, so Google can't read it. Set-up: [docs/google-sync-setup.md](docs/google-sync-setup.md).
- Android cloud backup is turned off for this app so athletes' info (including minors) is not copied to Google.
- **PIN lock** (optional): Settings → PIN lock. Write down the recovery code it shows you.
- Make a password-locked backup file any time in **Settings** → **Backup and restore**.

## More information

- [Roadmap](docs/roadmap.md): what's done and what's next
- [Decisions](docs/decisions.md): every choice we've made and why
- [Design style guide](docs/design/style-guide.md)
- [Changelog](CHANGELOG.md): what changed in each version
- [Developer notes](docs/development.md)
