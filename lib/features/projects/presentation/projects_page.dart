import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/large_title.dart';
import '../../material_requests/data/material_requests_repository.dart';
import '../data/projects_repository.dart';
import 'widgets/project_card.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({
    super.key,
    this.projectsRepository = const ProjectsRepository(),
    this.requestsRepository = const MaterialRequestsRepository(),
  });

  final ProjectsRepository projectsRepository;
  final MaterialRequestsRepository requestsRepository;

  @override
  Widget build(BuildContext context) {
    final projects = projectsRepository.fetchAll();
    final pending = requestsRepository.pendingCountByProject();

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const LargeTitle(AppStrings.tabProjects),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: projects.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) => ProjectCard(
                project: projects[i],
                pendingRequests: pending[projects[i].id] ?? 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
