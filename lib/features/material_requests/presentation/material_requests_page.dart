import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/back_text_button.dart';
import '../../../shared/widgets/coming_soon.dart';
import '../../../shared/widgets/grouped_card.dart';
import '../data/material_requests_repository.dart';
import 'widgets/material_request_tile.dart';

class MaterialRequestsPage extends StatelessWidget {
  const MaterialRequestsPage({
    super.key,
    this.repository = const MaterialRequestsRepository(),
  });

  final MaterialRequestsRepository repository;

  @override
  Widget build(BuildContext context) {
    final requests = repository.fetchAll();

    return Scaffold(
      appBar: AppBar(
        leading: const BackTextButton(),
        leadingWidth: BackTextButton.width,
        title: const Text(AppStrings.materialRequests),
      ),
      body: requests.isEmpty
          ? const Center(child: EmptyMessage(AppStrings.noPendingRequests))
          : ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                GroupedCard(
                  children: [
                    for (final r in requests) MaterialRequestTile(request: r),
                  ],
                ),
              ],
            ),
    );
  }
}
