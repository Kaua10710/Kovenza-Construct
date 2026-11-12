import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/back_text_button.dart';
import '../../../shared/widgets/coming_soon.dart';
import '../../../shared/widgets/grouped_card.dart';
import '../data/notifications_repository.dart';
import 'widgets/notification_tile.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({
    super.key,
    this.repository = const NotificationsRepository(),
  });

  final NotificationsRepository repository;

  @override
  Widget build(BuildContext context) {
    final notifications = repository.fetchAll();

    return Scaffold(
      appBar: AppBar(
        leading: const BackTextButton(),
        leadingWidth: BackTextButton.width,
        title: const Text(AppStrings.notifications),
      ),
      body: notifications.isEmpty
          ? const Center(child: EmptyMessage(AppStrings.noNotifications))
          : ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                GroupedCard(
                  children: [
                    for (final n in notifications)
                      NotificationTile(notification: n),
                  ],
                ),
              ],
            ),
    );
  }
}
