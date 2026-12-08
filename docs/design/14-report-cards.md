# Design Sheet 14: Player card and parent report card

**Purpose:** One-tap printouts the coach can hand or send to families: a player card with best numbers, and a friendly progress report.

**Mockup:** [`mockups/14-report-cards.html`](mockups/14-report-cards.html) (preview: https://claude.ai/artifact/5tz2DudNi22o8pwYB4Hvwc). The pictures are real pages made by the app from sample data.

## Where
- Athlete page, next to Record test and New FMS screen: **Player card** and **Parent report**. Both open the usual Print / Save / Share sheet.

## Player card (1 page)
- Black header band with name and date; positions, age group, team, bats/throws, sport; body measurements in small grey text.
- **Best numbers**: up to 9 tiles (headline tests first: sprints, 5-10-5, home to 1st, exit velo, bat speed, throwing velos, pop time, jumps). Gold best, grey latest, teal "Top X% of N at MBSA in age group".
- The rank only shows when at least 5 active athletes in the same age group have that test; it rounds up to the next 5%.
- Latest FMS total and skill grade when there are any.

## Parent report
- Dialog first: compare with Last 30 / 60 / 90 days (default 90) or Since the start, plus an optional message to the family.
- Headline: "Ava improved in 3 of 4 tests we can compare."
- Coach's message (gold bar), then a table: Test, Before, Now, Change in plain words ("0.15 s faster", "6.0 mph better", "First test"), Best ever.
- FMS score now and before with a one-line meaning; skill grade and change; the running program's sessions; "What we are working on next" (weakest skills and movement patterns); next re-test date from the Settings re-test time.
- **Never included:** injuries, coach notes, contact log or contact details.

**Status:** Built in v0.13.0. No database change.
