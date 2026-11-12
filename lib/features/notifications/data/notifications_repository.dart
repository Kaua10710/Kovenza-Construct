import 'app_notification.dart';

/// Fonte das notificações (dados de demonstração em memória).
class NotificationsRepository {
  const NotificationsRepository();

  /// Notificações da mais recente para a mais antiga.
  List<AppNotification> fetchAll() {
    final now = DateTime.now();
    DateTime daysAgo(int d, [int h = 0]) =>
        now.subtract(Duration(days: d, hours: h));

    return [
      AppNotification(
        id: 'n1',
        kind: NotificationKind.newRequest,
        title: 'Nova solicitação de material',
        message:
            'João Batista Silva solicitou 3 itens para Residencial Jardim '
            'das Acácias (SOL-0001).',
        createdAt: daysAgo(6, 1),
      ),
      AppNotification(
        id: 'n2',
        kind: NotificationKind.newRequest,
        title: 'Nova solicitação de material',
        message: 'André Souza solicitou materiais hidráulicos (SOL-0005).',
        createdAt: daysAgo(6, 2),
      ),
      AppNotification(
        id: 'n3',
        kind: NotificationKind.orderRejected,
        title: 'Pedido recusado pela empresa',
        message:
            'Depósito Bom Preço recusou o PED-1009 por falta de estoque. '
            'Avalie outra oferta.',
        createdAt: daysAgo(7),
      ),
      AppNotification(
        id: 'n4',
        kind: NotificationKind.orderReady,
        title: 'Pedido pronto para retirada',
        message: 'O PED-1005 já pode ser retirado na Casa Forte Distribuidora.',
        createdAt: daysAgo(7, 2),
      ),
    ];
  }

  int unreadCount() => fetchAll().where((n) => !n.read).length;
}
