/// Política de novas tentativas para falhas transitórias (rede, Drive
/// indisponível): atraso que dobra a cada tentativa, com teto.
class DocumentSyncBackoff {
  static const Duration base = Duration(seconds: 30);
  static const Duration max = Duration(hours: 1);

  /// Depois deste número de tentativas a falha deixa de ser tratada como
  /// transitória e o documento fica em erro, aguardando ação do usuário.
  static const int maxAttempts = 6;

  /// Atraso antes da próxima tentativa, dado o número de tentativas já
  /// feitas ([attempt] começa em 1).
  static Duration delayFor(int attempt) {
    final safe = attempt < 1 ? 1 : attempt;
    final factor = 1 << (safe - 1 > 20 ? 20 : safe - 1);
    final delay = base * factor;
    return delay > max ? max : delay;
  }

  static bool shouldGiveUp(int attempt) => attempt >= maxAttempts;
}
