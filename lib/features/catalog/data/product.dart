enum ProductCategory { finishing, hydraulic, electrical, structural }

/// Material vendido por uma empresa parceira.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.supplierName,
    required this.unitPriceCents,
    required this.unit,
    required this.category,
  });

  final String id;
  final String name;
  final String supplierName;
  final int unitPriceCents;

  /// Unidade de venda: `m`, `un`, `sc`, `m²`...
  final String unit;
  final ProductCategory category;
}
