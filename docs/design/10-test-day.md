# Design Sheet 10: Test day and test batteries

**Purpose:** Run a combine or testing day fast: one screen with every athlete and every test in a battery, typo checks, and a built-in stopwatch.

**Mockup:** [`mockups/10-test-day.html`](mockups/10-test-day.html) (preview: https://claude.ai/artifact/T4NfngJAQ2x6d5xigf9FNH)

## Where
- **Testing** tab, under the FMS card: **Test day (several tests at once)** with a card per battery and a **+ New** button.
- Built-in batteries: Fall Combine, Speed day, Hitting, Arm strength, Weight room, Measurements. They can't be changed.
- The coach's own batteries show "yours" and an edit button (also long-press). Edit lets you rename, change tests or delete. Saved on this device only.

## Battery entry page
- Test date, search box and team filter chips (Everyone, then each team).
- One card per athlete with a 150 px box for each test. The empty box shows their best so far (or 0.00). Enter or Tab jumps to the next box.
- **Typo checks** (orange, never blocking): a number outside the usual range for that test, or a big jump from the athlete's best (more than 10% faster on a timed test, more than 25% on others).
- Bottom bar: stopwatch time, **Start/Stop**, count entered, **Save all**. Tap a seconds box first; Stop fills it in, rounded to the test's decimals.
- Save: if any orange notes, a list appears with **Go back and fix** or **They are right, save**. Each result is saved with the battery name as its note.
- Tablet: the boxes wrap across the wider card, so a whole athlete fits on one line.

## Single-test entry (existing)
- Gets the same orange typo notes and the same check list on Save.

**Status:** Built in v0.9.0.
