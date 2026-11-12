import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/core/constants/app_strings.dart';
import 'package:kovenza_construction/features/account/presentation/account_page.dart';
import 'package:kovenza_construction/features/cart/domain/cart_controller.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('desligar "Responsável pela Obra" esconde o selo e os menus', (
    tester,
  ) async {
    await pumpApp(tester, home: const Scaffold(body: AccountPage()));

    expect(find.text('Habilitada em 18/06/2026'), findsOneWidget);
    expect(find.text(AppStrings.roleSiteManager), findsNWidgets(2));
    expect(find.text(AppStrings.materialRequests), findsOneWidget);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.disabled), findsOneWidget);
    expect(find.text(AppStrings.roleSiteManager), findsOneWidget);
    expect(find.text(AppStrings.materialRequests), findsNothing);
  });

  testWidgets('"Restaurar dados demo" restaura o carrinho', (tester) async {
    final cart = CartController.demo()..clear();
    addTearDown(cart.dispose);
    await pumpApp(
      tester,
      cart: cart,
      home: const Scaffold(body: AccountPage()),
    );

    await tester.scrollUntilVisible(find.text(AppStrings.restoreDemoData), 200);
    await tester.tap(find.text(AppStrings.restoreDemoData));
    await tester.pump();

    expect(cart.itemCount, 1);
    expect(find.text(AppStrings.demoDataRestored), findsOneWidget);
  });
}
