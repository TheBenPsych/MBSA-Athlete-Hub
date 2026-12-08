# Design Sheet 12: Backup, restore and started programs

**Purpose:** Keep the coach's data safe with a backup file they control, and turn FMS and skill programs into something trackable session by session.

**Mockup:** [`mockups/12-backup-programs.html`](mockups/12-backup-programs.html) (preview: https://claude.ai/artifact/Ls39Dh66HyL8AhzZ2WHEC3)

## Programs tab (replaces the "coming soon" page)
- Running programs, ones ready to re-check first. Each row: athlete, program name, badge (Week N of 4, or gold "Re-screen (FMS)" / "Regrade skills"), progress bar and "5/12 sessions".
- **Start a program** button: pick an athlete, then their latest FMS screen or skill grading. If none, a note says to add one first.
- "Show finished" folds finished programs away.

## Starting from results
- FMS result and skill result pages get a ▶ button in the top bar: **Start this program**. Starting the same one twice opens the running one.

## Program page
- Title, start date, week. Gold banner when every session is done or 4 weeks have passed, with a **Start** button to re-screen or regrade.
- **Sessions done**: big number out of 12 (3 a week for 4 weeks), + and − buttons, progress bar.
- **Open the full plan** goes to the FMS or skill result page (print from there).
- **Your drills and notes**: extra drills (one per line) and notes, with Save.
- **Mark program finished** / keep it running. Delete is in the menu.

## Backup and restore (Settings)
- **Make a backup**: asks for a password twice (at least 8 characters, with a warning to write it down), then saves `MBSA-backup-YYYY-MM-DD.mbsa`. Locked with AES-256 like Sync; it holds every record plus your own test batteries.
- **Restore from a backup**: explains first that it adds and updates but never deletes, then pick the file and type the password. Result: "N added, M updated".
- Shows the last backup date; after 14 days (or never) the line turns orange with a reminder.

## Data
- Database version 7 adds one new table for started programs (synced). Nothing existing changes.

**Status:** Built in v0.11.0.
