# Decisions

Every decision, so we never ask twice. Newest at the bottom.

| # | Date | Decision | Why / notes |
|---|------|----------|-------------|
| 1 | 2026-12-07 | Sport: **baseball** to start | MBSA is a baseball (and softball) academy. Sport is a setting, not hardcoded, so softball can be turned on. Softball support still to be confirmed by Ben. |
| 2 | 2026-12-07 | Ages: **all ages** (youth to adult), age group is a field/filter | Minors included, so guardian info and PIN lock matter. |
| 3 | 2026-12-07 | Size: **30–150 athletes**, one coach | Local database handles this easily. |
| 4 | 2026-12-07 | App name: **MBSA Athlete Hub** | Ties the app to MBSA (Munoz Baseball Softball Academy). Replaces working name "On Deck". |
| 5 | 2026-12-07 | Design style: **Dugout Dark** (dark background, bright stat numbers) | Picked over the light "Clean Clubhouse" style. PDFs/prints will use a light, ink-friendly version so they read well on paper. |
| 6 | 2026-12-07 | Tech: **Flutter**, one codebase for Windows + Android | Per project plan. Mac/Linux can be added later. |
| 7 | 2026-12-07 | **Local-first**: data stays on the device (SQLite) | Works offline, private. Sync is Phase 7. No paid services without Ben's OK. |
| 8 | 2026-12-08 | Database library: **Drift** (on SQLite) | Works on Windows and Android, has safe built-in upgrades (migrations) so data is kept when the app updates. |
| 9 | 2026-12-08 | Brand colors: **MBSA gold, teal and black** (gold `#F5B700`, teal `#2DD4BF`, black `#0B0B0C`) | Given by Ben. Black base, gold for the main highlight and stats, teal as support. Ben asked for a modern, clean look on both phone and desktop. One-file change in `lib/theme/app_colors.dart`. |
| 10 | 2026-12-08 | Windows install: **Inno Setup .exe installer** + portable zip | Installs per user (no admin). An MSIX would need a paid code-signing certificate to install cleanly. |
| 11 | 2026-12-08 | Android cloud backup **turned off** | Keeps athletes' data (including minors) off Google's servers. Backup will be a file you control (Phase 6). |
| 12 | 2026-12-08 | Releases: a new GitHub Release is published whenever the app version number changes on `main` | "What's new" comes from CHANGELOG.md. |
| 13 | 2026-12-08 | No downloaded fonts; system fonts (Segoe UI on Windows, Roboto on Android) | No internet calls, nothing to license. Can bundle a brand font later. |
| 14 | 2026-12-08 | Build **Athletes + Testing together** in v0.2 | You need athletes before tests; testing is the top priority. |
| 15 | 2026-12-08 | Focus on **training and testing**, not game scorekeeping | GameChanger already covers game stats; we complement it. A GameChanger stats import may come later. |
| 16 | 2026-12-08 | **FMS-based programs**: 7 tests 0–3 (lower side counts), clearing pain = 0, total /21; flags for pain, left/right difference and total ≤ 14; work order: leg raise, shoulder, rotary, push-up, lunge, hurdle, squat; 4 weeks (2 mobility, 2 stability) + lift swaps | Ben asked for programs built from FMS scores. Drill list is ours and editable. Shown as a coaching guide, not medical advice. |
| 17 | 2026-12-08 | **Client Manager** planned as Phase 6.5 (status, contacts, follow-ups) | Ben asked for it. Built on the athlete record so stats and client info stay together. |
| 18 | 2026-12-08 | **Built-in updater** checks GitHub Releases. The app **asks once** at first start; if yes, it checks each time it opens. A **Check for updates now** button in Settings always works | Ben picked "ask once, then check at start-up" and asked for manual checks too. Only the version request is sent, no athlete data. Windows installs quietly and reopens; portable copies open the download page; Android uses its own install screen. |
| 19 | 2026-12-08 | **FMS explanations**: an ⓘ info card on each FMS test (what it checks, how to do it, how to score, why it matters, corrective drills) plus a full FMS Guide page linked from every card | Ben picked option 4 so average users understand the screen. Wording is our own, not copied from the FMS manual. |
| 20 | 2026-12-08 | **Progress charts** with fl_chart: athlete line chart, ranked compare bars, before/after table. "+%" always means better (times flip the sign) | Simple to read for non-technical users; one rule for colors (green better, red worse). |
| 21 | 2026-12-08 | **Sync through the coach's own Google Drive, encrypted** (Phase 7) | Ben picked it from: Google Drive (free, private), Supabase (free tier pauses after a week), Firebase (weak Windows support), Wi-Fi only (no sync away from the computer). A hidden app-data folder holds one AES-256 locked file; the key comes from a passphrase only Ben knows. Newest change wins per record. |
| 22 | 2026-12-08 | **Database version 3: sync fields** on athletes, test results and FMS screens (sync id, last-changed time, deleted flag) | Ben OK'd the database change. Upgrade only adds columns; deletes of results/screens are now hidden "deleted" records so they can sync. |
| 23 | 2026-12-08 | **Offline changes upload by themselves** when the internet returns | Ben's phone is often offline. The app watches the network and retries after 1, 2, 5, then every 15 minutes; the Sync card shows "Changes waiting to upload". |
| 24 | 2026-12-08 | **Tablets: Android only.** No iOS/iPad, ever | Ben confirmed. Tablet layout: side menu in portrait, list + detail side by side when the content area is 1000 px or wider (landscape). |
| 25 | 2026-12-08 | **PIN lock**: 4–8 digits, stored only as a salted hash; asks on open and after 2 minutes away; 5 wrong tries = 30 s wait; one-time recovery code to get back in | Keeps casual eyes off minors' data. It locks the app, it does not encrypt the file on disk. |
| 26 | 2026-12-08 | **Exports**: PDFs (athlete report, FMS program) via the system print/save/share screen; CSV for athletes, results, FMS | Works on Windows and Android without extra services. CSV cells that start with = + - @ are escaped so spreadsheets don't run them. |
| 27 | 2026-12-08 | **App icon**: gold rounded square, black "MB", teal stripe on black | Matches the in-app badge. Source in `assets/icon/`; regenerate with `dart run flutter_launcher_icons`. |
| 28 | 2026-12-08 | **No attendance tracking** | Ben: not needed for our app. Removed before release; it never shipped. |
| 29 | 2026-12-08 | **Injuries set availability**: each injury is Out, Limited or Cleared; the athlete shows the worst open one (Out beats Limited); cleared injuries stay as history | Coach sees at a glance who can train. Marked as a coaching note, not medical advice. |
| 30 | 2026-12-08 | **Coach notes**: dated, with a type (General, Training, Game, Parent talk) and a filter | Keeps a timeline per athlete. Notes are private and are not printed on the athlete PDF. |
| 31 | 2026-12-08 | **Database version 4** adds two new tables (injuries, coach notes), both synced | Ben OK'd new tables. Nothing existing changes. Older app versions ignore the new data in a sync. |
| 32 | 2026-12-08 | **Skill grading scales**: athletes 15 and older on the 20 to 80 scout scale (steps of 5); younger on 1 to 5 (Beginner, Developing, Solid, Advanced, Elite). Picked from the age on the grading date; the coach can switch | Ben's choice. Unknown age defaults to 1 to 5. |
| 33 | 2026-12-08 | **Grades keep their scale**; for comparisons and charts 1 to 5 converts to 20, 35, 50, 65, 80 | A player who turns 15 keeps their old grades exactly as given. |
| 34 | 2026-12-08 | **Development program**: up to 4 lowest grades (at most 2 per area, top-of-scale skipped); weeks 1-2 technique drill, weeks 3-4 game-speed drill, 3 sessions a week, regrade after week 4 | Simple, balanced and repeatable. Drill text is original to the app. Database version 5 adds the skill grades table (synced). |
