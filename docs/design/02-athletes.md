# Design Sheet 02: Athletes list and athlete profile

**Purpose:** Find any athlete fast and see everything about them on one page.

**Mockup:** [`mockups/02-03-athletes-testing.html`](mockups/02-03-athletes-testing.html)

## Athletes list
- Top: "Athletes" title and "N active" count.
- Search box (name, team or position), then filter chips: Age group, Team, Archived.
- One card per athlete: gold-ringed initials, name, "positions · age group · team", chevron.
- Gold **Add athlete** button floats bottom-right.
- Empty: teal icon, "No athletes yet", **Add athlete** button.

## Add / edit athlete
Cards: Name (first*, last*, birth date → shows age and age group), Player info (sport if more than one is on, position chips, bats/throws, team, school), Contact, Parent / guardian (teal "Recommended" note when under 18), Notes. **Save** in the top bar and at the bottom.

## Athlete profile
- Header: big initials, name, pills (positions, age, team, Archived).
- Buttons: **Record test** (gold), **New FMS screen** (outline).
- **Test results** card: grid of gold stat tiles, best per test; green **PB** when the latest result is a personal best. Tap a tile → history sheet with delete.
- **Movement screen (FMS)** card: each screen's total, date, change since last, "pain found" in red. Tap → FMS result.
- **Contact** card and **Notes** card.
- Menu (⋮): Archive / Make active again. Pencil: Edit.

## Desktop vs phone
Same content. Desktop caps width at 960 px; result tiles show 3 per row (2 on phones); form fields sit side by side above 520 px.

**Status:** Built in v0.2.0.
