# iOS release plan (Cloud edition)

Long-running effort to ship the **Cloud edition** to iOS. macOS is a possible
nice-to-have but explicitly **not** a goal. The iOS build is the Cloud edition
(private repo `../dietry-cloud`); the open-source CE repo holds the shared code.

## Why a native app at all

Almost everything works in the web app already. The native iOS app exists for
three things, which are therefore **required at parity from day one**:

1. **Native notifications** (water reminders, etc.)
2. **Label scanner** (camera / `mobile_scanner`)
3. **HealthKit** (the iOS counterpart to Android Health Connect)

## Constraints

- **No permanent Mac access.** CI is both the build machine and the test harness.
  Renting a cloud Mac is a fallback only — the project earns nothing yet, so
  free-first.
- **Devices can be borrowed** but only for short windows, not extended periods.

## Sign-in (App Review guideline 4.8)

Offering Google login requires an equivalent such as Sign in with Apple. Neon
Auth supports Apple since 2026-10-30, so this no longer blocks us. Setting it up
needs the paid Apple account, so it belongs to Phase 3. Email-only login on iOS
stays the fallback.

Google login uses the system login window (`flutter_web_auth_2`). Neon Auth only
accepts https callbacks, so `www.dietry.de/auth/callback_app` (dietry-hp)
forwards to the `de.dietry.auth` scheme the app listens for. No associated
domains or paid account needed.

## Cost floor (unavoidable, at the very end)

- **$99/year Apple Developer Program** — required for signing, TestFlight, App
  Store. No free substitute.
- **~1 focused day with a borrowed iPhone** — the Simulator has no camera and
  only stub Health data, so the **label scanner and HealthKit can only be
  validated on a real device**. Everything else is free.

## Free, no-Mac dev loop

- **CE:** `.github/workflows/ios-simulator.yml`. The CE repo is public, so
  GitHub's macOS runners are free. It builds for the Simulator, launches the app
  and uploads a screenshot. Read failures with `gh run view --log-failed`.
- **Cloud:** `ios-device.yml` in dietry-cloud. Compile check for a real device,
  no signing. The repo is private, so macOS minutes count 10x (about 45 per
  run); it only runs when that file changes. `codemagic.yaml` does the same.
- **The Cloud edition cannot run in the Simulator:** `google_mlkit` has no arm64
  Simulator binaries, `cactus` has only those. Test shared features with CE, the
  label scanner, on-device AI and purchases on an iPhone. Replacing ML Kit with
  Apple's Vision on iOS would lift this.

## Key code facts (from a repo audit, 2026-05-30)

- **Bundle id / name** come from `DIETRY_BUNDLE_ID` and `APP_DISPLAY_NAME` in
  `ios/Flutter/*.xcconfig` (CE defaults). Cloud builds append
  `DIETRY_BUNDLE_ID = de.dietry.app`.
- `ios/` and `macos/` scaffolds exist but are vanilla `flutter create`. (If
  macOS is ever pursued: its `Release.entitlements` is missing
  `com.apple.security.network.client`, which would block all backend calls.)
- iOS-sensitive plugins needing Info.plist usage strings: `image_picker` +
  `mobile_scanner` (camera, photo library), `health` (HealthKit share/update).
  `flutter_secure_storage` (Keychain) and `sqflite` are automatic.
- **Local notifications** are scheduled on iOS 14 days ahead
  (`ios_reminder_plan.dart`), because iOS can't skip one day of a daily repeat.

## Phases

### Phase 1 — free Simulator build
- Done 2026-12-20: CE builds and launches in CI, the Cloud edition compiles for a
  device.

### Phase 2 — needs a Mac (no paid account)
- Done 2026-12-25 on a borrowed MacBook, CE in the Simulator: Google login,
  reminders planned, Apple Health import, calendar import. Not covered: e-mail
  login, refused Health access, a reminder actually appearing.
- See [ios_test_checklist.md](ios_test_checklist.md) for what needs an iPhone.
- From v1.10.5, CE releases include an unsigned `.ipa` for SideStore/AltStore.

### Phase 3 — paid + borrowed-device release
- Enroll Apple Developer Program ($99), create App ID `de.dietry.app` with
  capabilities (HealthKit, Sign in with Apple), set up signing.
- **Sign in with Apple:** the button exists but is hidden. Enable Apple in Neon
  Auth for dev, then prod (https://neon.com/docs/auth/guides/setup-oauth), then
  set `"APPLE_SIGN_IN": "true"` in the config. Check what account deletion has to
  do: Apple expects the Apple login to be revoked too.
- **Pro subscription:** iOS has none, so the upgrade offers never show there.
  Elsewhere they are hidden until `"PRO_OFFERS": "true"` is set in the config;
  set it once the Play Store subscription is live.
- In one focused borrowed-iPhone session, validate device-only features:
  login, HealthKit, barcode camera, notifications.
- TestFlight → App Store submission.
