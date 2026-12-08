# Design Sheet 03: Testing, group test entry and FMS

**Purpose:** Record test day results for a whole group in seconds and turn an FMS screen into a program.

**Mockup:** [`mockups/02-03-athletes-testing.html`](mockups/02-03-athletes-testing.html)

## Testing tab
- Top card: **FMS movement screen** (teal icon) → pick athlete → FMS entry.
- Test library grouped by category (Speed & agility, Hitting, Throwing, Power, Strength, Body). Each row: name, "Lower/Higher is better · unit".

## Group test entry
- Top card: what "better" means and the unit, test date (defaults to today), optional note ("turf, laser timed").
- Search (when more than 6 athletes).
- One row per active athlete: initials, name, "Best 4.12 s" or "No result yet", and a gold number box with the unit. Red message for a bad number. Blank = skipped.
- **Save results** → message "Saved 12 results · 3 new personal bests!".

## FMS entry
- Date, a one-line scoring key (3 perfect, 2 compensation, 1 cannot, 0 pain).
- One card per test with 0–3 buttons; Left and Right rows for two-sided tests.
- Clearing tests card: 3 switches (shoulder, extension, flexion).
- Bottom bar always visible: big gold running total "/21" and **Save and see program**.

## FMS result
- Big total with date and change since last screen.
- Flags: red (pain, refer out), orange (left/right difference, total ≤ 14), green (all clear).
- Scores list: L/R shown in orange when they differ, final score colored 0 red, 1 orange, 2 white, 3 green.
- **Program from this screen:** summary, lift swaps (crossed-out lift → replacement), Weeks 1–4 expandable with Warm-up, Correctives, Strength.
- Footer: "coaching guide, not medical advice".

## Desktop vs phone
Same layout, content capped at 960 px on desktop. Score buttons wrap under the side label on narrow phones.

**Status:** Built in v0.2.0.
