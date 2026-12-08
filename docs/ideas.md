# Ideas list: what we can learn from other apps

Researched 2026-12-08. This is a list of ideas, not promises. Nothing here gets built until Ben picks it.

## How to read this

- **Effort:** S = small (a day or less), M = medium (a few days), L = large (a week or more).
- **⭐** = recommended. **Maybe** = good, but not yet. **Skip** = not a fit for us right now.
- 💲 = would need a paid service. 📤 = would send data off the device. Anything with these needs Ben's OK first.
- "Already planned" means it is on the roadmap, and the idea is how to make it better.

## What the other apps are

| App | What it is | What it does really well |
|---|---|---|
| [TeamBuildr](https://www.teambuildr.com/trainheroic-vs-teambuildr) | Strength coach software for teams | A TV/whiteboard view for the weight room, leaderboards, wellness check-ins, a yearly planner |
| [TrainHeroic](https://trainheroic.com/coach) | Strength programs for coaches and athletes | A clean program builder, one "Coach Home" page for who did what, leaderboards, simple invites |
| [BridgeAthletic](https://bridgeathletic.com/llms.txt) | Programs for pro and college teams | Loads set as a % of each athlete's max that update by themselves, a tablet view to run a live session, exercise swaps (easier/harder) |
| [Volt Athletics](https://voltathletics.com/strength-coaches) | Programs that build themselves | Auto-built sport programs, estimated maxes, a readiness survey (sleep, soreness, energy), CSV export |
| [CoachNow](https://coachnow.com/video) | Video coaching | Side-by-side video ("Versus"), drawing angles and lines on video, slow motion, voice-over |
| [Driveline TRAQ](https://sourceforge.net/app/traq-driveline-baseball/iphone/) | Baseball training system | Throwing and hitting reports, daily workouts, progress over time |
| [Blast Motion](https://blastmotion.com/?p=1079) | Bat swing sensor | Player and team reports, red bars where a player is below target, CSV/Excel export |
| Rapsodo / HitTrax | Pitch and hit tracking | Player "report cards" with big key numbers, data you can export |
| [Diamond Kinetics](https://diamondkinetics.com/membership) | Swing sensor for youth | Games, challenges, XP points and leaderboards that keep kids coming back |
| [Teamworks AMS (Smartabase)](https://teamworks.com/ams/) | Big-team athlete records | Custom forms, dashboards, alerts, injury and return-to-play tracking |
| [Trainerize](https://trainerize.com/features) (with Mindbody) | Personal trainer client app | Smooth client onboarding, habit streaks and badges, a compliance dashboard, booking and payments |
| [GameChanger](https://gc.com) | Game scorekeeping | Game stats. We complement it, we don't copy it (decision 15) |

**Open-source projects on GitHub:**

- [Flexify](https://github.com/brandonp2412/flexify) (MIT license): an offline, private workout tracker built with **the same tools we use** (Flutter + a local database). Good model for fast set logging, rest timers and simple history graphs.
- [wger](https://github.com/wger-project/flutter): a free workout and exercise manager with a Flutter app and a large shared exercise list. Its exercise data uses a share-alike license that requires credit, so we'd write our own exercise text rather than copy it.
- [LiftLog](https://github.com/liammorrow/liftlog): a simple lifting log. Useful for how few taps it takes to log a set.

**What the big apps have in common:** one home page that tells the coach what needs attention today, very fast data entry on test day, a big "player card" with the key numbers, and a loop of *test → program → re-test*. Most of them charge per athlete (TrainHeroic is about $400 a month for 1,000 athletes) and keep data on their own servers. Our edge is that MBSA Athlete Hub is free, private and works offline.

---

## 1. Ease of use

| Rank | Idea | Who does it well | Effort | Pick |
|---|---|---|---|---|
| 1 | **Faster test day.** Number-pad entry that jumps to the next athlete by itself, a "that looks like a typo" warning (example: a 30-yard time 2 seconds slower than last time), and a built-in stopwatch | TeamBuildr, Blast | S | ⭐ |
| 2 | **Test batteries.** Save a set of tests as one preset (example: "Fall Combine" = 30-yd, 5-10-5, exit velo, broad jump) and start it with one tap | Volt, TeamBuildr | S | ⭐ |
| 3 | **Quick-add button** on every screen: "+ Result", "+ Note", with the last athletes you used at the top | TrainHeroic, Trainerize | S | ⭐ |
| 4 | **Undo instead of "Are you sure?"** After a delete or archive, show "Undone? Tap Undo" for a few seconds | Most modern apps | S | ⭐ |
| 5 | **One search box** that finds athletes, tests and programs | Smartabase | S | Maybe |
| 6 | **Tablet self-entry ("kiosk") mode.** Lay the tablet on the bench; athletes tap their name and type their own results. Leaving the mode needs the PIN | TeamBuildr, BridgeAthletic, TrainHeroic | M | ⭐ |

## 2. Look and feel

| Rank | Idea | Who does it well | Effort | Pick |
|---|---|---|---|---|
| 1 | **Player card** at the top of each athlete: photo, age group, position and 4 big numbers (example: exit velo, 30-yd, 5-10-5, FMS total) with personal-best stars | Rapsodo, HitTrax, Blast | M | ⭐ |
| 2 | **Green / yellow / red rank** next to each number, showing where the athlete sits in their age group *at MBSA* (uses only our own data, nothing from the internet) | Blast team report | M | ⭐ |
| 3 | **Goal lines on charts.** A dashed gold line for the athlete's target so progress is easy to see | Blast, Trainerize | S | ⭐ |
| 4 | **Personal-best celebration.** A short gold flash and badge when a new PB is saved | Diamond Kinetics | S | ⭐ |
| 5 | **Friendly empty screens.** Every empty list says what to do next with one button (example: "No tests yet. Start a test day") | Trainerize, TrainHeroic | S | ⭐ |
| 6 | **Record board.** A full-screen MBSA top-10 per test and age group to show on a TV or tablet. First name and last initial only; athletes can be hidden | TeamBuildr, Diamond Kinetics | S–M | Maybe |

## 3. Flow (how screens lead into each other)

| Rank | Idea | Who does it well | Effort | Pick |
|---|---|---|---|---|
| 1 | **"Today" home screen.** One page with: follow-ups due, athletes due for a re-test, recent PBs, injured athletes, and big buttons for "Start test day" and "Add athlete" | TrainHeroic Coach Home, Trainerize Insights | M | ⭐ |
| 2 | **Development loop on each athlete:** Test → Grade → Program → Re-test, shown as 4 steps with a check on each one done and the next step as a button | Volt, Driveline | M | ⭐ |
| 3 | **Re-test reminders.** When a program is assigned, set a "re-test due" date (example: 6 weeks) that appears on the Today screen | Volt, Smartabase alerts | S | ⭐ |
| 4 | **First-start setup wizard:** name the academy, pick baseball/softball, set a PIN, then add athletes or import a CSV, then pick a test battery | Trainerize, TrainHeroic | M | ⭐ |
| 5 | **Pick many athletes at once** on the list to assign a program, add to a group, or export | TeamBuildr | S–M | Maybe |
| 6 | **Session log:** one entry per lesson that holds the date, notes, results and any video together | CoachNow | M | Maybe |

## 4. Top features

| Rank | Idea | Who does it well | Effort | Pick | Flags |
|---|---|---|---|---|---|
| 1 | **Import from Blast, Rapsodo and HitTrax.** Open their CSV export, match the columns once (example: "Bat Speed" → our bat speed test), and results land in each athlete's history | Blast, Rapsodo, HitTrax all export CSV | M | ⭐ | None. The file stays on the device |
| 2 | **Parent report card (PDF).** A one-page, printable progress card: player card, PBs, before/after, grades and next goals (already planned in Phase 6; this is the design to aim for) | HitTrax, Blast Player Insights | M | ⭐ | None |
| 3 | **Readiness check-in.** 4 quick 1–5 sliders (sleep, soreness, energy, mood) before a session; low scores get a yellow flag | Volt, TeamBuildr, Smartabase | S–M | ⭐ | None |
| 4 | **Goals per athlete** with a target number, a date and a progress bar (example: "Exit velo 80 mph by June") | Trainerize, Blast targets | S–M | ⭐ | None |
| 5 | **% of max loads in programs.** Program Builder sets weights as a % of the athlete's tested max and updates them after a re-test (already planned in Phase 5) | BridgeAthletic, Volt | M | ⭐ | None |
| 6 | **Exercise and drill library** with our own short cues and an optional video link per drill | TrainHeroic, Volt, BridgeAthletic | M | Maybe | 📤 Only if a video link is opened (it opens YouTube in the browser) |
| 7 | **Throwing program / arm-care tracker** (throws per day, distance, arm feel 1–5) | Driveline TRAQ | M | Maybe | None |
| 8 | **Video clips with side-by-side compare** and drawing lines and angles | CoachNow | L | Maybe | Videos are big. Keep them on the device; syncing them would fill Google Drive |
| 9 | **GameChanger stats import** (CSV) so game stats sit next to training data | GameChanger | M | Maybe | None |
| 10 | **Athlete/parent app with their own logins** | TrainHeroic, Trainerize, TeamBuildr | L | Skip | 💲📤 Needs an online server and accounts |
| 11 | **Booking, payments and messaging** | Trainerize, Mindbody | L | Skip | 💲📤 Needs paid services. Keep using MBSA's current tools for this |
| 12 | **AI-written programs** | Volt (Cortex) | M | Skip for now | 💲📤 Sends athlete data to an AI service (Phase 8, needs Ben's OK) |

---

## Top picks to build next

1. **Faster test day + test batteries** (S). Biggest time saver, used every test day.
2. **"Today" home screen + re-test reminders** (M). The app tells the coach what to do when it opens.
3. **Import from Blast / Rapsodo / HitTrax** (M). No more typing numbers from other devices.
4. **Player card + age-group colors + parent report card PDF** (M). The "wow" look for parents and athletes.
5. **Tablet self-entry mode + record board** (M). Athletes enter their own numbers and chase the top 10.

All five are free, work offline and keep data on the device.
