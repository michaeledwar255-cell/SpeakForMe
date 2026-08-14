# SpeakForMe

> **Because every voice deserves to be heard.**

SpeakForMe is a free Flutter communication app designed to help people who cannot speak communicate their basic needs, feelings, and urgent requests through simple, clear, and easy-to-use buttons.

## ✨ Features

- 🗣️ Text-to-Speech for communication phrases
- ❤️ Basic needs category
- 😊 Feelings category
- 🚨 Emergency category
- 🧩 Additional needs category
- 🔊 Sound on/off setting
- 📳 Vibration on/off setting
- 💾 Settings are saved between sessions
- 🎨 Clean, accessible Material 3 interface
- ✨ Smooth card and page animations
- 📋 Long-press the developer email to copy it
- 🔗 GitHub link from the About screen
- 📱 Android launcher icon with adaptive icon support

## 📱 Screenshots

### App overview

![SpeakForMe Screenshots](docs/screenshots-gallery.jpg)

| Home | Basic Needs |
|---|---|
| ![Home](docs/screenshots/home.jpg) | ![Basic Needs](docs/screenshots/basic-needs.jpg) |

| Settings | About |
|---|---|
| ![Settings](docs/screenshots/settings.jpg) | ![About](docs/screenshots/about.jpg) |

| Splash |
|---|
| ![Splash](docs/screenshots/splash.jpg) |

## 🛠️ Built With

- **Flutter / Dart**
- **Material 3**
- `flutter_tts` — text-to-speech
- `shared_preferences` — persistent settings
- `flutter_animate` — animations
- `url_launcher` — external links
- `google_fonts` — typography
- `flutter_launcher_icons` — Android launcher icon generation

## 🚀 Getting Started

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio / Android SDK
- A connected Android device or emulator

### Installation

```bash
git clone https://github.com/michaeledwar255-cell/SpeakForMe.git
cd SpeakForMe/speak_for_me
flutter pub get
flutter run
```

## 📦 Build Release APK

```bash
flutter build apk --release
```

The generated APK will be available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 🧪 Quality Check

The project was checked with:

```bash
flutter analyze
```

Current result:

```text
No issues found!
```

## 📂 Project Structure

```text
speak_for_me/
├── android/
├── assets/
├── lib/
│   ├── app/
│   ├── core/
│   ├── features/
│   ├── services/
│   └── shared/
├── test/
├── pubspec.yaml
└── README.md
```

## 🎯 Project Goal

SpeakForMe was created around a simple idea: **communication should remain possible even when speaking is not.**

The interface focuses on large, clear buttons and short phrases so that a user can communicate a need quickly with minimal interaction.

## 👨‍💻 Developer

**Michael Edwar**

- Email: `michaeledwar255@gmail.com`
- GitHub: https://github.com/michaeledwar255-cell

## 📄 License

This project is currently maintained as a personal open-source project.
