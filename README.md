# Exam Schedule

Flutter application for viewing an exam schedule (Lab 1).

## Features

- List of exams sorted by date and time
- Each exam is shown in a card with the subject, date, time and rooms
- Past and upcoming exams are shown in different colors
- Total number of exams at the bottom of the screen
- Details screen with the full date, time and all rooms
- Countdown to the exam in the format "X дена, Y часа", or how long ago a past exam took place

## Screenshots

<p>
  <img src="screenshots/01_exam_list_top.png" width="220">
  <img src="screenshots/02_exam_list_scrolled.png" width="220">
  <img src="screenshots/03_details_upcoming.png" width="220">
  <img src="screenshots/04_details_past.png" width="220">
  <img src="screenshots/05_details_multiple_rooms.png" width="220">
</p>

## Project structure

```
lib/
├── main.dart
├── models/
│   └── exam.dart
├── data/
│   └── exam_data.dart
├── screens/
│   ├── exam_list_screen.dart
│   └── exam_details_screen.dart
├── widgets/
│   ├── exam_card.dart
│   ├── exam_count_badge.dart
│   └── exam_status_chip.dart
├── theme/
│   └── app_colors.dart
└── utils/
    └── date_formatter.dart
```

## Running the app

Requires Flutter 3.50 or newer and an Android emulator or device.

```
flutter pub get
flutter run
```

## Tests

```
flutter test
```
