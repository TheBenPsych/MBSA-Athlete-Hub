# MBSA Athlete Hub privacy policy

_Last updated: 2026-12-08_

MBSA Athlete Hub is a training and testing app for Munoz Baseball Softball Academy (MBSA). This policy explains what the app does with information.

## What the app stores
The coach enters athletes' names, birth dates, team and position details, contact and parent/guardian details, test results, movement screens and notes. This information is saved **on the coach's own devices** (computer, phone or tablet) in a local database.

## What leaves the device, and only if the coach turns it on
- **Update check:** the app asks GitHub for the latest version number. No athlete data or account details are sent.
- **Sync (optional):** the app keeps a copy of the data in a hidden app folder of **the coach's own Google Drive**, so their devices share the same data. Before it leaves the device, the copy is compressed and **encrypted (AES-256) with a passphrase only the coach knows**. Google, the app's developers and anyone else without the passphrase cannot read it.

## Google user data
- The app requests only the Google permission `drive.appdata` (`https://www.googleapis.com/auth/drive.appdata`). It lets the app create, read and update its own single file in a hidden app folder of the signed-in user's Google Drive. The app cannot see, open or change any other Drive files.
- The app also reads the signed-in account's email address from Google Drive's "about" information, only to show which account sync is using.
- Google user data is used only to provide sync between the coach's own devices. It is not sent to any other server, shared with anyone, sold, used for advertising, or used to train AI models.
- The coach can turn sync off at any time in Settings and choose to delete the Drive copy. Access can also be removed at https://myaccount.google.com/permissions.

## No tracking
The app has no analytics, no advertising and no tracking. There are no app servers: MBSA Athlete Hub does not collect any information about you.

## Children
The app may hold information about athletes under 18. That information is entered and controlled by the coach, stays on the coach's devices and in the coach's own encrypted Drive copy, and is not shared.

## Contact
Questions: open an issue at https://github.com/TheBenPsych/MBSA-Athlete-Hub/issues
