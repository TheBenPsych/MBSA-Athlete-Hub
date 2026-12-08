# Design Sheet 11: Client Manager

**Purpose:** Track every athlete as a client: status, who to contact, what to follow up on and when, and what was said. No attendance (Ben, decision 28).

**Mockup:** [`mockups/11-client-manager.html`](mockups/11-client-manager.html) (preview: https://claude.ai/artifact/2WqmVyRk46wLv2PndjBTLr)

## Status
- Lead, Current, Paused, Former. Shown as a badge in the profile header; Lead and Paused also show on the athletes list.
- Ben picked "Add status, keep Archive": an athlete whose status was never set shows Former if archived and Current otherwise. Tapping a status saves it. Archive still works the same way and is not changed by the status.

## Athletes list
- New **Follow-ups** button under the title: "N clients due" in red when anything is due today or late, otherwise the number open.
- New filters: **Status** (menu) and **Follow-up due** (chip), next to Age group, Team and Archived.
- A red calendar icon on a row means that client has a follow-up due.

## Profile cards (after Coach notes)
- **Client:** the four status chips, the guardian from the profile, then extra contacts (Parent, Guardian, Athlete, Coach, Other) with phone, email and a note. Tap to edit or delete.
- **Follow-ups:** open ones soonest first with a done box, colored by when they are due (red late, gold today, teal this week). Quick dates: Tomorrow, 1 week, 2 weeks, 1 month. Done ones fold away under "Show done".
- **Contact log:** Call, Text, Email, In person or Other, who it was with, what was said, and the date. Newest first, last 5 shown.

## Follow-ups page
- Every client's open follow-ups grouped Overdue, Today, Next 7 days, Later. Tick to mark done; tap to edit.

## Exports
- Settings > Export data: **Client list** (status, contacts, next follow-up, last contact) and **Contact log**.

## Data
- Database version 6: an empty status field on athletes plus three new tables (contacts, follow-ups, contact log), all synced. Nothing existing changes.

**Status:** Built in v0.10.0.
