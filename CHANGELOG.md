# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [d49bb24] - 2026-12-31 12:56:28 IST

- **Progression**: `37c36d5` --> `d49bb24`
- **Old Commit Hash**: `37c36d5`
- **New Commit Hash**: `d49bb24`
- **Timestamp (IST)**: `2026-12-31 12:56:28 IST`
- **Commit Message**: `docs: add DogParksNear README.md`

### Progression Summary
Updated README.md with complete DogParksNear documentation, features, tech stack, project structure, build/run instructions, and verified test/APK results.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__12-00-01.log); contents were not read.

---

## [6cb2f0c] - 2026-12-31 12:37:59 IST

- **Progression**: `e708017` --> `bf110e9` --> `6cb2f0c`
- **Old Commit Hash**: `e708017` (changelog commit: `bf110e9`)
- **New Commit Hash**: `6cb2f0c`
- **Timestamp (IST)**: `2026-12-31 12:37:59 IST`
- **Commit Message**: `Build DogParksNear release APK.`

### Progression Summary
Resolved 3 flutter analyze lint warnings (unnecessary_underscores), fixed a ParkCard grid overflow in HomeScreen, scoped the Favorites test finder to NavigationBar, passed all 9 tests, and built/verified apk/DogParksNear.apk (49.01 MB).

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [e708017] - 2026-12-31 12:25:47 IST

- **Progression**: `99ef0ac` --> `f004bb1` --> `e708017`
- **Old Commit Hash**: `99ef0ac` (changelog commit: `f004bb1`)
- **New Commit Hash**: `e708017`
- **Timestamp (IST)**: `2026-12-31 12:25:47 IST`
- **Commit Message**: `final application verification`

### Progression Summary
Verified all required DogParksNear configs, Android release settings (com.dogparksnear.app), assets, and tests, and updated Source-Code/lib/main.dart to launch DogParksNearApp. Noted that flutter format/analyze/test could not run because Flutter CLI is not in PATH.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [99ef0ac] - 2026-12-31 12:22:13 IST

- **Progression**: `b21b65b` --> `362e3f2` --> `99ef0ac`
- **Old Commit Hash**: `b21b65b` (changelog commit: `362e3f2`)
- **New Commit Hash**: `99ef0ac`
- **Timestamp (IST)**: `2026-12-31 12:22:13 IST`
- **Commit Message**: `test and fix application.`

### Progression Summary
Added automated unit and widget tests in test/dogparksnear_test.dart covering SearchService, LocationFilters, FencingStatus, WaterAccessInfo, DogRulesInfo, PhotoUploadService, DirectionsService, LocalDatabaseService, OfflineSyncService, and DogParksNearApp 5-tab navigation. Flutter CLI is not available in PATH, so flutter test/analyze could not be executed in this environment.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [b21b65b] - 2026-12-31 12:18:42 IST

- **Progression**: `1df7fe9` --> `ef1cec1` --> `b21b65b`
- **Old Commit Hash**: `1df7fe9` (changelog commit: `ef1cec1`)
- **New Commit Hash**: `b21b65b`
- **Timestamp (IST)**: `2026-12-31 12:18:42 IST`
- **Commit Message**: `add offline support`

### Progression Summary
Added OfflineSyncService to read cached locations/favorites and queue pending changes for synchronization when connectivity returns, plus OfflineIndicatorBanner displaying offline status, pending count, and a Sync action.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [1df7fe9] - 2026-12-31 12:16:33 IST

- **Progression**: `83794a0` --> `b1bd6a3` --> `1df7fe9`
- **Old Commit Hash**: `83794a0` (changelog commit: `b1bd6a3`)
- **New Commit Hash**: `1df7fe9`
- **Timestamp (IST)**: `2026-12-31 12:16:33 IST`
- **Commit Message**: `implement database`

### Progression Summary
Implemented LocalDatabaseService backed by SharedPreferences (matching the template pubspec.yaml dependency) to store locations, facilities, favorites, photo references, and crowding reports with initial records clearly labelled as [DEMO DATA].

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [83794a0] - 2026-12-31 12:13:21 IST

- **Progression**: `5a7cada` --> `1c7d494` --> `83794a0`
- **Old Commit Hash**: `5a7cada` (changelog commit: `1c7d494`)
- **New Commit Hash**: `83794a0`
- **Timestamp (IST)**: `2026-12-31 12:13:21 IST`
- **Commit Message**: `add user profile.`

### Progression Summary
Built ProfileScreen with editable display name dialog, selectable profile avatar, locally loaded saved locations count from StorageService, and application preferences (kilometers/miles, crowding alerts, and preferred map app).

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [5a7cada] - 2026-12-31 12:11:09 IST

- **Progression**: `d0db1cf` --> `aceb523` --> `5a7cada`
- **Old Commit Hash**: `d0db1cf` (changelog commit: `aceb523`)
- **New Commit Hash**: `5a7cada`
- **Timestamp (IST)**: `2026-12-31 12:11:09 IST`
- **Commit Message**: `add directions feature.`

### Progression Summary
Added DirectionsService supporting Google Maps, Apple Maps, and default geo: navigation URIs for parks, cafes, and trails, with graceful fallback when location permissions are unavailable.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [d0db1cf] - 2026-12-31 12:08:08 IST

- **Progression**: `1000b80` --> `028d629` --> `d0db1cf`
- **Old Commit Hash**: `1000b80` (changelog commit: `028d629`)
- **New Commit Hash**: `d0db1cf`
- **Timestamp (IST)**: `2026-12-31 12:08:08 IST`
- **Commit Message**: `add live conditions.`

### Progression Summary
Added LiveConditions model with LiveDataState (loading, available, offline, unavailable) and LiveConditionsSection widget displaying weather, crowding updates, and location status without generating fake live data.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [1000b80] - 2026-12-31 12:05:25 IST

- **Progression**: `d0eb6fc` --> `9e15138` --> `1000b80`
- **Old Commit Hash**: `d0eb6fc` (changelog commit: `9e15138`)
- **New Commit Hash**: `1000b80`
- **Timestamp (IST)**: `2026-12-31 12:05:25 IST`
- **Commit Message**: `add crowding reports`

### Progression Summary
Added CrowdingLevel enum and CrowdingReport model, and updated ReportsScreen to let users submit Quiet, Moderately Crowded, or Very Crowded reports with optional notes. Displays recent reports with relative timestamps and clearly labels them as community-submitted information.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [d0eb6fc] - 2026-12-31 12:02:54 IST

- **Progression**: `b45af99` --> `9136826` --> `d0eb6fc`
- **Old Commit Hash**: `b45af99` (changelog commit: `9136826`)
- **New Commit Hash**: `d0eb6fc`
- **Timestamp (IST)**: `2026-12-31 12:02:54 IST`
- **Commit Message**: `add user photo uploads`

### Progression Summary
Added UserPhoto model, PhotoUploadService with image format (JPG/JPEG/PNG/WEBP) and 5 MB size validation, and LocationPhotoUploader widget with loading indicators, error handling, and uploaded photo gallery preview.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [b45af99] - 2026-12-31 11:59:52 IST

- **Progression**: `0fd14f9` --> `0f621f0` --> `b45af99`
- **Old Commit Hash**: `0fd14f9` (changelog commit: `0f621f0`)
- **New Commit Hash**: `b45af99`
- **Timestamp (IST)**: `2026-12-31 11:59:52 IST`
- **Commit Message**: `add favourites feature.`

### Progression Summary
Implemented FavoritesScreen backed by local SharedPreferences storage via StorageService, allowing users to view and remove saved parks, cafes, and trails with an empty-state prompt when no favorites exist.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [0fd14f9] - 2026-12-31 11:56:56 IST

- **Progression**: `56b40bc` --> `b361833` --> `0fd14f9`
- **Old Commit Hash**: `56b40bc` (changelog commit: `b361833`)
- **New Commit Hash**: `0fd14f9`
- **Timestamp (IST)**: `2026-12-31 11:56:56 IST`
- **Commit Message**: `add dog rules`

### Progression Summary
Added DogRulesInfo model with RuleVerificationStatus (verified, unverified, unknown) and DogRulesCard widget displaying leash requirements, allowed dog areas, restrictions, and other facilities without presenting unverified rules as confirmed facts.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [56b40bc] - 2026-12-31 11:53:56 IST

- **Progression**: `cea0e85` --> `1d06b76` --> `56b40bc`
- **Old Commit Hash**: `cea0e85` (changelog commit: `1d06b76`)
- **New Commit Hash**: `56b40bc`
- **Timestamp (IST)**: `2026-12-31 11:53:56 IST`
- **Commit Message**: `add water access information`

### Progression Summary
Added WaterFacility enum, WaterAccessInfo model, and WaterAccessBadge widget to display drinking water availability and water facilities with clear icons and labels across parks, cafes, and trails.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [cea0e85] - 2026-12-31 11:51:08 IST

- **Progression**: `39a0328` --> `4b275c2` --> `cea0e85`
- **Old Commit Hash**: `39a0328` (changelog commit: `4b275c2`)
- **New Commit Hash**: `cea0e85`
- **Timestamp (IST)**: `2026-12-31 11:51:08 IST`
- **Commit Message**: `add fencing information.`

### Progression Summary
Added FencingStatus enum (fenced, partiallyFenced, notFenced, unknown) with safe parsing that defaults unavailable metadata to Unknown instead of guessing, plus the reusable FencingBadge widget.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [39a0328] - 2026-12-31 11:48:34 IST

- **Progression**: `9df2585` --> `157fa68` --> `39a0328`
- **Old Commit Hash**: `9df2585` (changelog commit: `157fa68`)
- **New Commit Hash**: `39a0328`
- **Timestamp (IST)**: `2026-12-31 11:48:34 IST`
- **Commit Message**: `add location details.`

### Progression Summary
Created PlaceDetailScreen showing a location's photo gallery, name, category, rating, distance, address, opening hours, available facilities, fenced area details, water access, dog rules checklist, and Get Directions action.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [9df2585] - 2026-12-31 11:46:05 IST

- **Progression**: `d415f70` --> `0262b39` --> `9df2585`
- **Old Commit Hash**: `d415f70` (changelog commit: `0262b39`)
- **New Commit Hash**: `9df2585`
- **Timestamp (IST)**: `2026-12-31 11:46:05 IST`
- **Commit Message**: `add location filters.`

### Progression Summary
Added LocationFilters model and FilterBottomSheet widget supporting filters for fenced areas, water access, dog-friendly rules, max distance slider, and categories (Parks, Cafes, Trails) with Apply and Clear actions.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [d415f70] - 2026-12-31 11:44:02 IST

- **Progression**: `3c572af` --> `d82818a` --> `d415f70`
- **Old Commit Hash**: `3c572af` (changelog commit: `d82818a`)
- **New Commit Hash**: `d415f70`
- **Timestamp (IST)**: `2026-12-31 11:44:02 IST`
- **Commit Message**: `add search functionality`

### Progression Summary
Implemented offline-first search functionality across dog parks, pet-friendly cafes, and trails via SearchPlace, SearchService, and SearchScreen. Supports filtering by name, location, category, and amenities, displays result counts and detailed cards, and shows an empty-results state with a Clear search action.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [3c572af] - 2026-12-31 11:43:18 IST

- **Progression**: `fc3f4de` --> `e96da62` --> `3c572af`
- **Old Commit Hash**: `fc3f4de` (changelog commit: `e96da62`)
- **New Commit Hash**: `3c572af`
- **Timestamp (IST)**: `2026-12-31 11:43:18 IST`
- **Commit Message**: `add interactive map`

### Progression Summary
Built the interactive offline-first ExploreScreen map using InteractiveViewer and CustomPainter, displaying dog-friendly parks, cafes, and trails with category filter chips, selectable markers, place detail card, and graceful location permission handling.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [fc3f4de] - 2026-12-31 11:37:22 IST

- **Progression**: `ca76ea1` --> `3fbef56` --> `fc3f4de`
- **Old Commit Hash**: `ca76ea1` (changelog commit: `3fbef56`)
- **New Commit Hash**: `fc3f4de`
- **Timestamp (IST)**: `2026-12-31 11:37:22 IST`
- **Commit Message**: `add bottom navigation`

### Progression Summary
Added 5-tab functional bottom navigation in DogParksNearApp (Home, Explore Map, Favorites, Reports, Profile) using NavigationBar and IndexedStack with DogParksTheme light/dark modes. Added ReportsScreen and registered the reports route in AppRoutes.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [ca76ea1] - 2026-12-31 11:35:13 IST

- **Progression**: `80f2b19` --> `4296bb4` --> `ca76ea1`
- **Old Commit Hash**: `80f2b19` (changelog commit: `4296bb4`)
- **New Commit Hash**: `ca76ea1`
- **Timestamp (IST)**: `2026-12-31 11:35:13 IST`
- **Commit Message**: `build home screen`

### Progression Summary
Built the responsive DogParksNear HomeScreen with branding header, live search bar filtering nearby parks, quick navigation chips (Parks, Cafes, Trails, Favorites), Nearby Dog Parks list/grid using ParkCard, horizontal Recommended Cafes carousel, and Popular Trails list.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [80f2b19] - 2026-12-31 11:32:31 IST

- **Progression**: `3242924` --> `b48a350` --> `80f2b19`
- **Old Commit Hash**: `3242924` (changelog commit: `b48a350`)
- **New Commit Hash**: `80f2b19`
- **Timestamp (IST)**: `2026-12-31 11:32:31 IST`
- **Commit Message**: `add app icon and splash screen`

### Progression Summary
Generated and configured a dog and green park themed app icon (assets/icon.png) and splash screen (assets/splash.png and Source-Code/assets/images/splash.png). Registered assets/images/ in Source-Code/pubspec.yaml while keeping the existing flutter_launcher_icons config pointing to ../assets/icon.png.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [3242924] - 2026-12-31 11:28:47 IST

- **Progression**: `274aa8c` --> `598e39c` --> `3242924`
- **Old Commit Hash**: `274aa8c` (changelog commit: `598e39c`)
- **New Commit Hash**: `3242924`
- **Timestamp (IST)**: `2026-12-31 11:28:47 IST`
- **Commit Message**: `add application theme.`

### Progression Summary
Added DogParksTheme in lib/theme/dog_parks_theme.dart using a natural green, white, and earthy Material 3 palette (light and dark modes) with consistent spacing, radius tokens, typography, buttons, cards, chips, icons, navigation bar, and input field styling.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [274aa8c] - 2026-12-31 11:25:36 IST

- **Progression**: `8d1929e` --> `272a44d` --> `274aa8c`
- **Old Commit Hash**: `8d1929e` (changelog commit: `272a44d`)
- **New Commit Hash**: `274aa8c`
- **Timestamp (IST)**: `2026-12-31 11:25:36 IST`
- **Commit Message**: `create application structure.`

### Progression Summary
Created the DogParksNear application structure inside Source-Code/ following the template architecture: core constants, DogPark model, offline-first ParkService and StorageService, ParkProvider, AppRoutes, DistanceFormatter, reusable ParkCard and AmenityChip widgets, Home/Explore/Favorites/Profile screens, and assets/images/.gitkeep.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [8d1929e] - 2026-12-31 11:20:56 IST

- **Progression**: `a95a8d8` --> `8d1929e`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `8d1929e`
- **Timestamp (IST)**: `2026-12-31 11:20:56 IST`
- **Commit Message**: `Setup DogParksNear project`

### Progression Summary
Configured the project name as DogParksNear (package: dogparksnear) and application ID as com.dogparksnear.app across pubspec.yaml, Android Gradle/manifest/MainActivity.kt, web manifest/index.html, and widget_test.dart while keeping all existing template dependencies and configurations intact.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-09-45.log); contents were not read.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
