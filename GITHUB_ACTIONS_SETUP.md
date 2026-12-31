# GitHub Actions CI/CD setup (replaces Codemagic)

Two manual workflows build and ship MyDays on free GitHub-hosted runners:

- **iOS release** (`.github/workflows/ios-release.yml`) — signed `.ipa` → TestFlight.
- **Android release** (`.github/workflows/android-release.yml`) — signed `.aab` → Google Play internal (draft).

The repo is public, so macOS + Linux runner minutes are free and unlimited.

## 1. Add the repository secrets

GitHub → the MyDays repo → **Settings → Secrets and variables → Actions → New repository secret**.
Add each one below. These are the SAME values you put in Codemagic's environment groups
(`ios_signing`, `google_play`) — you already have the source files from the Codemagic setup.

### iOS (4 secrets)
| Secret name | Value |
|---|---|
| `APP_STORE_CONNECT_ISSUER_ID` | `4e17fab7-42a0-49eb-a4ae-6344310ce9d8` |
| `APP_STORE_CONNECT_KEY_IDENTIFIER` | `R3Q8Y794H7` |
| `APP_STORE_CONNECT_PRIVATE_KEY` | full contents of `AuthKey_R3Q8Y794H7.p8` (open the file, paste everything) |
| `CERTIFICATE_PRIVATE_KEY` | full contents of `ios_distribution_key.pem` |

### Android (5 secrets)
| Secret name | Value |
|---|---|
| `CM_KEYSTORE_BASE64` | base64 of your upload keystore `.jks` (command below) |
| `CM_KEYSTORE_PASSWORD` | keystore password |
| `CM_KEY_ALIAS` | key alias |
| `CM_KEY_PASSWORD` | key password |
| `GCLOUD_SERVICE_ACCOUNT_CREDENTIALS` | full contents of the Google Play service-account JSON |

Turn the keystore into base64 (Windows PowerShell), copied to the clipboard:

```powershell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("C:\path\to\your-keystore.jks")) | Set-Clipboard
```

Then paste as the value of `CM_KEYSTORE_BASE64`.

## 2. Run a build

GitHub → **Actions** tab → pick **iOS release** (or **Android release**) → **Run workflow** →
branch `main` → **Run workflow**. Watch the log. On success:

- **iOS**: the build lands in App Store Connect → TestFlight. Then create version **1.0.3**
  (**+** next to "iOS App"), attach the build, paste "What's New", **Submit for Review**.
- **Android**: a draft release appears on the Play **internal** track; promote to production
  from Play Console when ready.

## Notes
- Triggers are **manual only** (`workflow_dispatch`) — pushing to `main` does NOT auto-build,
  so you choose when to ship. To build on every push to `main` instead, add a `push:` trigger.
- Build numbers auto-increment from the latest TestFlight / Play build, same as Codemagic.
- Flutter is pinned to **3.44.8** (match your local `flutter --version`); bump it in both
  workflow files when you upgrade locally.
- No secret values live in the repo — only secret *names* are referenced.
