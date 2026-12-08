# Design Sheet 08: Attendance, injuries and coach notes

**Purpose:** Know who showed up, who can train today, and keep a dated record of what the coach saw.

**Mockup:** [`mockups/08-attendance-injuries-notes.html`](mockups/08-attendance-injuries-notes.html) (preview: https://claude.ai/artifact/3iBcX1nURrmZmVH3qdhvrD)

## Take attendance
- Opened from the **check-list button** at the top of the Athletes page, or **Take attendance** on an athlete's Attendance card.
- Top: day with back/next arrows (tap the date to pick another day), then counts: Here, Late, Excused, Absent, Not marked.
- One card per active athlete with four big buttons (48 px tall): **Here** (green), **Late** (gold), **Excused** (teal), **Absent** (red). Tap to mark, tap the same one again to clear. Saves instantly.
- Phone: buttons sit under the name. Tablet and desktop: on the same line as the name.
- Search box to find an athlete in a big group.

## Availability (athlete profile, first card)
- Badge at the top right: **Available** (green), **Limited** (orange) or **Out** (red). The worst open injury decides it.
- Each open injury: where, since when, expected back, restrictions (for example "No throwing"). Tap to edit or set to **Cleared**.
- Past injuries fold away under "Past injuries (n)".
- **Log injury** opens a form: Where, Can they train? (Out / Limited / Cleared), Restrictions, What happened, Started, Expected back. Note at the bottom: coaching note, not medical advice.
- Athletes list: a Limited or Out badge shows next to the name.

## Coach notes
- Card on the profile with an **Add** button. Each note: date, type and text, with a colored bar for the type (General grey, Training teal, Game gold, Parent talk green).
- Filter chips: All, General, Training, Game, Parent talk. Shows the newest 5, then "Show all".

## Attendance card (profile)
- Two big numbers: last 30 days and all time (percent; excused days are not counted against them).
- The last 10 marks as small colored badges with the date.

## Exports
Settings > Export data gains **Attendance**, **Injuries** and **Coach notes** spreadsheets.

**Status:** Built in v0.7.0.
