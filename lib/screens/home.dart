import 'package:flutter/material.dart';
import 'package:habit_tracker_flutter/lib/models/habit.dart';
import 'package:habit_tracker_flutter/lib/storage/local_storage.dart';

class HomeScreen extends StatelessWidget {
  final LocalStorage storage = LocalStorage();

  HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final habits = storage.getHabits();

    return Scaffold(
      appBar: AppBar(title: Text('Meus Hábitos')),
      body: ListView.builder(
        itemCount: habits.length,
        itemBuilder: (context, index) {
          final habit = habits[index];
          return ListTile(
            title: Text(habit.name),
            trailing: Checkbox(
              value: habit.isCompleted,
              onChanged: (bool? value) {
                if (value != null) {
                  // Atualiza o hábito no storage
                  final indexToUpdate = storage.getHabits().indexWhere((h) => h.id == habit.id);
                  if (indexToUpdate >= 0) {
                    final updatedHabit = Habit(
                      id: habit.id,
                      name: habit.name,
                      isCompleted: value,
                      createdAt: habit.createdAt,
                    );
                    storage.removeHabit(habit.id.toString());
                    storage.addHabit(updatedHabit);
                  }
                }
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          final newHabit = Habit(
            name: 'Novo hábito',
            id: DateTime.now().millisecondsSinceEpoch,
            isCompleted: false,
            createdAt: DateTime.now(),
          );
          storage.addHabit(newHabit);
        },
      ),
    );
  }
}
