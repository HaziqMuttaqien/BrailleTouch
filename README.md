# BrailleTouch

### An Interactive Learning App for Visually Impaired Children

**BrailleTouch** is a mobile learning application developed using Flutter to help blind and visually impaired children learn Braille through interactive lessons, audio guidance, and haptic vibration feedback.

The application simulates the tactile experience of reading Braille using smartphone vibrations, providing an accessible and engaging way for users to recognize and understand Braille characters without requiring specialized Braille hardware.

## Features

- **Alphabet Learning** – Explore the 26 English alphabet characters and learn their corresponding Braille dot patterns.
- **Number Learning** – Learn Braille number representations through interactive learning modules.
- **Interactive Vibration Feedback** – Experience different vibration patterns that simulate Braille dot configurations.
- **Reading Braille Quiz** – Test your ability to recognize and interpret Braille characters through interactive questions.
- **Vibration Braille Quiz** – Identify Braille characters and words through vibration feedback.
- **Multiple Quiz Levels** – Progress through five difficulty levels in each quiz mode.
- **Audio Guidance** – Receive spoken instructions and audio feedback using Text-to-Speech (TTS).
- **Interactive Tutorial** – Learn how to navigate the application and understand its Braille learning features.
- **Customizable Settings** – Personalize the application with appearance modes, theme colours, and vibration preferences.

## Application Modules

| Module | Description |
|---|---|
| Dashboard | Main navigation to access application features. |
| Alphabet | Displays English alphabets with their corresponding Braille patterns. |
| Number | Introduces Braille number representations. |
| Quiz Challenge | Provides reading and vibration-based quiz activities. |
| Tutorial | Provides guidance on using BrailleTouch. |
| Settings | Allows users to customize appearance and vibration preferences. |

## Technology Stack

- **Framework:** Flutter
- **Programming Language:** Dart
- **Platform:** Android and iOS
- **Haptic Feedback:** Smartphone vibration functionality
- **Audio:** Text-to-Speech (TTS)

## Getting Started

Follow these instructions to run BrailleTouch on your local machine.

### Prerequisites

Make sure you have installed:

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Dart SDK](https://dart.dev/get-dart)
- [Android Studio](https://developer.android.com/studio) or Visual Studio Code
- An Android emulator or physical device

### Installation

**1. Clone the repository**

```bash
git clone <YOUR_REPOSITORY_URL>
```

**2. Navigate to the project directory**

```bash
cd braille_touch
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

## Project Structure

```text
braille_touch/
├── android/
├── ios/
├── assets/
│   └── images/
├── lib/
│   └── main.dart
├── test/
├── pubspec.yaml
└── README.md
```

*Note: The project structure above shows the main Flutter directories. Additional folders and Dart files may vary depending on the implementation.*

## Accessibility

BrailleTouch focuses on making Braille learning more accessible through:

- Tactile learning using smartphone vibration.
- Audio instructions and spoken feedback.
- Simple and intuitive navigation.
- Interactive learning activities designed for visually impaired users.

The application is intended to support independent learning as well as guided learning with assistance from parents or educators.

## Project Background

This project was developed as part of the Final Year Project for the **Bachelor of Computer Science (Graphics & Multimedia Technology) with Honours** at:

**Universiti Malaysia Pahang Al-Sultan Abdullah (UMPSA)**

- **Project Name:** BrailleTouch – An Interactive Learning App for Visually Impaired Children
- **Developer:** Haziq Muttaqien Bin Ruhaidi
- **Student ID:** CD21051
- **Supervisor:** Dr. Zafril Rizal Bin M Azmi

## License

This project was developed for academic and educational purposes.
