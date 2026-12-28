import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/habit_provider.dart';
import '../widgets/habit_card.dart';
import 'habit_detail.dart';
import 'stats.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _novoHabito(BuildContext context) async {
    final controller = TextEditingController();
    final nome = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Novo hábito'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nome do hábito'),
          onSubmitted: (value) => Navigator.pop(ctx, value),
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
    if (nome != null && nome.trim().isNotEmpty && context.mounted) {
      await context.read<HabitProvider>().addHabit(nome);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HabitProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Hábitos'),
        actions: [
          IconButton(
            tooltip: 'Estatísticas',
            icon: const Icon(Icons.bar_chart),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const StatsScreen()),
            ),
          ),
        ],
      ),
      body: provider.carregando
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _NivelCard(provider: provider),
                Expanded(
                  child: provider.habits.isEmpty
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: Text(
                              'Nenhum hábito ainda. Toque em + para criar o primeiro.',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(bottom: 80),
                          itemCount: provider.habits.length,
                          itemBuilder: (context, index) {
                            final habit = provider.habits[index];
                            return HabitCard(
                              habit: habit,
                              onToggle: () =>
                                  context.read<HabitProvider>().toggleHabit(habit.id),
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      HabitDetailScreen(habitId: habit.id),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Adicionar hábito',
        onPressed: () => _novoHabito(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _NivelCard extends StatelessWidget {
  final HabitProvider provider;

  const _NivelCard({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Nível ${provider.nivel}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text('${provider.totalXp} XP'),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: provider.progressoNivel),
            const SizedBox(height: 8),
            Text(
              'Faltam ${provider.xpFaltando} XP para o próximo nível • '
              'Melhor sequência: ${provider.melhorSequencia} dia(s)',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
