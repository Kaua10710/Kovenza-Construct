import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/core/constants/app_strings.dart';

import 'helpers/pump_app.dart';

void main() {
  testWidgets('app abre na Início e navega pelas abas', (tester) async {
    await pumpApp(tester);

    expect(find.text('Rafael'), findsOneWidget);
    expect(find.text(AppStrings.searchHint), findsOneWidget);

    await tester.tap(find.text(AppStrings.tabOrders));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ordersInProgress), findsOneWidget);

    await tester.tap(find.text(AppStrings.tabAccount));
    await tester.pumpAndSettle();
    expect(find.text('Rafael Moreira'), findsOneWidget);

    await tester.tap(find.text(AppStrings.tabProjects));
    await tester.pumpAndSettle();
    expect(find.text('Residencial Jardim das Acácias'), findsWidgets);

    await tester.tap(find.text(AppStrings.tabCatalog));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.comingSoonMessage), findsOneWidget);
  });

  testWidgets('busca da Início leva ao Catálogo', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text(AppStrings.searchHint));
    await tester.pumpAndSettle();

    final nav = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(nav.selectedIndex, 2);
  });
}
