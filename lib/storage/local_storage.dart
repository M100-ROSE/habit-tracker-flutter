import 'package:hive_flutter/hive_flutter.dart';

import '../models/habit.dart';

/// Persistência local dos hábitos usando Hive.
class LocalStorage {
  static const String boxName = 'habits';

  Box<dynamic>? _box;

  Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox<dynamic>(boxName);
  }

  Future<List<Habit>> getHabits() async {
    final box = _box;
    if (box == null) return [];
    return box.values
        .whereType<Map>()
        .map((m) => Habit.fromMap(Map<dynamic, dynamic>.from(m)))
        .toList();
  }

  Future<void> saveHabits(List<Habit> habits) async {
    final box = _box;
    if (box == null) return;
    await box.clear();
    for (final habit in habits) {
      await box.put(habit.id, habit.toMap());
    }
  }
}
