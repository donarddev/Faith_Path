# FaithPath

**Walk daily with faith, prayer, and reflection.**

FaithPath is a Catholic Spiritual Companion App for students, young adults, and parish members. It includes daily prayers, Bible verses, rosary guidance, confession preparation, saint reflections, prayer intentions, journaling, and reminders.

## Features

- Splash screen, onboarding, login & register (local validation)
- Home dashboard with daily verse, quick actions, and previews
- Prayers (12+), Rosary guide with step tracker, Confession guide
- Saints, Prayer request wall, Spiritual journal, Reminders, Profile

## Requirements

- Flutter SDK 3.x (tested with Flutter 3.41+)
- Dart 3 with null safety

## How to Run

```bash
cd faith_path
flutter pub get
flutter run
```

Connect an Android emulator, iOS simulator, or physical device before running.

## Packages

Only default Flutter packages are used:

- `flutter` (SDK)
- `cupertino_icons` ^1.0.8

No Firebase, Supabase, or third-party state management.

## Project Structure

```
lib/
  main.dart
  app.dart
  core/          # colors, strings, theme, validators, routes, app state
  data/          # models and sample data
  screens/       # all UI screens
  widgets/       # reusable components
```

## Demo Login

Use any valid email format and a password with at least 6 characters. Registration saves your name locally for the session.

## Note

This app uses local/sample data only. Confession checklist items are kept in memory for the session and are not persisted.
