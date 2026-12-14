# nfc_reader

Prototype Flutter app for NFC-based check-in in a digital HR application, with a Bloc and Dio app scaffold alongside.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![State](https://img.shields.io/badge/state-flutter__bloc-informational)
![Status](https://img.shields.io/badge/status-prototype-orange)
![Last commit](https://img.shields.io/github/last-commit/Syf-Almjd/nfc_reader)

> **Prototype.** The runnable entry point is a minimal NFC reading demo. The larger `lib/src` application scaffold is not yet wired into `main.dart`.

## What it does

The goal is employee check-in with an NFC tag. Today the app can:

- ask the device whether NFC is available
- start an NFC session when you tap **Check In**
- show the detected tag's data in an on-screen toast (and the debug console)

## Features

**Working in `lib/main.dart`**
- `nfc_manager` availability check and tag discovery session
- `toastification` messages for tag data, "NFC not available" and errors
- Android `NFC` permission and iOS `NFCReaderUsageDescription` entry (placeholder text, to be replaced)

**Scaffolded in `lib/src` (not connected to `main.dart` yet)**
- `flutter_bloc` cubits for remote data, local data, navigation and theme
- `dio` HTTP client with auth-token header and `pretty_dio_logger`
- Token persistence with `shared_preferences`, an auth gate that routes to splash or home
- Splash, authentication, login and registration screens
- Home screen with "QR CHECK IN" and "NFC CHECK IN" tiles (tap handlers are `TODO`)
- Light/dark theming with `adaptive_theme`

Part of this scaffold was carried over from an earlier project: some constants and models (an app title and property-search endpoints) are not about HR or check-in and would need replacing.

## Architecture

```mermaid
flowchart TD
    M["main.dart<br/>NFC demo screen"] --> NM["nfc_manager<br/>isAvailable and startSession"]
    NM --> T["Tag data shown via toastification"]

    subgraph SRC["lib/src (scaffold, not yet wired to main.dart)"]
        APP["app.dart<br/>MultiBlocProvider"] --> AUTH["AuthPage"]
        AUTH -->|"no token"| SPL["Splash / Login / Register"]
        AUTH -->|"token present"| HOME["HomePage<br/>QR and NFC check-in tiles (TODO)"]
        SPL --> RC["RemoteDataCubit<br/>Dio"]
        RC --> API[("REST backend")]
        RC --> LC["LocalDataCubit<br/>shared_preferences token"]
        LC --> AUTH
    end
```

## Tech stack

| Area | Technology |
| --- | --- |
| Framework | Flutter 3.35.1 or later (required by the Syncfusion packages), iOS 15.0 or later |
| NFC | `nfc_manager` |
| State management | `flutter_bloc` (Cubits), `adaptive_theme` |
| Networking | `dio`, `pretty_dio_logger` |
| Local storage | `shared_preferences` |
| UI | `toastification`, `flutter_svg`, `animate_do`, `loading_animation_widget`, Syncfusion sliders/datepicker |
| Other | `dart_secure` (author's package), `image_picker`, `url_launcher`, `intl` |

## Project structure

```text
lib/
├── main.dart                         # NFC reading demo (entry point)
└── src/
    ├── app.dart                      # app root with Bloc providers (not used by main.dart yet)
    ├── config/                       # constants, themes, styles, bloc observer
    ├── data/
    │   ├── local/                    # LocalDataCubit (shared_preferences)
    │   └── remote/                   # RemoteDataCubit (Dio), error handling
    ├── domain/                       # models and AuthPage gate
    └── presentation/
        ├── Cubits/                   # navigation and theme state
        ├── Modules/                  # Splash, Authentication, Home
        └── Shared/                   # reusable widgets
android/  ios/  ...                   # platform folders (NFC permissions configured)
```

## Getting started

Prerequisites: the [Flutter SDK](https://docs.flutter.dev/get-started/install) and a **physical device with NFC** (emulators cannot read tags).

```bash
git clone https://github.com/Syf-Almjd/nfc_reader.git
cd nfc_reader
flutter pub get
flutter analyze
flutter test
flutter run
```

Checked on Flutter 3.38.5 with Xcode 27.2: `pub get` resolves, `analyze` reports no errors (warnings and lint notices remain), the tests pass, and debug builds for the iOS simulator and the web succeed. NFC reading itself was not tested, since it needs a physical device (and does not work on the web).

Notes on setup:

- The Android build has not been verified. Its Gradle (7.6.3), Android Gradle plugin (7.3.0) and Kotlin (1.7.10) versions date from early 2024 and will likely need upgrading for a recent Flutter.
- The images and icons that `lib/src` refers to under `assets/` are not in this repository. Add them and declare them in `pubspec.yaml` before wiring up that code.
- The API base URL in `lib/src/config/utils/managers/app_constants.dart` is a development value. Point it at your own backend before enabling the `lib/src` flow.
- iOS needs a real description in `NFCReaderUsageDescription` and the NFC capability enabled for your signing team.

## Status and roadmap

Early prototype (v1.0.0+1). Honest to-do list based on the code:

- [ ] Wire `lib/src/app.dart` into `main.dart` and connect check-in to the backend
- [ ] Implement the QR and NFC check-in tiles (marked `TODO`)
- [ ] Remove or replace constants and models carried over from the earlier project
- [ ] Verify and update the Android build

## Author

**Saif Almajd** - [github.com/Syf-Almjd](https://github.com/Syf-Almjd)
