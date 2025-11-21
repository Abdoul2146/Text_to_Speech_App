# Text-to-Speech Converter App

A simple, modern Flutter app that converts typed text into speech.

---

## Features

- Type or paste text and convert it to speech
- Play and Stop speech
- Choose speech rate
- Select TTS Accent: English (US) or English (Nigeria)
- Dark mode toggle (persistent)
- Clean, responsive UI
- State management with Riverpod
- Organized, scalable folder structure

---

## Tech Stack

- **Flutter** (Dart)
- **flutter_tts** (Text-to-Speech)
- **flutter_riverpod** (State management)
- **go_router** (Navigation)
- **shared_preferences** (Persistent settings)
- **Material Design 3** UI

---

## Folder Structure

```
lib/
	main.dart
	screens/
		home_screen.dart
		settings_screen.dart
	services/
		tts_service.dart
	providers/
		theme_provider.dart
		settings_provider.dart
		tts_provider.dart
		language_provider.dart
pubspec.yaml
README.md
```

---

## Installation & Setup

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Android Studio or VS Code
- An Android device or emulator

### Steps

1. **Clone the repository:**
	 ```sh
	 git clone <your-github-repo-link>
	 cd tts_app
	 ```

2. **Install dependencies:**
	 ```sh
	 flutter pub get
	 ```

3. **Run the app:**
	 - Connect your Android device or start an emulator.
	 - Run:
		 ```sh
		 flutter run
		 ```

4. **Build APK:**
	 ```sh
	 flutter build apk --release
	 ```
	 - The APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.

---

## Usage

- Enter or paste text in the main screen.
- Tap **Play** to hear the text spoken aloud.
- Tap **Stop** to stop speech.
- Tap the **settings icon** to:
	- Change speech rate
	- Switch between English (US) and English (Nigeria)
	- Toggle dark mode

---