class Habit {
  static const int xpPorConclusao = 10;

  final String id;
  String name;
  final DateTime createdAt;
  final List<DateTime> completedDates;

  Habit({
    required this.id,
    required this.name,
    required this.createdAt,
    List<DateTime>? completedDates,
  }) : completedDates = completedDates ?? [];

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  bool isCompletedOn(DateTime date) {
    final target = _dateOnly(date);
    return completedDates.any((d) => _dateOnly(d) == target);
  }

  bool get isCompletedToday => isCompletedOn(DateTime.now());

  void toggleOn(DateTime date) {
    final target = _dateOnly(date);
    final index =
        completedDates.indexWhere((d) => _dateOnly(d) == target);
    if (index >= 0) {
      completedDates.removeAt(index);
    } else {
      completedDates.add(target);
    }
  }

  int get totalCompletions => completedDates.length;

  int get xp => totalCompletions * xpPorConclusao;

  /// Sequência de dias consecutivos concluídos terminando hoje (ou ontem).
  int streakOn(DateTime reference) {
    if (completedDates.isEmpty) return 0;
    final today = _dateOnly(reference);
    final unique = completedDates.map(_dateOnly).toSet();
    var cursor = unique.contains(today)
        ? today
        : today.subtract(const Duration(days: 1));
    if (!unique.contains(cursor)) return 0;

    var count = 0;
    while (unique.contains(cursor)) {
      count++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return count;
  }

  int get streak => streakOn(DateTime.now());

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'createdAt': createdAt.toIso8601String(),
        'completedDates': completedDates
            .map((d) => _dateOnly(d).toIso8601String())
            .toList(),
      };

  factory Habit.fromMap(Map<dynamic, dynamic> map) => Habit(
        id: map['id'] as String,
        name: map['name'] as String,
        createdAt: DateTime.parse(map['createdAt'] as String),
        completedDates:
            (map['completedDates'] as List<dynamic>? ?? const [])
                .map((e) => DateTime.parse(e as String))
                .toList(),
      );

  Habit copyWith({String? name}) => Habit(
        id: id,
        name: name ?? this.name,
        createdAt: createdAt,
        completedDates: List<DateTime>.from(completedDates),
      );
}
