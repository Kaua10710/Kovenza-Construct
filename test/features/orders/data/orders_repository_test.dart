import 'package:flutter_test/flutter_test.dart';
import 'package:kovenza_construction/features/orders/data/order.dart';
import 'package:kovenza_construction/features/orders/data/orders_repository.dart';

void main() {
  const repo = OrdersRepository();

  test('separa pedidos por etapa', () {
    expect(repo.fetchByStage(OrderStage.inProgress), hasLength(5));
    expect(repo.fetchByStage(OrderStage.completed), hasLength(2));
    expect(repo.fetchByStage(OrderStage.rejected), hasLength(1));
  });

  test('soma o que foi pago no mês corrente', () {
    expect(repo.paidThisMonthCents(), 42620);
  });
}
