import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/core/utils/formatters.dart';

void main() {
  group('Formatters.currency', () {
    test('formata centavos em reais com separadores pt-BR', () {
      expect(Formatters.currency(0), 'R\$ 0,00');
      expect(Formatters.currency(890), 'R\$ 8,90');
      expect(Formatters.currency(26500), 'R\$ 265,00');
      expect(Formatters.currency(310150), 'R\$ 3.101,50');
      expect(Formatters.currency(123456789), 'R\$ 1.234.567,89');
      expect(Formatters.currency(-4220), '-R\$ 42,20');
    });
  });

  group('Formatters.relativeTime', () {
    final now = DateTime(2026, 11, 11, 20);

    test('usa a unidade adequada', () {
      expect(Formatters.relativeTime(now, now: now), 'agora');
      expect(
        Formatters.relativeTime(
          now.subtract(const Duration(minutes: 5)),
          now: now,
        ),
        'há 5 min',
      );
      expect(
        Formatters.relativeTime(
          now.subtract(const Duration(hours: 3)),
          now: now,
        ),
        'há 3 h',
      );
      expect(
        Formatters.relativeTime(
          now.subtract(const Duration(days: 1)),
          now: now,
        ),
        'ontem',
      );
      expect(
        Formatters.relativeTime(
          now.subtract(const Duration(days: 6)),
          now: now,
        ),
        'há 6 dias',
      );
    });
  });

  test('Formatters.date', () {
    expect(Formatters.date(DateTime(2026, 6, 18)), '18/06/2026');
  });

  test('Formatters.greeting', () {
    expect(Formatters.greeting(DateTime(2026, 1, 1, 8)), 'Bom dia');
    expect(Formatters.greeting(DateTime(2026, 1, 1, 14)), 'Boa tarde');
    expect(Formatters.greeting(DateTime(2026, 1, 1, 19)), 'Boa noite');
    expect(Formatters.greeting(DateTime(2026, 1, 1, 2)), 'Boa noite');
  });

  test('Formatters.initials', () {
    expect(Formatters.initials('Rafael Moreira'), 'RM');
    expect(Formatters.initials('João Batista Silva'), 'JB');
    expect(Formatters.initials('André'), 'A');
    expect(Formatters.initials('  '), '');
  });
}
