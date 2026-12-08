# Google setup for Sync (one time, about 20 minutes)

Sync keeps a locked copy of your data in a hidden folder of **your own Google Drive**.
For the app to be allowed to use that folder, Google needs to know the app exists.
You register it once in Google's free developer console. **No payment and no card are needed.**

You will end up with 3 values to paste into GitHub Secrets. They are not passwords to
your Google account, and the repository code never contains them.

## Part A: Register the app with Google (computer, any browser)
**Who does what:** Ben does Parts A to C once, with his own Google account. This only registers the app.
The data goes to whichever Google account signs in **inside the app** (the owner's), so the owner never needs this console.

1. Open **https://console.cloud.google.com/projectcreate** and sign in with your own Google account.
   - If asked, accept the Terms of Service.
   - **Project name:** `MBSA Athlete Hub`. Click **Create**. Wait a few seconds until the bell icon says it's done.
2. Make sure the new project is selected (its name is shown at the top left). Open
   **https://console.cloud.google.com/apis/library/drive.googleapis.com** and click **Enable**.
3. Open **https://console.cloud.google.com/auth/overview** and click **Get started**.
   - **App name:** `MBSA Athlete Hub`. **User support email:** your email. Click **Next**.
   - **Audience:** choose **External**. Click **Next**.
   - **Contact information:** your email. Click **Next**.
   - Tick the box to agree, click **Continue**, then **Create**.
4. Open **https://console.cloud.google.com/auth/scopes** and click **Add or remove scopes**.
   - In the filter box type `drive.appdata`, tick the row `.../auth/drive.appdata`, click **Update**, then **Save** at the bottom.
5. Open **https://console.cloud.google.com/auth/audience** and click **Publish app**, then **Confirm**.
   (This is not an app store: nothing is listed anywhere. It lets any Google account, like the owner's, sign in, and stops Google from signing you out of sync every 7 days. The only permission is the app's own hidden folder, so Google doesn't need to review it.)

## Part B: Make the Windows and Android sign-in ids
6. Open **https://console.cloud.google.com/auth/clients** and click **Create client**.
   - **Application type:** `Desktop app`. **Name:** `MBSA Windows`. Click **Create**.
   - A box shows a **Client ID** and a **Client secret**. Copy both into a note for a moment (or click **Download JSON**).
7. Click **Create client** again.
   - **Application type:** `Web application`. **Name:** `MBSA Android helper`. Leave everything else empty. Click **Create**.
   - Copy the **Client ID** (you don't need its secret).
8. **Android only, after the Android signing key is set up** ([android-signing.md](android-signing.md)): Claude gives you a "SHA-1 fingerprint". Then click **Create client** once more:
   - **Application type:** `Android`. **Name:** `MBSA Android`. **Package name:** `com.mbsa.athletehub`. **SHA-1 certificate fingerprint:** the value from Claude. Click **Create**. Nothing to copy.

## Part C: Put the values in GitHub Secrets
9. Open **https://github.com/TheBenPsych/MBSA-Athlete-Hub/settings/secrets/actions** and click **New repository secret** for each of these (Name exactly as shown):
   - `GOOGLE_DESKTOP_CLIENT_ID`: the Client ID from step 6
   - `GOOGLE_DESKTOP_CLIENT_SECRET`: the Client secret from step 6
   - `GOOGLE_WEB_CLIENT_ID`: the Client ID from step 7
10. Delete the note with the values. Tell Claude **"Google secrets added"**. Claude then publishes a new version with Sync switched on.

## Then, in the app (whoever's Drive should hold the data signs in here)
- **Computer first:** Settings › Sync between devices › **Set up sync** › **Sign in with Google**. Your browser opens; pick your account and click **Continue**/**Allow**. Come back to the app and choose a sync passphrase. **Write it down.**
- **Phone:** same steps, then type the same passphrase. Everything from the computer appears on the phone, and from then on changes go both ways.
- If Google shows "Google hasn't verified this app", click **Advanced**, then **Go to MBSA Athlete Hub**. That is your own app; it is safe.

## Good to know
- **Cost:** free. The sync file is tiny (well under 1% of the free 15 GB).
- The Windows "client secret" ends up inside the installed app; Google expects that for desktop apps and it does not give anyone access to your Drive. Your data is protected by your Google sign-in **and** your sync passphrase.
- Android sync only works in builds signed with the permanent signing key, because Google checks the app's signature (step 8). Until then, the phone's Sync card says it is not switched on yet.
