/// Regras de XP e níveis do usuário.
class UserProfile {
  static const int xpPorNivel = 100;

  /// Nível começa em 1.
  static int nivel(int xp) => (xp ~/ xpPorNivel) + 1;

  /// XP acumulado dentro do nível atual (0 a xpPorNivel - 1).
  static int xpNoNivel(int xp) => xp % xpPorNivel;

  /// Progresso do nível atual de 0.0 a 1.0.
  static double progressoNivel(int xp) => xpNoNivel(xp) / xpPorNivel;

  /// XP que falta para o próximo nível.
  static int xpFaltando(int xp) => xpPorNivel - xpNoNivel(xp);
}
