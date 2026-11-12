import 'package:flutter/widgets.dart';

import '../domain/cart_controller.dart';

/// Disponibiliza o [CartController] para a árvore de widgets e
/// reconstrói quem depende dele quando o carrinho muda.
class CartScope extends InheritedNotifier<CartController> {
  const CartScope({
    super.key,
    required CartController controller,
    required super.child,
  }) : super(notifier: controller);

  static CartController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope não encontrado na árvore.');
    return scope!.notifier!;
  }

  /// Acesso sem registrar dependência (para callbacks).
  static CartController read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope não encontrado na árvore.');
    return scope!.notifier!;
  }
}
