# Android signing key (one-time setup)

Android only lets an app update itself if every version is "signed" with the same key.
Until this is set up, each Android build uses a throwaway key, so updating means
uninstalling first. Set this up **before** entering real athlete data on a phone.

The key is a secret. It is never stored in the code. It lives in **GitHub Secrets**,
which only the repository owner can see.

## Steps (about 10 minutes, Windows)
1. Install Java (it includes `keytool`): https://adoptium.net/temurin/releases/?os=windows&package=jdk, the **.msi** for Windows x64, then Next through the installer. Skip if `keytool` already works.
2. Open **Windows PowerShell** and run:
   `cd $HOME\Documents; keytool -genkeypair -v -keystore mbsa-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias mbsa`
   Choose a strong password (typing shows nothing), press Enter for the name questions, type `yes`.
3. Copy the key as text: `[Convert]::ToBase64String([IO.File]::ReadAllBytes("$HOME\Documents\mbsa-release.jks")) | Set-Clipboard`
4. Open **https://github.com/TheBenPsych/MBSA-Athlete-Hub/settings/secrets/actions** and add 4 secrets with **New repository secret**:
   - `ANDROID_KEYSTORE_BASE64`: paste (Ctrl+V) from step 3
   - `ANDROID_KEYSTORE_PASSWORD`: the password
   - `ANDROID_KEY_ALIAS`: `mbsa`
   - `ANDROID_KEY_PASSWORD`: the same password
5. For Google sign-in (Sync), get the fingerprint: `keytool -list -v -keystore "$HOME\Documents\mbsa-release.jks" -alias mbsa` and copy the **SHA1:** value into step 8 of [google-sync-setup.md](google-sync-setup.md). The fingerprint is not secret.
6. **Back up** `mbsa-release.jks` (USB stick) and the password (password manager). If the key is lost, phones must uninstall the app to update.
7. Tell Claude "signing secrets added". Never paste the password or key text in chat.

The first signed version can't install over a test (debug-signed) version: uninstall the app on the phone once first (this deletes the phone's data).
