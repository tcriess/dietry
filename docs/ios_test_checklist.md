# iOS test checklist

For the day with a borrowed Mac. Everything uses the **dev** database.

## Before the day

- [ ] Ask the owner to install **Xcode** from the App Store and open it once. It
      is a huge download. CI builds with Xcode 26.6.
- [ ] Bring `config/ce-dev.json` and `../dietry-cloud/config/cloud-dev.json`.
      They are not in git.
- [ ] Bring GitHub access for the private `dietry-cloud` repo.
- [ ] Check that your dev account is Pro or admin.
- [ ] Bring an **iPhone** and its cable for part 2.

## Setup

- [ ] Flutter **3.47.2** and CocoaPods; `flutter doctor` shows no Xcode problem.
- [ ] Clone `dietry` and `dietry-cloud` next to each other, branch `develop`.
- [ ] Copy the configs back to where they were.

## Part 1 — Community Edition in the Simulator

```bash
open -a Simulator
flutter run --dart-define-from-file=config/ce-dev.json
```

Most important first:

- [ ] **Google login:** the system login window opens, closes by itself, and you
      are logged in. If it stays on "Anmeldung erfolgreich!", tap "Dietry öffnen"
      and note whether that works.
- [ ] Cancel the Google login: back to the login screen, no error message.
- [ ] Log out, log in with e-mail.
- [ ] Close and reopen the app: still logged in.
- [ ] Wait 20 minutes (the token lasts 15), then search a food: still works.
- [ ] Search, add, edit and delete a food entry. Log water and an activity.
- [ ] **Reminders:** switch both on in the profile, allow notifications. Set the
      Mac's clock to 11:58 and reopen the app: the water reminder comes at 12:00.
      Food reminder: the same at 14:58, with nothing logged that day. Reset the
      clock.
- [ ] **Apple Health:** add a weight and a workout in the Simulator's Health app.
      Switch the import on in the profile, allow access, refresh: both show up.
- [ ] Deny Health access once: the app stays usable.
- [ ] Add a photo from the library.
- [ ] Holidays: import an all-day event from the Simulator's calendar.
- [ ] Layout: light and dark, status bar readable, nothing under the notch or the
      home bar, keyboard does not cover the entry form.
- [ ] No "Health Connect" anywhere; it should say "Apple Health".

## Part 2 — Cloud edition on the iPhone

It cannot run in the Simulator (see the release plan). A free Apple ID is enough,
but the app stops working after 7 days.

```bash
cp ../dietry-cloud/dietry.pubspec_overrides.yaml.cloud pubspec_overrides.yaml
flutter pub get
open ios/Runner.xcworkspace   # Runner > Signing: choose the Apple ID as team
flutter run --release --dart-define-from-file=../dietry-cloud/config/cloud-dev.json
```

- If Xcode refuses the bundle id, put a made-up one in `DIETRY_BUNDLE_ID` in
  `ios/Flutter/Release.xcconfig`.
- On the iPhone: turn on Developer Mode, then trust the Apple ID under
  Settings > General > VPN & Device Management.
- Log in with an account that is Pro or admin in the **dev** database, or the
  label scanner and AI stay hidden. (`PREMIUM_ROLE` does not help: the role lookup
  after login overwrites it.)

- [ ] Google login on the real device.
- [ ] **Barcode scanner** finds a product.
- [ ] **Label scanner** reads a nutrition table.
- [ ] **On-device AI:** download the model, describe a meal.
- [ ] Describe a meal by voice.
- [ ] Apple Health with the owner's real data, if they agree. It goes into the
      dev database, so delete it afterwards.
- [ ] A reminder arrives while the phone is locked.
- [ ] Share a progress card.

## Not testable yet

- Sign in with Apple and TestFlight: need the paid account.
- Buying Pro: does not exist on iOS.

## Before handing the devices back

- [ ] Push your fixes, but not the bundle id, signing or `pubspec_overrides.yaml`.
- [ ] Log out of GitHub and the Apple ID on the Mac, delete both repos and the
      configs.
- [ ] Log out of Dietry and delete the app on the iPhone.
