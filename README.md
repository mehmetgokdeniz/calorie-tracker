# KaloriAI

**[English](./README.md)** · **[Türkçe](./README.tr.md)**

A calorie, meal, and water tracking app built with Flutter.

## Features

- Daily calorie and macronutrient tracking
- Meal logging and history view
- AI-powered meal analysis
- Gemini and Groq API support
- Hourly water-intake reminder notifications
- Persistent daily streak tracking
- Android and iOS app icons

## Setup

```bash
flutter pub get
flutter run
```

To use AI features, enter your Gemini or Groq API key in the app's **Settings** screen. API keys are not bundled in the source code for security reasons.

## Android APK

To build a release APK:

```bash
flutter build apk --release
```

Output path:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Notifications

The app requests notification permission on first launch. Once granted, it sends an hourly reminder to drink water.

## License

This project is intended for personal and educational use.
