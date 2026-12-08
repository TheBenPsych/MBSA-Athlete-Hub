# Design Sheet 05: Sync between computer and phone

**Purpose:** Keep the same athletes, test results and FMS screens on the coach's computer and phone, privately.

**Mockup:** [`mockups/05-sync.html`](mockups/05-sync.html) (also as a live preview: https://claude.ai/artifact/VHaEMYH52yRbgeLtqK2uYG)

## How it works (plain English)
- Every device keeps its own full copy of the data, so the app still works offline.
- Sync keeps one extra copy in a **hidden folder of the coach's own Google Drive** (Drive's "app data" folder: it does not show up in Drive and other apps can't see it).
- That copy is **compressed and locked (AES-256)** with a key made from a **sync passphrase** only the coach knows. Google can't read it.
- A sync: download the copy, merge it in record by record (the **newest change wins**; records that exist on only one side are added), then upload the merged copy.
- Deleted results and screens are kept as hidden "deleted" records so the delete reaches the other device.
- When it runs: when the app opens, when it comes back to the front (phone), about 20 seconds after any change, and with **Sync now**.
- **Offline (Ben asked 2026-12-08):** changes are always saved on the device first. If there's no internet, the card says "Changes waiting to upload. They are safe on this device." The app uploads them **by itself as soon as the connection comes back** (it watches the network), and also retries after 1, 2, 5 and then every 15 minutes.

## Settings › Sync between devices card
- Teal sync icon tile, title "Sync between devices".
- **Not switched on in this build:** a note that the Google setup comes first (shown until the GitHub Secrets are added).
- **Off:** one-line explanation and a gold **Set up sync** button.
- **On:** "On, with *email*. Syncs when the app opens and shortly after each change." Then "Last synced *date time* · *N* changes from your other device".
  - **Sync now** (outlined, spinner while syncing) and **Turn off sync** (text button).
  - Problems in orange above the buttons: no internet, Google sign-in expired (button becomes **Sign in again**), passphrase changed on the other device (button becomes **Enter passphrase**).

## Set-up flow
1. **Sync with your Google Drive** dialog: what happens, the passphrase warning. **Cancel** / **Sign in with Google**.
2. **Signing in to Google**: spinner and "Finish signing in on the Google page, then come back here." Windows opens the browser; Android shows the phone's account picker. **Cancel**, and **Try again** after an error.
3. Passphrase dialog:
   - First device: **Choose a sync passphrase**, two fields (at least 8 characters, must match), **Show/Hide** eye. **Save and sync**.
   - Second device (a copy already exists): **Enter your sync passphrase**, one field. Wrong passphrase shows a red line. **Unlock and sync**. Link **Forgot it? Start fresh from this device** replaces the Drive copy with this device's data and a new passphrase (the other device keeps its data and merges back after entering the new passphrase).
   - Progress bar and "Locking and syncing your data…" while it works.

## Turn off
Dialog: "Everything on this device is kept." **Cancel**, **Turn off and delete Drive copy**, **Turn off**.

## Desktop vs phone
Same card and dialogs; dialogs at most 520 px wide on desktop and full width on phones. Buttons at least 44 px tall.

## Privacy
- Only Google permission asked: `drive.appdata` (the app's own hidden folder). No contacts, no other files.
- The passphrase never leaves the device. The key made from it is saved only on the device (like the athlete data itself).
- Nothing is sent until the coach sets up sync.

**Status:** Built in v0.4.0. Needs the one-time Google setup ([google-sync-setup.md](../google-sync-setup.md)) before it can be switched on.
