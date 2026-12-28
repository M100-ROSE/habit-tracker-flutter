import 'package:flutter/foundation.dart';

import '../models/habit.dart';
import '../models/user_profile.dart';
import '../services/notification_service.dart';
import '../storage/local_storage.dart';

class HabitProvider extends ChangeNotifier {
  HabitProvider(this._storage, this._notifications);

  final LocalStorage _storage;
  final NotificationService _notifications;

  List<Habit> _habits = [];
  bool _carregando = true;

  List<Habit> get habits => List.unmodifiable(_habits);
  bool get carregando => _carregando;

  int get totalXp => _habits.fold(0, (total, h) => total + h.xp);
  int get nivel => UserProfile.nivel(totalXp);
  double get progressoNivel => UserProfile.progressoNivel(totalXp);
  int get xpFaltando => UserProfile.xpFaltando(totalXp);
  int get totalConclusoes =>
      _habits.fold(0, (total, h) => total + h.totalCompletions);

  int get melhorSequencia {
    if (_habits.isEmpty) return 0;
    return _habits.map((h) => h.streak).reduce((a, b) => a > b ? a : b);
  }

  Habit? porId(String id) {
    for (final h in _habits) {
      if (h.id == id) return h;
    }
    return null;
  }

  /// Quantas conclusões (todos os hábitos) em cada um dos últimos [dias].
  Map<DateTime, int> conclusoesPorDia({int dias = 7}) {
    final hoje = DateTime.now();
    final resultado = <DateTime, int>{};
    for (var i = dias - 1; i >= 0; i--) {
      final dia = DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(Duration(days: i));
      var count = 0;
      for (final h in _habits) {
        if (h.isCompletedOn(dia)) count++;
      }
      resultado[dia] = count;
    }
    return resultado;
  }

  Future<void> load() async {
    _habits = await _storage.getHabits();
    _carregando = false;
    notifyListeners();
  }

  Future<void> addHabit(String name) async {
    final nome = name.trim();
    if (nome.isEmpty) return;
    final habit = Habit(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: nome,
      createdAt: DateTime.now(),
    );
    _habits.add(habit);
    await _persist();
  }

  Future<void> renameHabit(String id, String newName) async {
    final nome = newName.trim();
    if (nome.isEmpty) return;
    final habit = porId(id);
    if (habit == null) return;
    habit.name = nome;
    await _persist();
  }

  Future<void> toggleHabit(String id, {DateTime? date}) async {
    final habit = porId(id);
    if (habit == null) return;
    habit.toggleOn(date ?? DateTime.now());
    await _persist();
  }

  Future<void> deleteHabit(String id) async {
    _habits.removeWhere((h) => h.id == id);
    await _notifications.cancel(id.hashCode);
    await _persist();
  }

  Future<void> setReminder(String id, int hour, int minute) async {
    final habit = porId(id);
    if (habit == null) return;
    await _notifications.scheduleDailyReminder(
      id: habit.id.hashCode,
      title: 'Hora de: ${habit.name}',
      body: 'Não esqueça de concluir seu hábito hoje!',
      hour: hour,
      minute: minute,
    );
  }

  Future<void> _persist() async {
    await _storage.saveHabits(_habits);
    notifyListeners();
  }
}
