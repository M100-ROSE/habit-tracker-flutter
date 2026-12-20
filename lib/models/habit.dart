// Modelo de Hábito para o aplicativo habit tracker Flutter

class Habit {
  final int? id;
  final String name;
  final bool isCompleted;
  final DateTime createdAt;

  Habit({required this.name, required this.id, required this.isCompleted, required this.createdAt});

  Habit({String name, int? id, bool isCompleted, DateTime createdAt}) : this(id: id, name: name, isCompleted: isCompleted, createdAt: createdAt) {}
}
