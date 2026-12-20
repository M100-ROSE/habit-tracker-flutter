import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;

  const HabitCard({Key? key, required this.habit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(habit.name),
        subtitle: Text(habit.isCompleted ? 'Concluído' : 'Pendente'),
        trailing: Checkbox(
          value: habit.isCompleted,
          onChanged: (bool? value) {},
        ),
      ),
    );
  }
}
