import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/core/constants/app_strings.dart';
import 'package:kovenza_construction/features/cart/domain/cart_controller.dart';
import 'package:kovenza_construction/features/cart/presentation/cart_page.dart';

import '../../../helpers/pump_app.dart';

void main() {
  late CartController cart;

  setUp(() => cart = CartController.demo());
  tearDown(() => cart.dispose());

  Future<void> pumpCart(WidgetTester tester) =>
      pumpApp(tester, cart: cart, home: const CartPage());

  testWidgets('mostra empresa, item e total', (tester) async {
    await pumpCart(tester);

    expect(find.text('MATCON CENTER'), findsOneWidget);
    expect(find.text('R\$ 8,90/m'), findsOneWidget);
    expect(find.text('R\$ 213,60'), findsNWidgets(2)); // linha + rodapé
  });

  testWidgets('botões + e − alteram a quantidade e o total', (tester) async {
    await pumpCart(tester);

    await tester.tap(find.byTooltip(AppStrings.increaseQuantity));
    await tester.pump();
    expect(cart.items.single.quantity, 25);
    expect(find.text('R\$ 222,50'), findsNWidgets(2));

    await tester.tap(find.byTooltip(AppStrings.decreaseQuantity));
    await tester.pump();
    expect(cart.items.single.quantity, 24);
  });

  testWidgets('digitar a quantidade atualiza o carrinho', (tester) async {
    await pumpCart(tester);

    await tester.enterText(find.byType(TextField), '10');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(cart.items.single.quantity, 10);
    expect(find.text('R\$ 89,00'), findsNWidgets(2));
  });

  testWidgets('esvaziar pede confirmação e mostra estado vazio', (
    tester,
  ) async {
    await pumpCart(tester);

    await tester.tap(find.byTooltip(AppStrings.clearCart));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.clear));
    await tester.pumpAndSettle();

    expect(cart.isEmpty, isTrue);
    expect(find.text(AppStrings.emptyCart), findsOneWidget);
    expect(find.text(AppStrings.continueLabel), findsNothing);
  });

  testWidgets('arrastar remove o item e "Desfazer" devolve', (tester) async {
    await pumpCart(tester);

    await tester.drag(find.byType(Dismissible), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(cart.isEmpty, isTrue);

    await tester.tap(find.text(AppStrings.undo));
    await tester.pumpAndSettle();
    expect(cart.itemCount, 1);
  });
}
