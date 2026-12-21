# Changelog

All notable changes to MBSA Athlete Hub. The newest version is at the top.
The release workflow copies the section for each version into the GitHub Release "What's new".

## [0.16.1] - 2026-12-21

### Fixed
- **PIN lock now covers every page.** If you left the app on an athlete's page or a test page, the PIN screen came up behind that page after 2 minutes away, so the page stayed readable without the PIN. The PIN screen now covers the whole app. After the right PIN you are back where you were, with typed results still there.
- **No more lost results.** Going back from a test day, a test, an FMS screen, a skill grading or an athlete form with unsaved work now asks "Leave without saving?" first. Before, everything typed was gone.
- **Test day** no longer saves a zero or a negative number.

### Changed
- **Phone layout:** test names on a test day are no longer cut off, the bottom bar no longer squeezes its text (the count is now on the button, "Save all (3)"), and the Today numbers and test day cards fill the screen.

## [0.16.0] - 2026-12-16

### Added
- **Athlete photos:** on an athlete's page, tap the round picture to add, change or remove a photo. It shows on the athlete list, test screens, Today, programs and the printed player card. Gold initials show until a photo is added. Photos are made small and square, stay on your devices, and go with Sync and backups.
- **Light look:** Settings, **Look**, then **Light** for a white background that is easier to read outdoors or in a bright gym. **Dark** switches back. Saved on each device.

## [0.15.0] - 2026-12-16

### Added
- **Personal-best celebration:** when you save a result that beats an athlete's best, a gold "New PB" card pops up with the number. Tap it or wait a few seconds and it goes away.
- **Goals on charts:** on the Progress tab, tap **Set a goal** for an athlete and test (for example 85 mph exit velo). The chart shows a dashed gold goal line and how much is left to go. The goal also shows on the athlete's page and syncs between devices.
- **Green, yellow and red rank:** each result on an athlete's page shows where they stand in their age group at MBSA (top third, middle or lower third), when at least 5 athletes in the group have that test.

### Changed
- **Scoreboard numbers:** stat numbers use a bold, tall scoreboard font that is built into the app.
- **Smoother motion:** screens and tabs fade in gently, and numbers rise in when they appear. Turned off when the device is set to reduce motion.

## [0.14.2] - 2026-12-15

### Fixed
- **Google sign-in on Windows, part 2:** after choosing the Google account, some browsers showed "Unable to connect" to localhost and sign-in never finished. The app now listens for Google's answer on 127.0.0.1, which works with every browser and VPN setup, and shows a "Signed in" page when it's done.

## [0.14.1] - 2026-12-15

### Fixed
- **Google sign-in on Windows:** signing in for Sync showed "Access blocked: Error 401: invalid_client". The Windows app was built with a damaged Google sign-in id. It is now built in correctly, and every build checks it. Install this update, then tap **Sign in with Google** again. The Android app was not affected.

## [0.14.0] - 2026-12-08

### Added
- **Import from Blast, Rapsodo or HitTrax:** on the Testing tab, pick a CSV export from the device's app or website. The app works out the date, player and number columns, matches players by name, and adds the best exit velo, bat speed or pitch velo of each day. You check everything before it saves, and results already in the app are not added twice.

## [0.13.0] - 2026-12-08

### Added
- **Player card:** on an athlete's page, tap **Player card** for a one-page printout of their best numbers. When at least 5 athletes in the same age group have the test, it also shows "Top X%" among MBSA athletes.
- **Parent report:** tap **Parent report**, choose the period (30, 60 or 90 days, or since the start) and add a message for the family. The report shows before and now in plain words, the movement and skill scores, the current program, what's next, and the next re-test date. Injuries, coach notes and contact details are never included.

## [0.12.0] - 2026-12-08

### Added
- **Today page:** the app now opens on a Today page. It shows the follow-ups due, programs ready to re-check, athletes due for a re-test, who is out or limited, and this week's new personal bests. Tap anything to open it.
- **Re-test reminders:** pick 4, 6, 8 or 12 weeks in Settings. Tests, FMS screens and skill gradings older than that show up on Today. Former and paused clients are left out.

### Changed
- On phones, **Settings** is now the gear button at the top right, so the five main tabs fit at the bottom.

## [0.11.0] - 2026-12-08

### Added
- **Programs tab is live.** Tap **Start a program**, pick an athlete, then their FMS or skill program. You can also start one with the ▶ button on an FMS or skill result.
- **Track sessions:** tap **+** after each session (3 a week for 4 weeks). The tab shows each athlete's week and progress, and moves programs to the top when it's time to re-screen or regrade.
- **Your own drills and notes** on each program.
- **Backup and restore** in Settings: save a password-locked backup file anywhere you like (USB stick, a folder) and bring it back on any device. Restoring adds and updates records, it never deletes. Settings reminds you if it has been 14 days.

### Changed
- Your database is upgraded automatically with one new table for programs. Nothing you already saved changes.

## [0.10.0] - 2026-12-08

### Added
- **Client Manager.** Every athlete now has a client status: **Lead, Current, Paused or Former**. Change it on the athlete's page in the new **Client** card. Archive still works as before; until you pick a status, archived athletes show as Former and everyone else as Current.
- **Contacts:** add parents, guardians, the athlete, a coach or anyone else, with phone, email and a note. The guardian on the profile still shows here too.
- **Follow-ups:** add a reminder with a due date (quick picks: tomorrow, 1 week, 2 weeks, 1 month) and tick it when done.
- **Follow-ups page:** the new button at the top of Athletes shows every client's follow-ups, late ones first, and turns red when something is due.
- **Contact log:** record calls, texts, emails and in-person talks with who it was with and what was said.
- Athletes list filters: **Status** and **Follow-up due**.
- Settings > Export data: **Client list** and **Contact log** spreadsheets.

### Changed
- Your database is upgraded automatically: an empty status field on athletes and three new tables. Nothing you already saved changes.

## [0.9.0] - 2026-12-08

### Added
- **Test day:** on the Testing tab, pick a battery such as **Fall Combine** (60-yd, 5-10-5, home to 1st, exit velo, infield and outfield velo, vertical, broad jump) and type every athlete's results on one screen. Other presets: Speed day, Hitting, Arm strength, Weight room, Measurements.
- **Your own batteries:** tap **+ New**, name it and tick the tests. Edit or delete it later with the pencil button.
- **Typo checks:** an orange note appears when a number looks wrong (for example 870 mph) or is a big jump from the athlete's best. You can still save; the app lists them first so you can double-check.
- **Stopwatch:** tap a time box, press **Start**, then **Stop** to fill it in.
- Single-test entry gets the same typo checks.

## [0.8.0] - 2026-12-08

### Added
- **Skill grading:** on an athlete's page, tap **Grade** under Skill grades. Grade hitting, throwing, fielding, pitching, catching and baserunning, each split into parts like bat path or footwork. Softball adds slapping and windmill pitching. Skip areas that don't apply (pitching and catching are off unless the athlete is a P or C).
- **Scales:** 15 and older use the 20 to 80 scout scale; younger athletes use 1 to 5 (Beginner to Elite). The app picks by age and you can switch.
- **Development program:** after saving, the app picks the weakest skills and builds a 4-week plan with two drills each (technique first, then game speed). Print or save it as a PDF.
- **Before and after:** grade again later to see what went up or down, even if the athlete moved from the 1 to 5 scale to 20 to 80.
- Settings > Export data can save all skill grades as a spreadsheet.
- **FMS entry follows the paper score sheet:** right then left raw scores, a live final score per test, the clearing tests where they belong (ankle pain and red/yellow/green mobility under the inline lunge, shoulder clearing per side, extension under the push-up, flexion under rotary stability), a comments box per test, plus tibia height and hand length. The FMS PDF starts with the same score sheet in MBSA colors.
- **Sex** on the athlete profile (optional), shown on the FMS sheet.

### Changed
- Your database is upgraded automatically: new skill grades table, and empty new fields on FMS screens and athletes. Every saved screen keeps all its scores.

## [0.7.0] - 2026-12-08

### Added
- **Injuries and availability:** log an injury on an athlete's profile with where it hurts, restrictions (for example "No throwing") and when they should be back. The athlete shows as Available, Limited or Out, and the Athletes list shows a badge for anyone Limited or Out. Set an injury to Cleared when healed; it stays in their history.
- **Coach notes:** dated notes on each athlete (General, Training, Game or Parent talk) with a filter.
- **More spreadsheets:** Settings > Export data can now save injuries and coach notes.
- Both sync between your devices like the rest of your data.

### Changed
- Your database is upgraded automatically to add the new tables. Nothing you already have changes.

## [0.6.0] - 2026-12-08

### Added
- **PIN lock:** turn it on in Settings. The app asks for your 4 to 8 digit PIN when it opens and after 2 minutes away. You get a one-time recovery code in case you forget the PIN. 5 wrong tries means a 30-second wait.
- **PDF reports:** print, save or share an athlete report (best results, latest FMS) from the athlete's page, and a printable 4-week FMS program (with check boxes) from the FMS results. PDFs use a light, ink-friendly look.
- **Spreadsheet export:** Settings > Export data saves athletes, test results or FMS screens as CSV files for Excel or Google Sheets.
- **App icon:** the gold MB badge with a teal stripe, on Windows, the installer and Android.
- **Android tablets:** in landscape, the athletes list and the athlete's profile sit side by side.

## [0.5.1] - 2026-12-08

### Fixed
- **Typing a test result:** the result box on each athlete's row is now a clear box with an example (like 0.00) instead of a faint line. Click or tap anywhere on the athlete's row to start typing. Only numbers can be typed.

## [0.5.0] - 2026-12-08

### Added
- **Sync between devices** (Settings): keep the same athletes, test results and FMS screens on your computer and phone. Data is locked with a passphrase only you know and kept in a hidden folder of your own Google Drive. It syncs when the app opens, shortly after each change, and with **Sync now**.
- **Works offline:** changes made without internet are saved on the device and upload to Google Drive by themselves as soon as the connection is back.

### Changed
- Your database is upgraded automatically to add sync fields. All athletes and results are kept.
- Deleting a test result or FMS screen now hides it, so the delete can reach your other device.

### Note
- Sync is switched on once the one-time Google setup is done (docs/google-sync-setup.md). Until then the Sync card says it is not switched on yet. On Android it also needs the signing key.

## [0.4.0] - 2026-12-08

### Added
- **Progress tab** with three views:
  - **Athlete:** a line chart of any test over time. Gold dots mark personal bests. Shows best, latest and % change since the first test.
  - **Compare:** every athlete ranked on a test with bars, filtered by age group or team.
  - **Before/after:** pick two test days and see each athlete's change, the group's average change and how many improved.
- **FMS guide:** an ⓘ button on every FMS test explains what it checks, how to do it, how to score it, why it matters for players, and the corrective drills. A full **FMS guide** page is linked from the Testing tab, the FMS entry screen and the FMS results.

## [0.3.0] - 2026-12-08

### Added
- **Built-in updater:** the app can now update itself. The first time it opens it asks whether to check for updates automatically. If you say yes, it checks GitHub each time it opens and shows **What's new** when a new version is out.
- **Settings › App updates:** a switch for automatic checks and a **Check for updates now** button that always works.
- **Download and install** from inside the app, with a progress bar. On Windows the app closes, installs the update and opens again. On Android, Android's own install screen appears.
- Every download's fingerprint (SHA-256) is checked before it is installed.

### Privacy
- The update check only asks GitHub for the latest version number. No athlete data, names or account details are sent, and nothing is sent unless you allow it.

### Note
- This is the last version you install by hand: from 0.3.0 on, updates come through the app.
- Android: updating over an older version only works once the Android signing key is set up. Until then Android may say "App not installed".

## [0.2.0] - 2026-12-08

### Added
- **Athletes:** add, edit and archive athletes (name, birth date with age and age group, positions, bats/throws, team, school, contact and parent/guardian info, notes). Search and filter by age group, team or archived.
- **Athlete profile:** best result for every test with a green **PB** badge for new personal bests, full history for each test, FMS screens with change since last time, contacts and notes.
- **Testing:** a library of 20 tests (30-yd, 60-yd, 5-10-5, home to 1st, exit velo, bat speed, throwing velocities, pop time, vertical, broad jump, med ball, max lifts, grip, height, weight, wingspan). Pick a test and enter results for the whole group on one screen.
- **FMS movement screen:** score the 7 tests (left and right) and 3 clearing tests. The app totals the score out of 21 and flags pain, left/right differences and low totals.
- **Program from an FMS score:** a 4-week plan with corrective drills for the weakest patterns (mobility first, then stability), lift swaps to avoid risky patterns, and a re-screen reminder.

### Changed
- The database upgrades itself from 0.1 and keeps your settings.

## [0.1.0] - 2026-12-08

### Added
- First installable version for Windows (installer and portable zip) and Android (APK).
- Dugout Dark look in MBSA colors: black background, gold highlights and stat numbers, teal accents.
- Clean, modern layout: roomy cards, large touch targets on phones, and a wider side menu with labels on big screens.
- Five main screens: Athletes, Testing, Programs, Progress, Settings (placeholders for now).
- Side menu on computers and bottom tabs on phones.
- Local database on the device (nothing is sent online).
- Settings: choose which sports the academy uses (Baseball on by default, Softball available).
- Automatic checks and builds on GitHub, and automatic releases.
