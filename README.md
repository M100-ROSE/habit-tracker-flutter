# Habit Tracker — Flutter + Dart

Aplicativo de acompanhamento de hábitos com gamificação: criar hábitos, marcar conclusão do dia, ganhar XP, subir de nível, manter sequência (streak) de dias, ver detalhes/estatísticas e receber lembretes.

## Stack

- Flutter (Dart)
- Provider (estado)
- Hive (`hive_flutter`) para persistência local
- fl_chart para o gráfico de estatísticas
- flutter_local_notifications (+ timezone/flutter_timezone) para lembretes diários

## Estrutura

```
lib/
  main.dart
  models/
    habit.dart              # modelo, conclusão por dia, XP e streak
    user_profile.dart       # regras de nível e progresso de XP
  storage/
    local_storage.dart      # persistência com Hive
  services/
    notification_service.dart # lembretes diários
  providers/
    habit_provider.dart     # estado (Provider/ChangeNotifier)
  screens/
    home.dart               # lista de hábitos + card de nível
    habit_detail.dart       # detalhes, últimos 14 dias, editar/excluir, lembrete
    stats.dart              # estatísticas + gráfico semanal
  widgets/
    habit_card.dart
test/
  habit_test.dart           # testes de modelo/XP/streak/serialização
```

## Funcionalidades

- Adicionar hábito (nome), marcar/desmarcar conclusão do dia
- XP: 10 por conclusão; nível a cada 100 XP, com barra de progresso
- Sequência de dias consecutivos concluídos (streak), contando hoje ou ontem
- Tela de detalhes com últimos 14 dias, editar nome, excluir e agendar lembrete diário
- Tela de estatísticas com XP, nível, total de conclusões, melhor sequência e gráfico dos últimos 7 dias
- Persistência em Hive (box `habits`)
- Notificações locais diárias por hábito

## Como rodar

Requer o Flutter SDK instalado (com Android/iOS configurado):

```bash
flutter pub get
flutter run
```

## Testes

```bash
flutter test
```

## Observação

Este projeto foi escrito/atualizado neste ambiente, mas **não foi possível executar `flutter pub get`, `flutter test` ou o app aqui porque o Flutter/Dart não está instalado nesta máquina**. Rode os comandos acima em um ambiente com Flutter para validar.

## Licença

MIT
