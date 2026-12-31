# DogParksNear

> **Platform:** Android & Web (Flutter)  
> **Application ID:** `com.dogparksnear.app`  
> **Latest Release:** `v1.0.0` — `apk/DogParksNear.apk`  
> **Status:** Completed

---

## Description

DogParksNear helps dog owners discover nearby dog parks, pet-friendly cafes, and scenic walking trails in one clean, offline-first mobile app.  
Whether you are planning a quick afternoon outing or exploring a new neighborhood, DogParksNear gives you clear information on fencing status, water access, dog-friendly rules, and community crowding reports.  
Users can search and filter locations, inspect detailed amenity cards, save favorites locally, upload community photos, submit crowding updates, and open directions in their preferred map app.  
Built with Material 3 and a natural green, white, and earthy theme, the app supports both light and dark modes with responsive layouts across screen sizes.  
All unverified rules, missing fencing details, and unavailable live data are explicitly labelled instead of guessed.

---

## Outcome

- **User Impact:** Makes finding safe, well-equipped dog-friendly locations faster and clearer with dedicated badges for fencing, water access, and verified dog rules.
- **Functional Deliverable:** Working Flutter application with 5-tab navigation (`Home`, `Explore Map`, `Favorites`, `Reports`, `Profile`), search, filters, photo upload validation, offline caching/sync, and verified release APK (`49.01 MB`).
- **Quality & Reliability:** Verified with `flutter analyze` (0 issues), `flutter test` (9/9 tests passed), and `flutter build apk --release`.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`DogParksTheme`, light & dark modes, responsive layout) |
| **State Management** | `ChangeNotifier` (`ParkProvider`) & `StatefulWidget` |
| **Local Storage / DB** | `SharedPreferences` (`LocalDatabaseService`, `StorageService`, `OfflineSyncService`) |
| **Assets & Icons** | Custom `assets/icon.png` & `assets/splash.png` (`flutter_launcher_icons`) |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` workflow) |

---

## Key Features

- **Home Screen:** Branding header, live search bar, quick navigation chips, nearby dog parks list/grid, recommended cafes carousel, and popular trails.
- **Interactive Explore Map:** Zoomable/pannable offline-first map with color-coded markers for parks, cafes, and trails, category filters, details card, and location permission handling.
- **Search & Filters:** Search by name, location, or category with empty-results handling, plus modal filters for fenced areas, water access, dog-friendly rules, max distance, and categories.
- **Detailed Location View:** Photos, address, distance, opening hours, facilities, fencing status (`Fenced` / `Partially Fenced` / `Not Fenced` / `Unknown`), water access, verified dog rules, and directions.
- **Favorites & Profile:** Locally persisted favorites across parks, cafes, and trails, plus an editable profile screen with distance units, alert toggles, and preferred map app.
- **Crowding Reports & Photo Uploads:** Community-submitted `Quiet` / `Moderately Crowded` / `Very Crowded` reports with timestamps, plus validated image upload support (JPG/PNG/WEBP, max 5 MB).
- **Offline Support & Live Conditions:** Cached locations/favorites, offline indicator banner with pending sync queue, and explicit `loading`/`offline`/`unavailable` states for live conditions.

---

## Project Structure

```text
.
├── Source-Code/        # Flutter application (lib/, android/, web/, test/, pubspec.yaml)
├── apk/                # Compiled release APK output (DogParksNear.apk)
├── assets/             # App icon (icon.png), splash screen (splash.png), screenshots/
├── .agents/            # Commit progression changelog builder skill
├── setup/              # Setup scaffolding & workflow docs
├── CHANGELOG.md        # Two-commit progression log & release history
└── README.md           # Project overview & documentation
```

---

## Getting Started (How to Run)

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio / Android SDK & JDK (for Android builds)
- Git

### Run Locally
```bash
git clone https://github.com/demo-socs/26BCS133.git
cd 26BCS133/Source-Code
flutter pub get
flutter run
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```
Copy `Source-Code/build/app/outputs/flutter-apk/app-release.apk` to `apk/DogParksNear.apk`.

---

## Testing & Verification

| Check | Command | Result |
|---|---|---|
| Static Analysis | `flutter analyze` | PASS — 0 issues found |
| Automated Tests | `flutter test test/dogparksnear_test.dart` | PASS — 9/9 tests passed |
| Release Build | `flutter build apk --release` | PASS — 49.01 MB (`apk/DogParksNear.apk`) |

---

## Changelog

Every milestone is tracked using a two-commit progression workflow.  
View the full history in [CHANGELOG.md](CHANGELOG.md).
