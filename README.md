# FitLoad

**FitLoad** is a Flutter mobile application for tracking sports training sessions and monitoring weekly training load.

## Project Overview

FitLoad helps users record their workouts and understand how much training they complete during the week. Each session is recorded with a sport, duration, and effort level. The app calculates the training load using:

**Training Load = Duration × Effort**

The weekly summary helps users review their training activity and the recovery advice screen provides guidance based on their recorded load.

## Features

- Record a training session
- Select the sport and enter the session duration
- Rate the effort level from 1 to 10
- Calculate training load for each session
- View weekly training information and totals
- Review recovery advice
- Configure app settings

## Screens

- **Dashboard** — overview of training activity
- **Log Session** — enter a new workout
- **Weekly Summary** — review weekly sessions, minutes, and training load
- **Recovery Advice** — view recovery guidance
- **Settings** — manage app settings

## Built With

- Flutter
- Dart
- Material Design widgets

## Getting Started

### Requirements

- Flutter SDK installed
- Visual Studio Code
- Flutter and Dart extensions for VS Code
- Google Chrome (to run the web version)

### Run the Project in VS Code

1. Extract the project ZIP.
2. Open the project folder in Visual Studio Code.
3. Open the VS Code terminal.
4. Get the project dependencies:

   ```bash
   flutter pub get
   ```

5. Enable Flutter web support if needed:

   ```bash
   flutter config --enable-web
   ```

6. Check the available devices:

   ```bash
   flutter devices
   ```

7. Run the app in Chrome:

   ```bash
   flutter run -d chrome
   ```

You can also run the app on a configured Android device using Flutter's supported device setup.

## Data Storage

The app currently keeps session data in memory. Recorded sessions may be cleared when the application is restarted. A database or cloud backend is not included in this version.

## Academic Project

- **Course:** CSCI410 – Mobile Application
- **University:** Lebanese International University (LIU)
- **Instructor:** Dr. Fadi Yamout

## Contributors

- Jihad Mohamad Khalaf
- Michel Samaha

## Repository

GitHub:https://github.com/jihad-khalaf/FitLoad
GitHub:https://github.com/12231968-arch/FitLoad.git
