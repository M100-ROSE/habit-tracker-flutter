# Habit Tracker — Flutter + Dart

Gamified habit tracker for Android/iOS. Users create daily habits, mark completion, earn XP, level up, and keep streak counters.

## Stack
- Flutter (Dart)
- Hive local storage (habits, completions, user profile)
- Provider state management
- fl_chart (streak chart)
- flutter_local_notifications (reminders)

## Structure
```
lib/
├── models/
│   ├── habit.dart
│   ├── user.dart
│   └── achievement.dart
├── storage/
│   └── local_storage.dart
├── screens/
│   ├── home.dart
│   ├── habit_detail.dart
│   └── stats.dart
└── widgets/
    └── habit_card.dart
```

## Como rodar
```bash
flutter pub get
flutter run
```

## Licença
MIT