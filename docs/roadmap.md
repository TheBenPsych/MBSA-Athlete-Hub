# Roadmap

Checked boxes are done. Updated at the end of every session.

## Phase 1: Setup ✅
- [x] Flutter project for Windows + Android
- [x] Local database (SQLite) scaffold
- [x] Dugout Dark theme and app style guide
- [x] Placeholder screens: Athletes, Testing, Programs, Progress, Settings
- [x] GitHub Actions: lint + tests on every PR
- [x] GitHub Actions: Windows installer + Android APK builds
- [x] Automatic GitHub Releases with version and "What's new"
- [x] README, CHANGELOG, docs folder
- [ ] Android signing key added to GitHub Secrets (Ben, see [android-signing.md](android-signing.md))

## Phase 2: Athlete profiles + teams/groups (v0.2.0)
- [x] Design Sheet 02: Athletes list and athlete profile
- [x] Add/edit/archive athletes (name, birthdate/age group, positions, bats/throws, team, guardian contacts, notes)
- [x] Filters (age group, team, archived) and search
- [x] Optional photo (v0.16.0)
- [ ] Groups beyond a single team field

## Phase 3: Data entry + history
- [x] Design Sheet 03: Testing, test entry and FMS
- [x] Performance test library (30/60-yd, 5-10-5, home to 1st, exit velo, bat speed, throwing velo, pop time, jumps, med ball, max lifts, grip) and body measurements
- [x] Group test entry, personal best badges, history per athlete
- [x] FMS screen entry (7 tests 0–3, left/right, clearing tests, total /21, pain/asymmetry/low-total flags)
- [x] Injuries/availability and dated coach notes (v0.7.0)
- ~~Attendance~~ removed: Ben said it is not needed (2026-12-08)
- [x] Test day: batteries (Fall Combine and others, plus your own), one-screen entry, typo checks, stopwatch (v0.9.0)
- [ ] Custom tests added by the coach

## Phase 4: Progress charts + comparisons (v0.4.0)
- [x] Design Sheet 05: Progress and FMS guide
- [x] Line chart of a test over time per athlete, personal bests marked
- [x] Compare athletes on a test (ranked bars, filter by age group/team)
- [x] Before/after between two test days (per athlete, group average, number improved)
- [x] FMS guide: info card on every test + full guide page
- [ ] Team vs team averages
- [ ] Overlay two athletes on one chart

## Phase 5: Program builder
- [x] Program from an FMS score (4 weeks: correctives for weakest patterns, lift swaps, re-screen) (v0.2.0)
- [x] FMS entry and PDF follow the official score sheet layout (v0.8.0)
- [x] Skill grading (hitting, throwing, fielding, pitching, catching, baserunning; softball slapping and windmill) with a 4-week player development program and before/after (v0.8.0)
- [ ] Rule-based templates, progression, assign to athletes/groups
- [x] Start, track (sessions done), print and finish programs from FMS screens and skill gradings; add the coach's own drills (v0.11.0)
- [ ] Let the coach edit the built-in corrective drill list

## Phase 6: Export, backup, PIN lock
- [x] PDF reports: athlete report and FMS program (print-friendly light version) (v0.6.0)
- [x] CSV export: athletes, test results, FMS screens (v0.6.0)
- [x] CSV import from Blast, Rapsodo and HitTrax exports (best of each day) (v0.14.0)
- [x] Backup/restore to a password-locked file, with a 14-day reminder (v0.11.0)
- [x] PIN lock with recovery code (v0.6.0)

## Phase 6.5: Client Manager (v0.10.0)
For the owner to run the business side, built on the existing athlete records.
- [x] Client status: lead, current, paused, former (Archive kept; an empty status follows it)
- [x] Contacts per client: parents, guardians, athlete, coach, other (more than one)
- [x] Follow-ups: due date, reason, done box; Follow-ups page grouped Overdue / Today / Next 7 days / Later
- [x] Follow-ups on the Today home screen (v0.12.0)
- [x] Contact log (calls, texts, emails, in person)
- [x] Client list filters (status, follow-up due)
- [x] Export client list and contact log (CSV)

## Phase 7: Sync between desktop and phone
- [x] Pick List of sync options (picked: own Google Drive, encrypted)
- [x] Design Sheet 06: Sync
- [x] Database version 3 with sync fields, encrypted Google Drive sync, Settings card (v0.5.0)
- [ ] Ben: one-time Google setup ([google-sync-setup.md](google-sync-setup.md)), then a build with Sync switched on
- [ ] Android signing key (needed for sync on the phone)

## Extras
- [x] Player card and parent progress report PDFs (v0.13.0)
- [x] Today home screen: follow-ups, re-tests due, programs to re-check, out/limited, new personal bests; re-test time in Settings (v0.12.0)
- [x] Built-in updater: asks once, checks GitHub Releases at start-up, "Check for updates now" in Settings, download and install (v0.3.0)

## Phase 8: Polish
- [x] App icon (v0.6.0)
- [x] Android tablet layout: list and profile side by side in landscape (v0.6.0)
- [x] Design Sheet 16: look upgrades (Ben picked all 7, 2026-12-16)
- [x] Personal-best celebration, goal lines on charts, scoreboard numbers and motion, green/yellow/red age-group rank (v0.15.0)
- [x] Athlete photos and light mode switch (v0.16.0)
- [x] App review: PIN lock covers every page, unsaved-work question, phone layout fixes (v0.16.1)
- [ ] MBSA logo (waiting for the file from Ben)
- [ ] Optional AI program suggestions
- [ ] Play Store (optional)
