import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/app.dart';
import 'package:kovenza_construction/features/cart/domain/cart_controller.dart';

/// Tamanho de um celular comum (em pixels lógicos).
const phoneSize = Size(430, 932);

/// Monta o app num viewport de celular.
Future<void> pumpApp(
  WidgetTester tester, {
  CartController? cart,
  Widget? home,
}) async {
  tester.view.physicalSize = phoneSize * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(KovenzaApp(cartController: cart, home: home));
  await tester.pumpAndSettle();
}
