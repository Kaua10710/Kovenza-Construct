import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/core/constants/app_strings.dart';
import 'package:kovenza_construction/features/home/presentation/home_page.dart';

import '../../../helpers/pump_app.dart';

void main() {
  Future<void> pumpHome(WidgetTester tester) => pumpApp(
    tester,
    home: Scaffold(body: HomePage(now: DateTime(2026, 11, 11, 20))),
  );

  testWidgets('mostra saudação e indicadores do resumo', (tester) async {
    await pumpHome(tester);

    expect(find.text('Boa noite'), findsOneWidget);
    expect(find.text('Rafael'), findsOneWidget);
    expect(find.text(AppStrings.statActiveProjects), findsOneWidget);
    expect(find.text(AppStrings.statPaidThisMonth), findsOneWidget);
    expect(find.text('R\$ 426,20'), findsOneWidget);
  });

  testWidgets('lista solicitações pendentes, obras, pedidos e notificações', (
    tester,
  ) async {
    await pumpHome(tester);
    final list = find.byType(Scrollable).first;

    expect(find.textContaining('SOL-0001'), findsOneWidget);
    expect(find.text('Aguardando análise'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Residencial Jardim das Acácias'),
      200,
      scrollable: list,
    );
    expect(find.text(AppStrings.pendingCount(3)), findsOneWidget);

    await tester.scrollUntilVisible(
      find.textContaining('PED-1011'),
      200,
      scrollable: list,
    );

    await tester.scrollUntilVisible(
      find.text('Pedido recusado pela empresa'),
      200,
      scrollable: list,
    );
  });

  testWidgets('"Ver todas" abre a lista de solicitações', (tester) async {
    await pumpHome(tester);

    await tester.tap(find.text(AppStrings.seeAll));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.materialRequests), findsOneWidget);
    expect(find.textContaining('SOL-0003'), findsOneWidget);
  });
}
