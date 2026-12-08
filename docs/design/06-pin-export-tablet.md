# Design Sheet 06: PIN lock, exports, app icon and tablet layout

**Purpose:** Keep athlete data private, get it out on paper or into a spreadsheet, and make the app comfortable on an Android tablet.

**Mockup:** [`mockups/06-pin-export-tablet.html`](mockups/06-pin-export-tablet.html) (preview: https://claude.ai/artifact/4K2tA2kcvcwnRwRD1ZxByV)

## PIN lock
- Settings > **PIN lock** card: "Use a PIN" switch, **Change PIN** button.
- Turning on: enter the PIN twice (4–8 numbers) → a dialog shows a one-time **recovery code** in big gold letters ("Write it down").
- Lock screen: gold lock badge, "Enter PIN", dots (gold when filled), 3×4 round keypad (72 px keys), back and ✓ keys, red message for a wrong PIN or the 30-second wait, **Forgot PIN?** → enter recovery code → lock turns off.
- Turning off or changing the PIN asks for the current PIN.

## Exports
- Athlete page: PDF icon in the top bar → sheet with **Print or preview**, **Save as PDF file**, **Share**.
- FMS results: same PDF icon → printable 4-week program with check boxes.
- Settings > **Export data**: three buttons (Athletes, Test results, FMS screens) → save dialog for a CSV file.
- PDF look: white page, black text, a dark header band with the gold MB badge, teal section titles, light grey row lines, footer "Private: contains athlete information" and page numbers.

## App icon
Gold rounded square with black "MB" and a teal stripe, on black. Used for Windows (app and installer) and Android (including the round/adaptive icon).

## Tablet (Android)
- Portrait: side menu (icons with labels underneath), one page at a time.
- Landscape: side menu with names, Athletes list (400 px) beside the athlete's profile. "Pick an athlete" shows until one is chosen; the selected row is highlighted.

**Status:** Built in v0.6.0.
