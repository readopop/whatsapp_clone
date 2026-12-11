# WhatsApp Chat UI Clone

A Flutter UI recreation of the supplied WhatsApp chat screenshot.

## Project contents

- `lib/main.dart` — chat screen UI
- `pubspec.yaml` — Flutter package configuration
- `analysis_options.yaml` — Dart lint configuration
- `android/` — Android app and Gradle configuration

This repository targets **Android only**. No iOS project is included.

## Requirements

- Flutter SDK (stable)
- Android Studio / Android SDK
- An Android emulator or physical Android device

## Run

From the repository root:

```bash
flutter pub get
flutter run
```

If your local Flutter SDK requests missing Gradle wrapper files, generate the platform wrapper files with:

```bash
flutter create --platforms=android .
```

Then run `flutter pub get` and `flutter run`.

## Screenshot details recreated

- Contact name: **Baby Anty**
- Date pill: **16 July 2024**
- Weekday label: **Wednesday** (kept exactly as shown in the reference)
- Two end-to-end encryption notices
- Deleted-message bubble with time **1:59 pm**
- Dark chat header and bottom composer with green microphone button

This is a static UI replica. Chat, call, attachment, camera, and microphone actions are visual only.
