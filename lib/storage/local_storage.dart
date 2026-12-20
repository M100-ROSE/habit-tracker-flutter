// Local storage simples para o habit tracker (memória)
import '../models/habit.dart';

class LocalStorage {
  final List<Habit> _habits;

  LocalStorage([List<Habit>? initial]) : _habits = initial ?? [];

  void addHabit(Habit habit) {
    _habits.add(habit);
  }

  void removeHabit(String id) {
    _habits.removeWhere((h) => h.id.toString() == id);
  }

  void toggleHabit(String id) {
    for (var habit in _habits) {
      if (habit.id.toString() == id) {
        habit.isCompleted = !habit.isCompleted;
      }
    }
  }

  List<Habit> getHabits() => _habits;
}
