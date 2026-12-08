# Design Sheet 05: Progress charts and FMS guide

**Purpose:** Show whether athletes are getting better, and explain the FMS screen in plain language.

**Mockup:** [`mockups/05-progress-fms-guide.html`](mockups/05-progress-fms-guide.html)

## Progress tab
- Top: "Progress" title, a 3-way switch **Athlete / Compare / Before/after**, and a **Test** drop-down (only tests with results).
- **Athlete:** athlete drop-down; stat row (Best, Latest with date, % change since first test, green if better, red if worse); line chart (teal line, soft teal fill, gold dots = personal bests, tap a dot for value and date); note "Lower/Higher is better".
- **Compare:** Age group and Team filter chips; ranked rows: rank (gold for #1), name, bar (gold for #1, teal for the rest; best gets the longest bar even for times), value.
- **Before/after:** Before and After day drop-downs (days the test was run), filters, stat row (average change, "athletes improved 7/9"), table: athlete, before, after, change (green/red).
- Empty: "No results to chart yet" with a pointer to Testing.

## FMS guide
- **ⓘ** (teal) on every test card in FMS entry, and on every score row in FMS results.
- Tapping opens a sheet: test name, **Open the full FMS guide** button, then sections: What it checks · How to do it · How to score it (3/2/1/0, colored) · Why it matters for players · Corrective drills (weeks 1–2 and 3–4).
- **FMS guide page:** intro, score key, the 7 tests as expandable cards (same sections), clearing tests, "Reading the results" bullets, disclaimer. Opened from the Testing tab, FMS entry and the info sheet (opens with that test expanded).

## Desktop vs phone
Same layout; content capped at 960 px. Drop-downs shrink to fit narrow phones.

**Status:** Built in v0.4.0.
