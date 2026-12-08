# Design Sheet 01: App shell and placeholder screens (Phase 1)

**Purpose:** Give the coach one home for the app with quick access to the five main areas.

**Mockup:** open [`mockups/01-app-shell.html`](mockups/01-app-shell.html) in a browser (download it, then double-click).

## Layout

**Desktop (800 px wide or more)**
- Left: side menu (surface color) with the gold "MB" badge at the top, then 5 items with icon + label. On wide screens (1200 px+) the menu opens to show "MBSA Athlete Hub" and labels beside the icons.
- Right: the selected screen.

**Phone (under 800 px)**
- Top: title bar with the gold MB badge and "MBSA Athlete Hub".
- Middle: the selected screen.
- Bottom: 5 tabs with icon + label.

## Buttons and fields

| Item | What it does |
|------|--------------|
| Athletes | Opens Athletes (placeholder: "Coming in Phase 2") |
| Testing | Opens Testing (placeholder: Phase 3) |
| Programs | Opens Programs (placeholder: Phase 5) |
| Progress | Opens Progress (placeholder: Phase 4) |
| Settings | Opens Settings |
| Settings → Sports switches | Turn Baseball / Softball on or off. At least one stays on. Saved on the device. |
| Settings → Privacy | Text only: data stays on this device. |
| Settings → About | Shows app version. |

## Style

Dugout Dark in MBSA gold, teal and black, see [style-guide.md](style-guide.md). Selected menu item: gold pill behind the icon, bold white label. Screen icons sit in soft teal circles; "coming soon" badges have a gold outline.

## Desktop vs phone

Same screens and order. Desktop uses the side menu and wider content; phone uses bottom tabs and a title bar.

**Status:** Approved direction (Dugout Dark chosen by Ben 2026-12-07; MBSA gold/teal/black added 2026-12-08).
