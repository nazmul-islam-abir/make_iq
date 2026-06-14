# Make Iq

Make Iq is a Flutter quiz app designed for learning, practice, and skill testing across different quiz categories. The goal is to support all types of quizzes over time. Right now, the app includes Flutter quizzes and CP quizzes, with multiple quiz modes, instant answer feedback, explanations, demo code snippets, score tracking, profile statistics, leaderboard views, and settings.

## Highlights

- Quiz platform built to support many quiz categories
- Flutter quiz modes: Easy, Medium, Hard, and Expert
- CP quiz mode for competitive programming practice
- Multiple-choice quiz flow with progress tracking
- Correct and wrong answer feedback
- Explanations with demo code examples
- Result and leaderboard screens
- Profile statistics including quizzes taken, score, average percentage, and streak
- Settings screen for appearance, notifications, sound, language, and support options

## App Preview

Auto-changing preview of the Make Iq app screens.

<p align="center">
  <img src="assets/screenshot-slider.gif" alt="Auto sliding preview of Make Iq app screenshots" width="260">
</p>

## Screenshots

All screenshots are stored in the `assets` folder. Original screenshot size: minimum `1169 x 2531 px`.

<table>
  <tr>
    <td align="center">
      <strong>01. Welcome / Start Quiz</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/1.png" alt="Welcome and start quiz screen" width="240">
    </td>
    <td align="center">
      <strong>02. Quiz Mode Selection</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/2.png" alt="Flutter quiz mode selection screen" width="240">
    </td>
    <td align="center">
      <strong>03. Easy Quiz Question</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/3.png" alt="Easy Flutter quiz question screen" width="240">
    </td>
  </tr>
  <tr>
    <td align="center">
      <strong>04. Medium Quiz Question</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/4.png" alt="Medium Flutter quiz question screen" width="240">
    </td>
    <td align="center">
      <strong>05. Hard Quiz Question</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/5.png" alt="Hard Flutter quiz question screen" width="240">
    </td>
    <td align="center">
      <strong>06. Answer Feedback</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/6.png" alt="Quiz answer feedback with explanation and demo code" width="240">
    </td>
  </tr>
  <tr>
    <td align="center">
      <strong>07. Medium Answer Explanation</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/7.png" alt="Correct answer explanation with demo code" width="240">
    </td>
    <td align="center">
      <strong>08. Quiz Result Summary</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/8.png" alt="Quiz result summary and leaderboard card" width="240">
    </td>
    <td align="center">
      <strong>09. Profile Statistics</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/9.png" alt="Profile screen with user statistics" width="240">
    </td>
  </tr>
  <tr>
    <td align="center">
      <strong>10. Settings</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/10.png" alt="Settings screen with toggles and support links" width="240">
    </td>
    <td align="center">
      <strong>11. Leaderboard</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/11.png" alt="Leaderboard ranking screen" width="240">
    </td>
    <td align="center">
      <strong>12. CP Quiz Question</strong><br>
      <sub>Size: 1169 x 2531 px</sub><br><br>
      <img src="assets/12.png" alt="CP quiz question screen" width="240">
    </td>
  </tr>
</table>

## Tech Stack

- Flutter
- Dart
- Material Design

## Getting Started

### Prerequisites

Install Flutter and make sure your environment is ready:

```bash
flutter doctor
```

### Installation

Clone the repository:

```bash
git clone https://github.com/nazmul-islam-abir/make_iq
cd flutter_iq
```

Install dependencies:

```bash
flutter pub get
```

Run the app:

```bash
flutter run
```

## Project Structure

```text
lib/
  main.dart
  Screens/
    splash_screen.dart
    list.dart
    leaderboard.dart
    profile.dart
    result_screen.dart
    settings_page.dart
    cp_quiz_screens/
    flutter_quiz_screens/
assets/
  1.png ... 12.png
  screenshot-slider.gif
  icon.png
  splash.png
  splash1.png
```

## Assets

The app uses local image assets from the `assets/` directory. They are registered in `pubspec.yaml` with:

```yaml
flutter:
  assets:
    - assets/
```

## Author

Built with Flutter by `your-name`.

## License

This project is available for learning and portfolio use. Add your preferred license before publishing.
