import 'order.dart';

/// Fonte dos pedidos (dados de demonstração em memória).
class OrdersRepository {
  const OrdersRepository();

  /// Todos os pedidos, do mais recente para o mais antigo.
  List<Order> fetchAll() {
    final now = DateTime.now();
    DateTime daysAgo(int d, [int h = 0]) =>
        now.subtract(Duration(days: d, hours: h));
    final startOfMonth = DateTime(now.year, now.month);

    return [
      Order(
        code: 'PED-1011',
        supplierName: 'MatCon Center',
        totalCents: 26500,
        status: OrderStatus.awaitingConfirmation,
        createdAt: daysAgo(6, 1),
      ),
      Order(
        code: 'PED-1010',
        supplierName: 'Casa Forte Distribuidora',
        totalCents: 200500,
        status: OrderStatus.awaitingConfirmation,
        createdAt: daysAgo(6, 3),
      ),
      Order(
        code: 'PED-1004',
        supplierName: 'MatCon Center',
        totalCents: 419400,
        status: OrderStatus.confirmed,
        createdAt: daysAgo(7, 1),
      ),
      Order(
        code: 'PED-1005',
        supplierName: 'Casa Forte Distribuidora',
        totalCents: 45800,
        status: OrderStatus.readyForPickup,
        createdAt: daysAgo(7, 2),
      ),
      Order(
        code: 'PED-1009',
        supplierName: 'Depósito Bom Preço',
        totalCents: 87300,
        status: OrderStatus.rejected,
        createdAt: daysAgo(7, 4),
      ),
      Order(
        code: 'PED-1006',
        supplierName: 'Depósito Bom Preço',
        totalCents: 89000,
        status: OrderStatus.outForDelivery,
        createdAt: daysAgo(8),
      ),
      Order(
        code: 'PED-1003',
        supplierName: 'MatCon Center',
        totalCents: 31240,
        status: OrderStatus.delivered,
        createdAt: daysAgo(12),
        paidAt: startOfMonth,
      ),
      Order(
        code: 'PED-1002',
        supplierName: 'Casa Forte Distribuidora',
        totalCents: 11380,
        status: OrderStatus.delivered,
        createdAt: daysAgo(14),
        paidAt: startOfMonth,
      ),
    ];
  }

  List<Order> fetchByStage(OrderStage stage) =>
      fetchAll().where((o) => o.status.stage == stage).toList();

  /// Soma do que foi pago no mês corrente, em centavos.
  int paidThisMonthCents({DateTime? now}) {
    final ref = now ?? DateTime.now();
    return fetchAll()
        .where(
          (o) =>
              o.paidAt != null &&
              o.paidAt!.year == ref.year &&
              o.paidAt!.month == ref.month,
        )
        .fold(0, (sum, o) => sum + o.totalCents);
  }
}
