# Design Sheet 08: Injuries and coach notes

**Purpose:** Know who can train today, and keep a dated record of what the coach saw.

**Mockup:** [`mockups/08-injuries-notes.html`](mockups/08-injuries-notes.html) (preview: https://claude.ai/artifact/3iBcX1nURrmZmVH3qdhvrD)

## Availability (athlete profile, first card)
- Badge at the top right: **Available** (green), **Limited** (orange) or **Out** (red). The worst open injury decides it.
- Each open injury: where, since when, expected back, restrictions (for example "No throwing"). Tap to edit or set to **Cleared**.
- Past injuries fold away under "Past injuries (n)".
- **Log injury** opens a form: Where, Can they train? (Out / Limited / Cleared), Restrictions, What happened, Started, Expected back. Note at the bottom: coaching note, not medical advice.
- Athletes list: a Limited or Out badge shows next to the name (also in the tablet side list).

## Coach notes
- Card on the profile with an **Add** button. Each note: date, type and text, with a colored bar for the type (General grey, Training teal, Game gold, Parent talk green).
- Filter chips: All, General, Training, Game, Parent talk. Shows the newest 5, then "Show all".
- Notes are private: they are not printed on the athlete PDF.

## Exports
Settings > Export data gains **Injuries** and **Coach notes** spreadsheets.

## Not included
Attendance was designed but removed before release: Ben said it is not needed (decision 28).

**Status:** Built in v0.7.0.
