import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/coming_soon.dart';
import '../../../../shared/widgets/grouped_card.dart';
import '../../../../shared/widgets/icon_tile.dart';
import '../../../../shared/widgets/status_chip.dart';
import '../../data/material_request.dart';

extension MaterialRequestStatusStyle on MaterialRequestStatus {
  StatusTone get tone => switch (this) {
    MaterialRequestStatus.awaitingReview => StatusTone.warning,
    MaterialRequestStatus.clarificationRequested => StatusTone.purple,
    MaterialRequestStatus.approved => StatusTone.success,
    MaterialRequestStatus.rejected => StatusTone.danger,
  };
}

class MaterialRequestTile extends StatelessWidget {
  const MaterialRequestTile({super.key, required this.request, this.onTap});

  final MaterialRequest request;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    // Cor do avatar varia por pessoa, mas é estável para o mesmo nome.
    const avatarTones = [StatusTone.neutral, StatusTone.primary];
    final avatarTone =
        avatarTones[request.requesterName.length % avatarTones.length];

    return EntryTile(
      onTap: onTap ?? () => showComingSoon(context),
      leading: InitialsAvatar(
        initials: Formatters.initials(request.requesterName),
        tone: avatarTone,
      ),
      title: CodeAmountTitle(
        code: request.code,
        amount: Formatters.currency(request.totalCents),
      ),
      subtitle: '${request.requesterFirstName} · ${request.projectName}',
      footer: StatusWithTime(
        status: StatusChip(
          label: request.status.label,
          tone: request.status.tone,
        ),
        time: Formatters.relativeTime(request.createdAt),
      ),
    );
  }
}
