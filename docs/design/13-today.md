# Design Sheet 13: Today home screen and re-test alerts

**Purpose:** Open the app to what needs doing: follow-ups, re-tests, programs to re-check, injuries and new personal bests.

**Mockup:** [`mockups/13-today.html`](mockups/13-today.html) (preview: https://claude.ai/artifact/Fsqa8yfR2LXGqNAzrtE8ST)

## Navigation
- New first tab **Today**; the app opens on it.
- Phones: five bottom tabs (Today, Athletes, Testing, Programs, Progress); **Settings** moves to the gear in the top bar. Desktop and tablet side menu keeps all six.

## Today page
- Date and four counts: Follow-ups due (red), Re-tests due (gold), Out or limited (orange), New bests (green). A zero shows grey.
- **Follow-ups due**: today and late, with the done box and "See all".
- **Programs finished: time to re-check**: programs whose sessions are done or whose 4 weeks are over. Tap to open.
- **Re-tests due**: per athlete, the tests (plus FMS screen and skill grading) not repeated within the chosen time, oldest first. Body measurements are left out. First 6 shown, "Show all".
- **Out or limited**: chips from open injuries. Tap opens the athlete.
- **New personal bests this week**: athlete, test, date, old best and the new number in gold.
- Nothing due: "All clear".
- Only Current and Lead clients count for re-tests and injuries; Former, Paused and archived athletes are left out.
- The page refreshes itself whenever anything is saved.

## Settings
- **Re-test reminders**: 4, 6 (default), 8 or 12 weeks.

**Status:** Built in v0.12.0. No database change.
