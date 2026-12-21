# Style guide: Dugout Dark (MBSA gold, teal and black)

The app-wide look. Every screen follows this. Colors live in code in
`lib/theme/app_colors.dart` and the theme in `lib/theme/app_theme.dart`.

## Colors

MBSA colors: **gold, teal and black**. Black is the base, gold is the main highlight, teal is the support color.

| Name | Hex | Used for |
|------|-----|----------|
| MBSA gold | `#F5B700` | Main buttons, selected tab, **stat numbers**, "coming soon" badges |
| MBSA teal | `#2DD4BF` | Icons in circles, switches, secondary highlights, links |
| Teal soft | `#2DD4BF` at 15% | Soft circle/square behind teal icons |
| Background (black) | `#0B0B0C` | Page background |
| Surface | `#141416` | Cards, side menu, bottom tabs |
| Surface raised | `#1C1C1F` | Inputs, hover, chips |
| Border | `#26262B` | Card outlines, dividers |
| Text | `#F5F5F4` | Main text |
| Text secondary | `#A1A1AA` | Labels, hints |
| Text on gold | `#0B0B0C` | Text/icons on gold |
| Success | `#4ADE80` | Personal bests, improvements |
| Warning | `#FB923C` | Limited availability |
| Danger | `#F87171` | Injured, errors, delete |

Rule of thumb: one gold thing per area draws the eye (the selected tab, the main button or the key stat). Teal supports, it never competes.

## Light look (Dugout Light)

Picked in Settings, Look. Same layout and fonts, colors from `kDugoutLight` in `lib/theme/app_colors.dart`:
background `#F6F6F4`, cards `#FFFFFF`, inputs `#EFEFEC`, borders `#DCDCD7`, text `#111113` / `#55555D`,
gold text and stat numbers `#9A6500` (readable on white), gold buttons and badges `#F5B700` with black text,
teal `#0F766E`, green `#15803D`, orange `#B45309`, yellow `#A16207`, red `#B91C1C`.
Widgets read colors from `AppColors` while building, so colors are never `const`; lists and enums use `Tone`.

## Fonts

- System font: Segoe UI (Windows), Roboto (Android). Nothing is downloaded.
- **Stat numbers:** Barlow Condensed ExtraBold (bundled in `assets/fonts`, SIL Open Font License), 38 px, gold, *tabular figures* so digits line up in tables.
- Page title: 26 px bold. Section title: 16 px semi-bold. Body: 14 to 16 px. Labels: 12 px.

## Spacing and shape

- Spacing steps: 4, 8, 16, 24, 32 px. Default padding is 16.
- Cards: 16 px rounded corners, 1 px border, no shadow. Icon tiles: 10 px corners.
- Pills/badges: fully rounded.
- Touch targets: at least 48 × 48 px.

## Layout

- **Desktop (window 800 px wide or more):** side menu on the left with the gold MB badge on top; content on the right, centered and no wider than 960 px.
- **Wide desktop (1200 px or more):** the side menu opens up to show labels next to icons and the "MBSA Athlete Hub" name.
- **Phone (under 800 px):** title bar with the MB badge on top, bottom tabs (72 px tall, big touch targets) for the 5 main screens.
- **Android tablet, portrait (about 800 px):** side menu with icons and labels underneath, one page at a time.
- **Android tablet, landscape / wide windows (content area 1000 px or more):** lists and details side by side (Athletes list 400 px on the left, profile on the right). Tapping a name fills the right side instead of opening a new page.
- Touch targets stay at least 48 × 48 px everywhere; the PIN pad keys are 72 px.
- Main screens, in order: Athletes, Testing, Programs, Progress, Settings.

## Grids and leaving a page

- Tiles that repeat (stat tiles, test day cards, test boxes) use `FillGrid`: two equal columns on phones, up to four when there is room. Never leave half the phone empty.
- Pages where the coach types results wrap their Scaffold in `UnsavedGuard`, so going back asks first.

## Motion

- Screens fade forward when opened; main tabs fade and lift 2% in 220 ms; stat numbers rise 8 px in 380 ms.
- Personal-best celebration: gold card with sparks, about 3 seconds, tap to close.
- Everything stays still when the device's "remove animations" setting is on.

## Printing / PDF

Dark screens do not print well. PDFs and printouts (Phase 6) use a light version:
white background, black text, gold and teal only for small accents, and stat numbers in dark ink.

## Accessibility

- Text contrast on the dark background meets WCAG AA (main text ≈ 18:1, secondary ≈ 7.7:1, gold ≈ 10.9:1, teal ≈ 10.6:1; black on gold ≈ 10.9:1).
- Never use color alone to show meaning: pair it with an icon or word (for example "Injured").
- Rank colors: green = top third, yellow `#EAB308` = middle, red = lower third, always with an arrow and words.
- Status colors: green = Available / Cleared, orange = Limited, red = Out. Always shown with a word and an icon.
