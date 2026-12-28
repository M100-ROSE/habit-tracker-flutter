import 'package:flutter/material.dart';

import '../models/habit.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onToggle;
  final VoidCallback? onTap;

  const HabitCard({
    super.key,
    required this.habit,
    required this.onToggle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final concluido = habit.isCompletedToday;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        onTap: onTap,
        leading: Checkbox(
          value: concluido,
          onChanged: (_) => onToggle(),
        ),
        title: Text(
          habit.name,
          style: TextStyle(
            decoration: concluido ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          'Sequência: ${habit.streak} dia(s) • ${habit.xp} XP',
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
