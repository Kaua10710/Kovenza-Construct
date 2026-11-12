import 'package:flutter/foundation.dart';

import '../../catalog/data/product.dart';

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  int get totalCents => product.unitPriceCents * quantity;

  CartItem copyWith({int? quantity}) =>
      CartItem(product: product, quantity: quantity ?? this.quantity);
}

/// Estado do carrinho. Fica acima do [MaterialApp] (via `CartScope`)
/// para ser compartilhado por todas as telas.
class CartController extends ChangeNotifier {
  CartController({List<CartItem> initialItems = const []})
    : _initialItems = List.unmodifiable(initialItems),
      _items = List.of(initialItems);

  /// Carrinho com os itens do cenário de demonstração.
  factory CartController.demo() => CartController(initialItems: demoCartItems);

  static const minQuantity = 1;
  static const maxQuantity = 9999;

  final List<CartItem> _initialItems;
  final List<CartItem> _items;

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;

  /// Quantidade de produtos distintos (número do selo no ícone).
  int get itemCount => _items.length;

  int get totalCents => _items.fold(0, (sum, i) => sum + i.totalCents);

  /// Itens agrupados por empresa, na ordem em que foram adicionados.
  Map<String, List<CartItem>> get itemsBySupplier {
    final map = <String, List<CartItem>>{};
    for (final item in _items) {
      map.putIfAbsent(item.product.supplierName, () => []).add(item);
    }
    return map;
  }

  void add(Product product, {int quantity = 1}) {
    final index = _indexOf(product.id);
    if (index == -1) {
      _items.add(CartItem(product: product, quantity: _clamp(quantity)));
    } else {
      _items[index] = _items[index].copyWith(
        quantity: _clamp(_items[index].quantity + quantity),
      );
    }
    notifyListeners();
  }

  void setQuantity(String productId, int quantity) {
    final index = _indexOf(productId);
    if (index == -1) return;
    final clamped = _clamp(quantity);
    if (_items[index].quantity == clamped) return;
    _items[index] = _items[index].copyWith(quantity: clamped);
    notifyListeners();
  }

  void increment(String productId) {
    final index = _indexOf(productId);
    if (index != -1) setQuantity(productId, _items[index].quantity + 1);
  }

  void decrement(String productId) {
    final index = _indexOf(productId);
    if (index != -1) setQuantity(productId, _items[index].quantity - 1);
  }

  /// Remove o item e devolve o que foi removido (para permitir "desfazer").
  ({CartItem item, int index})? remove(String productId) {
    final index = _indexOf(productId);
    if (index == -1) return null;
    final removed = _items.removeAt(index);
    notifyListeners();
    return (item: removed, index: index);
  }

  void restore(CartItem item, int index) {
    _items.insert(index.clamp(0, _items.length), item);
    notifyListeners();
  }

  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }

  /// Volta ao estado inicial (usado em "Restaurar dados demo").
  void reset() {
    _items
      ..clear()
      ..addAll(_initialItems);
    notifyListeners();
  }

  int _indexOf(String productId) =>
      _items.indexWhere((i) => i.product.id == productId);

  int _clamp(int q) => q.clamp(minQuantity, maxQuantity);
}

const demoCartItems = [
  CartItem(
    product: Product(
      id: 'rodape-poliestireno-branco',
      name: 'Rodapé poliestireno branco 7 cm',
      supplierName: 'MatCon Center',
      unitPriceCents: 890,
      unit: 'm',
      category: ProductCategory.finishing,
    ),
    quantity: 24,
  ),
];
