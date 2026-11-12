import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/core/constants/app_strings.dart';
import 'package:kovenza_construction/features/orders/presentation/orders_page.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('troca de aba filtra os pedidos', (tester) async {
    await pumpApp(tester, home: const Scaffold(body: OrdersPage()));

    expect(find.text('5'), findsOneWidget); // contador "Em andamento"
    expect(find.textContaining('PED-1011'), findsOneWidget);
    expect(find.textContaining('PED-1009'), findsNothing);

    await tester.tap(find.text(AppStrings.ordersRejected));
    await tester.pumpAndSettle();
    expect(find.textContaining('PED-1009'), findsOneWidget);
    expect(find.textContaining('PED-1011'), findsNothing);

    await tester.tap(find.text(AppStrings.ordersCompleted));
    await tester.pumpAndSettle();
    expect(find.textContaining('PED-1003'), findsOneWidget);
    expect(find.text('Entregue'), findsNWidgets(2));
  });
}
