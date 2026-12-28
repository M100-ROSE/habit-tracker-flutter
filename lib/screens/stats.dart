import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/habit_provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HabitProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Estatísticas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  titulo: 'Nível',
                  valor: '${provider.nivel}',
                ),
              ),
              Expanded(
                child: _StatCard(
                  titulo: 'XP total',
                  valor: '${provider.totalXp}',
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  titulo: 'Conclusões',
                  valor: '${provider.totalConclusoes}',
                ),
              ),
              Expanded(
                child: _StatCard(
                  titulo: 'Melhor sequência',
                  valor: '${provider.melhorSequencia} dia(s)',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Conclusões dos últimos 7 dias',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _GraficoSemanal(provider: provider),
          const SizedBox(height: 20),
          Text(
            'Hábitos',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (provider.habits.isEmpty)
            const Text('Nenhum hábito cadastrado.')
          else
            for (final habit in provider.habits)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(habit.name),
                subtitle: Text(
                  '${habit.totalCompletions} conclusão(ões) • '
                  'sequência ${habit.streak} • ${habit.xp} XP',
                ),
              ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String titulo;
  final String valor;

  const _StatCard({required this.titulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(titulo, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 4),
            Text(
              valor,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _GraficoSemanal extends StatelessWidget {
  final HabitProvider provider;

  const _GraficoSemanal({required this.provider});

  @override
  Widget build(BuildContext context) {
    final dados = provider.conclusoesPorDia(dias: 7);
    final entradas = dados.entries.toList();
    final maior = entradas.fold<int>(
      0,
      (max, e) => e.value > max ? e.value : max,
    );
    final maxY = (maior < 1 ? 1 : maior).toDouble();

    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          minY: 0,
          maxY: maxY,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                interval: 1,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final i = value.toInt();
                  if (i < 0 || i >= entradas.length) {
                    return const SizedBox.shrink();
                  }
                  final dia = entradas[i].key;
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '${dia.day}/${dia.month}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                },
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < entradas.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: entradas[i].value.toDouble(),
                    width: 14,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
