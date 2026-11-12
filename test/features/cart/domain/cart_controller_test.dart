import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/features/cart/domain/cart_controller.dart';
import 'package:kovenza_construction/features/catalog/data/product.dart';

const _cimento = Product(
  id: 'cimento',
  name: 'Cimento CP II 50 kg',
  supplierName: 'Casa Forte Distribuidora',
  unitPriceCents: 3990,
  unit: 'sc',
  category: ProductCategory.structural,
);

void main() {
  test('carrinho demo começa com o rodapé (24 m × R\$ 8,90)', () {
    final cart = CartController.demo();
    expect(cart.itemCount, 1);
    expect(cart.totalCents, 21360);
  });

  test('add soma quantidade quando o produto já existe', () {
    final cart = CartController()
      ..add(_cimento, quantity: 2)
      ..add(_cimento, quantity: 3);
    expect(cart.itemCount, 1);
    expect(cart.items.single.quantity, 5);
    expect(cart.totalCents, 5 * 3990);
  });

  test('quantidade fica entre o mínimo e o máximo', () {
    final cart = CartController()..add(_cimento);
    cart.decrement(_cimento.id);
    expect(cart.items.single.quantity, CartController.minQuantity);

    cart.setQuantity(_cimento.id, 100000);
    expect(cart.items.single.quantity, CartController.maxQuantity);
  });

  test('agrupa itens por empresa', () {
    final cart = CartController.demo()..add(_cimento);
    expect(cart.itemsBySupplier.keys, [
      'MatCon Center',
      'Casa Forte Distribuidora',
    ]);
  });

  test('remove e restaura na mesma posição', () {
    final cart = CartController.demo()..add(_cimento);
    final removed = cart.remove(demoCartItems.first.product.id)!;
    expect(cart.itemCount, 1);

    cart.restore(removed.item, removed.index);
    expect(cart.items.first.product.id, demoCartItems.first.product.id);
  });

  test('reset volta ao estado inicial e notifica', () {
    final cart = CartController.demo();
    var notifications = 0;
    cart.addListener(() => notifications++);

    cart.clear();
    expect(cart.isEmpty, isTrue);

    cart.reset();
    expect(cart.itemCount, 1);
    expect(notifications, 2);
  });
}
