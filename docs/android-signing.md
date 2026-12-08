# Android signing key (one-time setup)

Android only lets an app update itself if every version is "signed" with the same key.
Until this is set up, each Android build uses a throwaway key, so updating means
uninstalling first. Set this up **before** entering real athlete data on a phone.

The key is a secret. It is never stored in the code. It lives in **GitHub Secrets**,
which only the repository owner can see.

## What you need
Claude creates the key file (`mbsa-release.jks`) and a text file with 4 values on
your computer and tells you where they are. Then you do the steps below.

## Steps (about 5 minutes)
1. Open **https://github.com/TheBenPsych/MBSA-Athlete-Hub/settings/secrets/actions**
2. Click the green **New repository secret** button.
3. Add these four secrets one at a time (Name exactly as shown, Value from the text file), clicking **Add secret** after each:
   - `ANDROID_KEYSTORE_BASE64`
   - `ANDROID_KEYSTORE_PASSWORD`
   - `ANDROID_KEY_ALIAS`
   - `ANDROID_KEY_PASSWORD`
4. Tell Claude "secrets added". Claude starts a new build to check it worked.
5. **Keep a backup** of `mbsa-release.jks` and the text file somewhere safe (a USB stick or password manager). If the key is lost, phones must uninstall and reinstall the app to update.
6. Delete the text file from your computer after the backup.
