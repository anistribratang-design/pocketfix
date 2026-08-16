# PocketFix

PocketFix is an offline-first Flutter Android utility for solving everyday household, technology, car, office, personal, and emergency problems through short, practical, step-by-step procedures.

## Features

The application includes a first-launch welcome flow, four-destination bottom navigation, Home discovery, Explore categories, real-time keyword search, difficulty filters, saved fixes, recently viewed and completed history, required-item checklists, safety guidance, per-step completion, progress indicators, timed steps, completion feedback, custom fix creation and editing, destructive-action confirmation, theme and preference settings, and local JSON export/import.

The initial release ships with **32 official fixes** across Home, Cleaning, Tech, Car, Office, Personal, and Emergency categories. It is usable without account creation or network access.

## Screens

The implemented screen set is documented in the [HTML screenshot gallery](docs/screens.html), including Welcome, Home, Explore, Search, Fix detail, Safety, Steps, Timer, Completion, Saved, Profile, Create Custom Fix, Edit Custom Fix, and Settings.

## Tech stack

| Area | Choice |
| --- | --- |
| UI | Flutter 3.47, Material 3, Material Icons |
| Language | Dart 3.13 |
| State | Reactive local `ChangeNotifier` store |
| Storage boundary | Versioned local JSON export/import; ready for a Room/DataStore adapter |
| Platforms | Android and Web preview |
| CI | GitHub Actions with Flutter setup, analysis, tests, lint, APK build, and artifact upload |

## Architecture

PocketFix uses a presentation-first structure suitable for an offline utility. `Store` owns local user state and immutable seed content; screens consume it through `AppStore`; reusable widgets provide cards, tags, empty states, safety guidance, and step interactions. The detailed design is in [docs/architecture.html](docs/architecture.html), while the data model is in [docs/database.html](docs/database.html).

## Build instructions

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --debug
```

The debug APK is generated at `build/app/outputs/flutter-apk/app-debug.apk`.

For a browser preview:

```bash
flutter build web
```

## Test instructions

```bash
flutter analyze
flutter test
```

The suite covers official seed content, category completeness, bookmark and history state, progress completion/reversal, onboarding, bottom navigation, profile navigation, and real-time search. The testing report is available at [docs/testing.html](docs/testing.html).

## Release instructions

Use a signed Android build for release distribution. Keep signing credentials outside the repository and pass them through the CI environment. The included workflow intentionally builds and uploads only a debug APK and does not commit secrets.

## Documentation

Open [docs/index.html](docs/index.html) locally. The documentation is self-contained, uses the PocketFix blue/teal visual system, and links to architecture, workflow, database, screens, and testing pages.

## Known limitations

The first release uses an in-memory reactive store with a versioned export/import boundary rather than Room/DataStore. Import is intentionally paste-based in this build; a future Android-specific adapter can connect it to the Storage Access Framework. Timer reminders are local UI behavior and do not request notification permission by default. Seed illustrations are represented by Material iconography to keep the offline bundle lightweight.

## Future roadmap

The next iteration can add Room/DataStore persistence, Android Storage Access Framework file selection, local notification scheduling for timers, richer step media, reorderable custom steps, dark-mode screenshot coverage, accessibility semantics tests, and a signed release workflow.
