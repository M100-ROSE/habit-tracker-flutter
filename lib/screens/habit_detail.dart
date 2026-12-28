import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/habit.dart';
import '../providers/habit_provider.dart';

class HabitDetailScreen extends StatelessWidget {
  final String habitId;

  const HabitDetailScreen({super.key, required this.habitId});

  Future<void> _editarNome(BuildContext context, Habit habit) async {
    final controller = TextEditingController(text: habit.name);
    final novo = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Editar nome'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nome do hábito'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    if (novo != null && novo.trim().isNotEmpty && context.mounted) {
      await context.read<HabitProvider>().renameHabit(habit.id, novo);
    }
  }

  Future<void> _agendarLembrete(BuildContext context, Habit habit) async {
    final horario = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 20, minute: 0),
    );
    if (horario == null || !context.mounted) return;
    await context.read<HabitProvider>().setReminder(
          habit.id,
          horario.hour,
          horario.minute,
        );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Lembrete diário às ${horario.hour.toString().padLeft(2, '0')}:'
          '${horario.minute.toString().padLeft(2, '0')}',
        ),
      ),
    );
  }

  Future<void> _excluir(BuildContext context, Habit habit) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Excluir hábito'),
        content: Text('Tem certeza que deseja excluir "${habit.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (confirmar == true && context.mounted) {
      await context.read<HabitProvider>().deleteHabit(habit.id);
      if (context.mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HabitProvider>();
    final habit = provider.porId(habitId);

    if (habit == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalhes')),
        body: const Center(child: Text('Hábito não encontrado.')),
      );
    }

    final hoje = DateTime.now();
    final ultimos14 = List.generate(
      14,
      (i) => DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(Duration(days: 13 - i)),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(habit.name),
        actions: [
          IconButton(
            tooltip: 'Editar nome',
            icon: const Icon(Icons.edit),
            onPressed: () => _editarNome(context, habit),
          ),
          IconButton(
            tooltip: 'Excluir',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _excluir(context, habit),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sequência atual: ${habit.streak} dia(s)'),
                  const SizedBox(height: 4),
                  Text('Total de conclusões: ${habit.totalCompletions}'),
                  const SizedBox(height: 4),
                  Text('XP do hábito: ${habit.xp}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () =>
                context.read<HabitProvider>().toggleHabit(habit.id),
            icon: Icon(
              habit.isCompletedToday ? Icons.close : Icons.check,
            ),
            label: Text(
              habit.isCompletedToday
                  ? 'Desmarcar hoje'
                  : 'Marcar como concluído hoje',
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _agendarLembrete(context, habit),
            icon: const Icon(Icons.notifications_active),
            label: const Text('Agendar lembrete diário'),
          ),
          const SizedBox(height: 20),
          Text(
            'Últimos 14 dias',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final dia in ultimos14)
                Tooltip(
                  message: '${dia.day}/${dia.month}',
                  child: CircleAvatar(
                    radius: 18,
                    backgroundColor: habit.isCompletedOn(dia)
                        ? Colors.indigo
                        : Colors.grey.shade300,
                    child: Icon(
                      habit.isCompletedOn(dia) ? Icons.check : Icons.remove,
                      size: 18,
                      color: habit.isCompletedOn(dia)
                          ? Colors.white
                          : Colors.black54,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
