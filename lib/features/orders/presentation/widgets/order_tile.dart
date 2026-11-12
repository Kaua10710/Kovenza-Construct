import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/coming_soon.dart';
import '../../../../shared/widgets/grouped_card.dart';
import '../../../../shared/widgets/icon_tile.dart';
import '../../../../shared/widgets/status_chip.dart';
import '../../data/order.dart';

extension OrderStatusStyle on OrderStatus {
  StatusTone get tone => switch (this) {
    OrderStatus.awaitingConfirmation => StatusTone.warning,
    OrderStatus.confirmed => StatusTone.info,
    OrderStatus.readyForPickup => StatusTone.purple,
    OrderStatus.outForDelivery => StatusTone.primary,
    OrderStatus.delivered => StatusTone.success,
    OrderStatus.rejected => StatusTone.danger,
  };

  IconData get icon => switch (this) {
    OrderStatus.awaitingConfirmation => LucideIcons.shoppingCart,
    OrderStatus.confirmed || OrderStatus.readyForPickup => LucideIcons.package,
    OrderStatus.outForDelivery => LucideIcons.truck,
    OrderStatus.delivered => LucideIcons.checkCheck,
    OrderStatus.rejected => LucideIcons.circleX,
  };

  StatusTone get iconTone => switch (this) {
    OrderStatus.delivered => StatusTone.success,
    OrderStatus.rejected => StatusTone.danger,
    _ => StatusTone.primary,
  };
}

class OrderTile extends StatelessWidget {
  const OrderTile({super.key, required this.order, this.onTap});

  final Order order;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return EntryTile(
      onTap: onTap ?? () => showComingSoon(context),
      leading: IconTile(
        icon: order.status.icon,
        tone: order.status.iconTone,
        size: 44,
      ),
      title: CodeAmountTitle(
        code: order.code,
        amount: Formatters.currency(order.totalCents),
      ),
      subtitle:
          '${order.supplierName} · ${Formatters.relativeTime(order.createdAt)}',
      footer: StatusChip(label: order.status.label, tone: order.status.tone),
    );
  }
}
