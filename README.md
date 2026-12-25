# Dietry — Open-Source Nutrition Diary

> Track food, macros, and body metrics. Self-host it yourself or use the managed Cloud Edition.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D3.0.2-blue?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Linux-lightgrey)](https://flutter.dev/multi-platform)

Dietry is a full-featured Flutter nutrition tracker backed by a PostgreSQL database (Neon) accessed via PostgREST. Authentication uses Google OAuth2 with JWT tokens. It runs on Android, iOS, Web (PWA), and Linux desktop from a single codebase.

---

## Features

- **Food diary** — log meals from your own food database, the Open Food Facts catalog, or as custom entries
- **Macros & calories** — daily/weekly breakdown of calories, protein, fat, carbs, fiber, and more
- **Personal goals** — nutrition targets based on BMR/TDEE (Mifflin-St Jeor), activity level, and body goals
- **Activity tracking** — log workouts; import from Health Connect (Android) and Apple Health (iOS)
- **Body measurements** — weight, BMI, and body data tracked over time with charts
- **Water tracking** — simple daily hydration log
- **Open Food Facts** — search millions of products, no API key needed
- **Offline-capable** — queues writes when offline and syncs on reconnect
- **Privacy-first** — Row Level Security on every table; each user only sees their own data

### Community Edition vs Cloud Edition

This repository is the **Community Edition** — fully open source, self-hosted.

The **Cloud Edition** adds managed hosting, meal templates, and micronutrient tracking (vitamins, minerals). Its additional features live in a separate private package (`dietry_cloud`) that slots in via `pubspec_overrides.yaml`. The app compiles fine without it; the community stub package provides no-op implementations.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | Flutter 3.x / Dart ≥ 3.0.2 |
| Database | PostgreSQL via [Neon](https://neon.tech) |
| API | PostgREST (REST → SQL translation) |
| Auth | Google OAuth2 + JWT (Neon Auth / Better Auth) |
| HTTP | Dio with JWT interceptor + auto-retry on 401 |
| Charts | fl_chart |
| Health data | `health` package (Health Connect / HealthKit) |
| Storage | FlutterSecureStorage (native) / localStorage (web) |

---

## Project Structure

```
dietry/
├── lib/
│   ├── main.dart                  # App entry point & routing
│   ├── app_config.dart            # Build-time config (dart-define)
│   ├── models/                    # Pure data classes
│   ├── services/                  # Business logic & backend communication
│   ├── screens/                   # 13 screens
│   ├── widgets/                   # Reusable UI components
│   └── l10n/                      # Localization strings (de, en, es)
├── packages/
│   └── dietry_cloud/              # Community stub (no-op cloud features)
├── sql/                           # PostgreSQL schema & migrations
├── config/
│   ├── ce-dev.json                # Community Edition dev config
│   └── ce-prod.json.example       # Community Edition production template
├── web/
│   ├── index.html                 # Flutter web entry point
│   ├── landing.html               # Marketing landing page
│   └── auth_callback.html         # OAuth redirect handler
└── scripts/                       # Build, run & release scripts (see scripts/README.md)
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) ≥ 3.x
- A [Neon](https://neon.tech) PostgreSQL project
- A Google OAuth 2.0 Client ID ([guide](https://developers.google.com/identity/protocols/oauth2))

### 1. Clone & install dependencies

```bash
git clone https://github.com/tcriess/dietry.git
cd dietry
flutter pub get
```

### 2. Configure

Edit `config/ce-dev.json` (or use your own) with your backend details:

```json
{
  "DATA_API_URL": "https://<your-neon-project>.neon.tech",
  "AUTH_BASE_URL": "https://<your-auth-endpoint>",
  "ENVIRONMENT": "dev"
}
```

For production, use `config/ce-prod.json.example` as a template.

> **Cloud Edition**: its configs live in the private `dietry_cloud` repo, not here — use `../dietry-cloud/config/cloud-dev.json`.

### 3. Set up the database

Run the SQL migration files in `sql/` in order against your Neon project. Migrations are numbered sequentially:

```bash
# In the Neon SQL editor or via psql, run each in order:
\i sql/00_initial_schema.sql
\i sql/01_feedback.sql
\i sql/02_liquid_foods.sql
# … continue through all numbered files in order
```

Each file is idempotent (`CREATE TABLE IF NOT EXISTS`, `CREATE OR REPLACE`, etc.).

### 4. Run

```bash
# Community Edition
flutter run -d chrome   --dart-define-from-file=config/ce-dev.json   # Web
flutter run -d linux    --dart-define-from-file=config/ce-dev.json   # Linux desktop
flutter run -d <device> --dart-define-from-file=config/ce-dev.json   # Android / iOS

# Cloud Edition (requires the private dietry_cloud package + its own config)
flutter run -d chrome   --dart-define-from-file=../dietry-cloud/config/cloud-dev.json  # Web
```

---

## Building for Production

```bash
# Web
flutter build web --release --dart-define-from-file=config/prod.json

# Android APK
flutter build apk --release --dart-define-from-file=config/prod.json

# Linux
flutter build linux --release --dart-define-from-file=config/prod.json
```

### iPhone (experimental)

The Community Edition is not in the App Store. Each release has an unsigned
`dietry-ce-ios-unsigned.ipa` (iOS 15.5 or later) that you sign with your own free
Apple account, using [SideStore](https://sidestore.io) or
[AltStore Classic](https://altstore.io). You need a computer for the first
install, and the app stops working after 7 days unless it is refreshed.

It has only been tested in the iOS Simulator so far, not on a real iPhone. If you
just want to use Dietry, open the web app in Safari and add it to the Home Screen.

To build the file yourself on a Mac with Xcode:

```bash
flutter build ios --release --no-codesign --dart-define-from-file=config/prod.json
./scripts/package-ios-unsigned.sh dietry-ce-ios-unsigned.ipa
```

### Build scripts

`flutter build` on its own is not enough for this app: the edition decides the
applicationId, which `dietry_cloud` package is linked and which keystore signs the
result, and the config for the Cloud Edition is not in this repository. `scripts/`
wraps all of that, taking the edition, the backend and the target as its arguments:

```bash
./scripts/build.sh ce dev android --run        # CE dev APK, installed on a connected device
./scripts/build.sh cloud prod android          # Cloud prod APK + Play Store bundle
./scripts/build.sh cloud prod web --deploy     # build and publish the web app
./scripts/run-android.sh cloud dev             # hot-reload session against the cloud dev backend
./scripts/release-all.sh                       # every edition × environment × target
```

They reproduce what CI builds, refuse a config that disagrees with the arguments,
fail rather than silently signing with the debug key, ask before deploying to
production, and restore `pubspec.lock`, `pubspec_overrides.yaml` and
`android/key.properties` on exit. See [`scripts/README.md`](scripts/README.md) for
the options and the reasoning.

---

## Authentication Flow

**Web**: `LoginScreen` → Google OAuth → `web/auth_callback.html` (handles redirect outside Flutter, stores JWT in `localStorage`) → Flutter reads JWT back.

**Native**: Flutter → platform OAuth browser → deep-link callback → JWT stored in `FlutterSecureStorage`.

JWT auto-refresh runs 5 minutes before expiry; retries on 401 up to 3 times.

---

## Localization

Strings live in `lib/l10n/intl_*.arb` (English, German, Spanish). To add a language, copy `intl_en.arb` and translate the values, then add the locale to `lib/app_localizations.dart`.

---

## Running Tests

```bash
flutter test                                          # all tests
flutter test test/services/jwt_helper_test.dart       # single file
flutter test --name "BMR"                             # filter by name
flutter test --coverage                               # with coverage
flutter analyze                                       # static analysis
flutter format lib/                                   # format
```

---

## Contributing

Contributions are welcome — bug reports, feature requests, translations, and pull requests.

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/my-feature`)
3. Commit your changes
4. Open a pull request

Please open an issue first for larger changes so we can discuss the approach.

---

## License

This project is licensed under the **MIT License** — see [LICENSE](LICENSE) for details.

The Cloud Edition's additional features (`dietry_cloud` package, excluding the community stub in `packages/dietry_cloud/`) are **not** open source and are not included in this repository.
