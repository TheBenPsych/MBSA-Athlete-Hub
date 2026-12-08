# Style guide: Dugout Dark

The app-wide look. Every screen follows this. Colors live in code in
`lib/theme/app_colors.dart` and the theme in `lib/theme/app_theme.dart`.

## Colors

| Name | Hex | Used for |
|------|-----|----------|
| Accent ("Scoreboard Amber") ⚠️ placeholder | `#FFB020` | Main buttons, selected tab, **stat numbers** |
| Accent 2 ("Chalk Cyan") ⚠️ placeholder | `#38D9F5` | Links, secondary highlights, badges |
| Background | `#0E1116` | Page background |
| Surface | `#161B22` | Cards, side menu, bottom tabs |
| Surface raised | `#1F2630` | Chips, inputs, hover |
| Border | `#2A3340` | Card outlines, dividers |
| Text | `#E8EDF2` | Main text |
| Text secondary | `#9AA7B4` | Labels, hints |
| Text on accent | `#0E1116` | Text/icons on amber |
| Success | `#3DDC84` | Personal bests, improvements |
| Warning | `#FFD166` | Limited availability |
| Danger | `#FF5C5C` | Injured, errors, delete |

⚠️ The two accents are placeholders until MBSA's academy colors are chosen. Changing them is a one-file edit.

## Fonts

- System font: Segoe UI (Windows), Roboto (Android). Nothing is downloaded.
- **Stat numbers:** 32 px, extra bold (800), amber, *tabular figures* so digits line up in tables.
- Page title: 24 px bold. Section title: 16 px bold, amber. Body: 14 px. Labels: 12 px.

## Spacing and shape

- Spacing steps: 4, 8, 16, 24, 32 px. Default padding is 16.
- Cards: 12 px rounded corners, 1 px border, no shadow.
- Pills/badges: fully rounded.
- Touch targets: at least 48 × 48 px.

## Layout

- **Desktop (window 800 px wide or more):** side menu on the left with the MBSA badge on top; content on the right.
- **Phone (under 800 px):** title bar on top, bottom tabs for the 5 main screens.
- Main screens, in order: Athletes, Testing, Programs, Progress, Settings.

## Printing / PDF

Dark screens do not print well. PDFs and printouts (Phase 6) use a light version:
white background, black text, amber only for small accents, and stat numbers in dark ink.

## Accessibility

- Text contrast on the dark background meets WCAG AA (main text ≈ 16:1, secondary ≈ 7.7:1, amber ≈ 10:1, cyan ≈ 11:1).
- Never use color alone to show meaning: pair it with an icon or word (for example "Injured").
