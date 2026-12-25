# Changelog — MyDays

User-facing changes, newest first. The version **name** has stayed `1.0.0` the
whole time; store **build numbers** auto-increment per platform (Codemagic), so
iOS and Android build numbers differ. Dates are commit dates; store-approval
dates are noted where they differ.

Store-review fixes (the reviewer comments / store gates) are tracked separately
in the publishing playbook §8 pre-submission checklist — this file is the
**functional** changelog. Items that are also review gates are marked *(review)*.

---

## Unreleased — on `main`, not yet built

- **Calendar:** each member now sees only their **own** completion toggle on a
  task; the aggregate `x/y` count and other members' chips/subtask-progress are
  shown to **parents only**. Title strikes through on the member's own
  completion. *(task_card.dart)*

## 1.0.0 — Android build 25 (Closed testing, submitted to review 2026-12-24)

- **Fixed Google sign-in on Android** — pass the Firebase Web OAuth client ID as
  `serverClientId`, so `idToken` is no longer null. *(review)* `43ef8f0`
- **Subtask completion is now per-member** — completing a subtask no longer
  marks it done for every member. `682a46d` (+ test `0c31ce2`)
  - Shipped on **Android 25**; **not yet on iOS** (iOS build 27 predates it).

## 1.0.0 — iOS build 27 (App Store, approved 2026-11-06)

- **Pre-fill name from Sign in with Apple** so onboarding doesn't ask for a name
  Apple already supplied (Apple guideline 4, Design). *(review)* `3216203`

## 1.0.0 — iOS build 26 (2026-09-29)

- **Fixed Sign in with Apple** `invalid-credential` / "Invalid OAuth response
  from apple.com" — switched to Firebase's `signInWithProvider(AppleAuthProvider)`
  flow. *(review)* `963132f`

## 1.0.0 — iOS build 25 / CI setup (2026-09-20 → 09-21)

- **iOS distribution signing via App Store Connect API key** env vars — fixes
  ITMS-90035 invalid-binary from manual archives. *(review)* `aa358ae`
- **Added Codemagic CI** (Android + iOS workflows, auto build-number increment). `220a742`

## 1.0.0 — build 22 (original App Store rejection fixes, 2026-07)

- **Fixed the 4 App Store rejection issues for build 22** — Google sign-in hidden
  on iOS (iPad crash, 2.1a), Apple sign-in null-token guard, age-rating
  parental-controls metadata. *(review)* `fe5eba7`
- **Added in-app account deletion** for Google Play / Apple 5.1.1(v) compliance. *(review)* `5295d0a`
- **Added Sign in with Apple** to satisfy Apple guideline 4.8 (required once any
  third-party login is offered). *(review)* `d892065`, `82ee671`
- **Declared export-compliance exemption** in `Info.plist`
  (`ITSAppUsesNonExemptEncryption = false`). *(review)* `f194d7d`
- Added custom app icons (Android/Windows); iOS icons stripped of alpha channel
  for App Store. `711a010`, `dac4e17`, `9cd5272`
- Added permanent Firestore security rules. `038842e`
- Added support + privacy-policy pages for submission. `4bc9fcd`
- Restricted the app to iPhone only (disabled iPad). `f32c0bc`

## 1.0.0 — pre-submission build-up (2026-06)

- Full localization: Swedish, Arabic, Amharic; all screen strings wired. `8b79ca9`, `398416a`
- Compact calendar + "My Tasks" tab for kids; kids' view restricted to their own
  tasks. `9124750`, `d444dc0`
- Per-date subtask completion for recurring tasks. `76c221d`
- Duplicate-task feature; every-other-day recurrence; expandable subtask
  checklist. `f83a850`, `8d20e4f`, `4d4e258`
- Fixed: recurring-task edits silently discarded on save; Save button disabled
  when editing recurring tasks; admins getting child role on login; silent hang
  on sign-in when Firestore read fails. `f0576bb`, `bd92541`, `968cbc1`, `8ff2a05`
- Set bundle ID `com.mydays.app`. `cf5350d`
