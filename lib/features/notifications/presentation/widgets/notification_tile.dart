import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../shared/widgets/coming_soon.dart';
import '../../../../shared/widgets/grouped_card.dart';
import '../../../../shared/widgets/icon_tile.dart';
import '../../data/app_notification.dart';

extension NotificationKindStyle on NotificationKind {
  IconData get icon => switch (this) {
    NotificationKind.newRequest => LucideIcons.packagePlus,
    NotificationKind.orderRejected => LucideIcons.circleX,
    NotificationKind.orderReady => LucideIcons.package,
    NotificationKind.info => LucideIcons.bell,
  };

  StatusTone get tone => switch (this) {
    NotificationKind.newRequest => StatusTone.primary,
    NotificationKind.orderRejected => StatusTone.danger,
    NotificationKind.orderReady => StatusTone.success,
    NotificationKind.info => StatusTone.primary,
  };
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.notification, this.onTap});

  final AppNotification notification;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return EntryTile(
      onTap: onTap ?? () => showComingSoon(context),
      showChevron: false,
      crossAxisAlignment: CrossAxisAlignment.start,
      leading: IconTile(
        icon: notification.kind.icon,
        tone: notification.kind.tone,
        size: 40,
        iconSize: 20,
        radius: 20,
      ),
      title: Text(
        notification.title,
        style: TextStyle(
          fontSize: 16.5,
          fontWeight: notification.read ? FontWeight.w500 : FontWeight.w600,
        ),
      ),
      subtitle: notification.message,
    );
  }
}
