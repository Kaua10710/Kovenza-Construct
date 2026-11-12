import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/coming_soon.dart';
import '../../../../shared/widgets/status_chip.dart';
import '../../data/project.dart';

extension ProjectStatusStyle on ProjectStatus {
  StatusTone get tone => switch (this) {
    ProjectStatus.inProgress => StatusTone.info,
    ProjectStatus.paused => StatusTone.warning,
    ProjectStatus.completed => StatusTone.success,
  };
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    this.pendingRequests = 0,
    this.onTap,
  });

  final Project project;
  final int pendingRequests;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap ?? () => showComingSoon(context),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: StatusChip(
                      label: project.status.label,
                      tone: project.status.tone,
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (pendingRequests > 0)
                    TagChip(
                      label: AppStrings.pendingCount(pendingRequests),
                      tone: StatusTone.warning,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                project.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                project.address,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 14.5,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      AppStrings.providersCount(project.providersCount),
                      style: TextStyle(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 14.5,
                      ),
                    ),
                  ),
                  Text(
                    Formatters.currency(project.spentCents),
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
