/// Formatadores de texto em pt-BR, sem depender do pacote `intl`.
abstract final class Formatters {
  /// `310150` → `R$ 3.101,50`.
  static String currency(int cents) {
    final negative = cents < 0;
    final abs = cents.abs();
    final reais = (abs ~/ 100).toString();
    final centavos = (abs % 100).toString().padLeft(2, '0');

    final buffer = StringBuffer();
    for (var i = 0; i < reais.length; i++) {
      if (i > 0 && (reais.length - i) % 3 == 0) buffer.write('.');
      buffer.write(reais[i]);
    }
    return '${negative ? '-' : ''}R\$ $buffer,$centavos';
  }

  /// Tempo decorrido em texto curto: `agora`, `há 3 h`, `ontem`, `há 6 dias`.
  static String relativeTime(DateTime date, {DateTime? now}) {
    final reference = now ?? DateTime.now();
    final diff = reference.difference(date);

    if (diff.inMinutes < 1) return 'agora';
    if (diff.inHours < 1) return 'há ${diff.inMinutes} min';
    if (diff.inDays < 1) return 'há ${diff.inHours} h';
    if (diff.inDays == 1) return 'ontem';
    return 'há ${diff.inDays} dias';
  }

  /// `DateTime(2026, 6, 18)` → `18/06/2026`.
  static String date(DateTime date) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(date.day)}/${two(date.month)}/${date.year}';
  }

  /// Saudação de acordo com a hora do dia.
  static String greeting(DateTime time) {
    if (time.hour >= 5 && time.hour < 12) return 'Bom dia';
    if (time.hour >= 12 && time.hour < 18) return 'Boa tarde';
    return 'Boa noite';
  }

  /// Iniciais das duas primeiras palavras: `João Batista Silva` → `JB`.
  static String initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0]).join().toUpperCase();
  }
}
