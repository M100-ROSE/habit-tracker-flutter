import 'package:flutter_test/flutter_test.dart';
import 'package:habit_tracker_flutter/models/habit.dart';
import 'package:habit_tracker_flutter/models/user_profile.dart';

void main() {
  test('toggleOn adiciona e remove conclusão do dia', () {
    final h = Habit(id: '1', name: 'Ler', createdAt: DateTime(2026, 1, 1));
    final dia = DateTime(2026, 1, 10, 15, 30);
    h.toggleOn(dia);
    expect(h.isCompletedOn(DateTime(2026, 1, 10)), isTrue);
    expect(h.totalCompletions, 1);

    h.toggleOn(DateTime(2026, 1, 10, 8));
    expect(h.isCompletedOn(DateTime(2026, 1, 10)), isFalse);
    expect(h.totalCompletions, 0);
  });

  test('streakOn conta dias consecutivos', () {
    final ref = DateTime(2026, 1, 10);
    final h = Habit(
      id: '1',
      name: 'Ler',
      createdAt: DateTime(2026, 1, 1),
      completedDates: [
        DateTime(2026, 1, 10),
        DateTime(2026, 1, 9),
        DateTime(2026, 1, 8),
        DateTime(2026, 1, 6),
      ],
    );
    expect(h.streakOn(ref), 3);
  });

  test('streakOn usa ontem quando hoje ainda não foi concluído', () {
    final ref = DateTime(2026, 1, 10);
    final h = Habit(
      id: '1',
      name: 'Ler',
      createdAt: DateTime(2026, 1, 1),
      completedDates: [DateTime(2026, 1, 9), DateTime(2026, 1, 8)],
    );
    expect(h.streakOn(ref), 2);
  });

  test('streakOn zera sem dias consecutivos', () {
    final ref = DateTime(2026, 1, 10);
    final h = Habit(
      id: '1',
      name: 'Ler',
      createdAt: DateTime(2026, 1, 1),
      completedDates: [DateTime(2026, 1, 5)],
    );
    expect(h.streakOn(ref), 0);
  });

  test('xp é baseado nas conclusões', () {
    final h = Habit(
      id: '1',
      name: 'Ler',
      createdAt: DateTime(2026, 1, 1),
      completedDates: [DateTime(2026, 1, 1), DateTime(2026, 1, 2)],
    );
    expect(h.xp, 20);
  });

  test('níveis e progresso de XP', () {
    expect(UserProfile.nivel(0), 1);
    expect(UserProfile.nivel(99), 1);
    expect(UserProfile.nivel(100), 2);
    expect(UserProfile.progressoNivel(150), 0.5);
    expect(UserProfile.xpFaltando(150), 50);
  });

  test('toMap/fromMap preserva os dados', () {
    final h = Habit(
      id: '1',
      name: 'Ler',
      createdAt: DateTime(2026, 1, 1),
      completedDates: [DateTime(2026, 1, 2)],
    );
    final copia = Habit.fromMap(h.toMap());
    expect(copia.id, '1');
    expect(copia.name, 'Ler');
    expect(copia.completedDates.length, 1);
    expect(copia.isCompletedOn(DateTime(2026, 1, 2)), isTrue);
  });
}
