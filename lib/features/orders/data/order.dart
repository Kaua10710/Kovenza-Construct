/// Agrupamento usado nas abas da tela de pedidos.
enum OrderStage { inProgress, completed, rejected }

enum OrderStatus {
  awaitingConfirmation('Aguardando confirmação', OrderStage.inProgress),
  confirmed('Confirmado e reservado', OrderStage.inProgress),
  readyForPickup('Pronto para retirada', OrderStage.inProgress),
  outForDelivery('Saiu para entrega', OrderStage.inProgress),
  delivered('Entregue', OrderStage.completed),
  rejected('Recusado pela empresa', OrderStage.rejected);

  const OrderStatus(this.label, this.stage);
  final String label;
  final OrderStage stage;
}

/// Compra de materiais feita a uma empresa parceira.
class Order {
  const Order({
    required this.code,
    required this.supplierName,
    required this.totalCents,
    required this.status,
    required this.createdAt,
    this.paidAt,
  });

  final String code;
  final String supplierName;
  final int totalCents;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? paidAt;
}
