# Design Sheet 15: Import from Blast, Rapsodo and HitTrax

**Purpose:** Bring numbers from hitting and pitching devices into the app without retyping them.

**Mockup:** [`mockups/15-import.html`](mockups/15-import.html) (preview: https://claude.ai/artifact/1imbpaJR51QHcimiB2qXc7)

## Where
- **Testing** tab, under Test day: **Import from Blast, Rapsodo or HitTrax**. Picks a CSV file exported from the device's app or website.

## Import page
- File name, row count and "looks like Blast Motion / Rapsodo hitting / Rapsodo pitching / HitTrax / Other spreadsheet", guessed from the column names.
- **Columns**: Date, Player, and which column goes into each importable test (Exit velocity, Bat speed, Mound velo, Infield velo, Outfield velo, Pop time). Each one is a drop-down that the coach can change.
  - No date column: pick one date for every row.
  - No player column (Blast exports are one player): pick the athlete.
- **Players in the file**: each name with the athlete it matched ("Ava Lopez", "Lopez, Ava", "ava lopez" all match). Unmatched names say Skip until the coach picks an athlete.
- **What will be added**: one result per athlete, test and day, the best of that day ("best of 38"). Warnings for rows with no readable date or no athlete. Results already saved with the same value and day are left out.
- **Add N results** saves them with the note "Imported from HitTrax (best of 38)".

## Notes
- Reads commas or semicolons, quoted cells, Excel's byte-order mark, and dates like 2026-12-01, 12/01/2026 and 12/1/26.
- Works offline. The file never leaves the device.
- Column names differ between app versions, so the guess is always shown for checking.

**Status:** Built in v0.14.0. No database change.
