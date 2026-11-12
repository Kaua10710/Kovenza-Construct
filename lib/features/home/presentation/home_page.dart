import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/coming_soon.dart';
import '../../../shared/widgets/grouped_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../account/data/user_profile.dart';
import '../../material_requests/data/material_requests_repository.dart';
import '../../material_requests/presentation/material_requests_page.dart';
import '../../material_requests/presentation/widgets/material_request_tile.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../notifications/presentation/notifications_page.dart';
import '../../notifications/presentation/widgets/notification_tile.dart';
import '../../orders/data/order.dart';
import '../../orders/data/orders_repository.dart';
import '../../orders/presentation/widgets/order_tile.dart';
import '../../projects/data/project.dart';
import '../../projects/data/projects_repository.dart';
import '../../projects/presentation/widgets/project_card.dart';
import 'widgets/home_header.dart';
import 'widgets/summary_grid.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    this.onOpenProjects,
    this.onOpenOrders,
    this.onOpenCatalog,
    this.now,
    this.profileRepository = const UserProfileRepository(),
    this.projectsRepository = const ProjectsRepository(),
    this.requestsRepository = const MaterialRequestsRepository(),
    this.ordersRepository = const OrdersRepository(),
    this.notificationsRepository = const NotificationsRepository(),
  });

  /// Chamados pelos atalhos "Todas/Todos" e pela busca, que levam a outras abas.
  final VoidCallback? onOpenProjects;
  final VoidCallback? onOpenOrders;
  final VoidCallback? onOpenCatalog;

  /// Hora usada na saudação (injetável para testes).
  final DateTime? now;

  final UserProfileRepository profileRepository;
  final ProjectsRepository projectsRepository;
  final MaterialRequestsRepository requestsRepository;
  final OrdersRepository ordersRepository;
  final NotificationsRepository notificationsRepository;

  static const _previewCount = 3;

  void _push(BuildContext context, Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final profile = profileRepository.fetchCurrent();
    final projects = projectsRepository.fetchAll();
    final pendingByProject = requestsRepository.pendingCountByProject();
    final pendingRequests = requestsRepository.fetchPending();
    final orders = ordersRepository.fetchAll();
    final notifications = notificationsRepository.fetchAll();

    final summary = HomeSummary(
      activeProjects: projects
          .where((p) => p.status == ProjectStatus.inProgress)
          .length,
      toApprove: pendingRequests.length,
      openOrders: orders
          .where((o) => o.status.stage == OrderStage.inProgress)
          .length,
      paidThisMonthCents: ordersRepository.paidThisMonthCents(),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HomeHeader(
            userName: profile.name,
            now: now,
            unreadNotifications: notificationsRepository.unreadCount(),
            onNotifications: () => _push(context, const NotificationsPage()),
            onSearch: onOpenCatalog ?? () => showComingSoon(context),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                SummaryGrid(summary: summary),

                SectionHeader(
                  title: AppStrings.sectionAwaitingApproval,
                  actionLabel: AppStrings.seeAll,
                  onAction: () => _push(context, const MaterialRequestsPage()),
                ),
                if (pendingRequests.isEmpty)
                  const EmptyMessage(AppStrings.noPendingRequests)
                else
                  GroupedCard(
                    children: [
                      for (final r in pendingRequests.take(_previewCount))
                        MaterialRequestTile(request: r),
                    ],
                  ),

                SectionHeader(
                  title: AppStrings.sectionMyProjects,
                  actionLabel: AppStrings.all,
                  onAction: onOpenProjects,
                ),
                _ProjectsCarousel(
                  projects: projects,
                  pendingByProject: pendingByProject,
                ),

                SectionHeader(
                  title: AppStrings.sectionRecentOrders,
                  actionLabel: AppStrings.allMasc,
                  onAction: onOpenOrders,
                ),
                GroupedCard(
                  children: [
                    for (final o in orders.take(_previewCount))
                      OrderTile(order: o),
                  ],
                ),

                SectionHeader(
                  title: AppStrings.sectionNotifications,
                  actionLabel: AppStrings.all,
                  onAction: () => _push(context, const NotificationsPage()),
                ),
                if (notifications.isEmpty)
                  const EmptyMessage(AppStrings.noNotifications)
                else
                  GroupedCard(
                    children: [
                      for (final n in notifications.take(_previewCount))
                        NotificationTile(notification: n),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectsCarousel extends StatelessWidget {
  const _ProjectsCarousel({
    required this.projects,
    required this.pendingByProject,
  });

  final List<Project> projects;
  final Map<String, int> pendingByProject;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final cardWidth = (width * 0.82).clamp(260.0, 360.0);

    // Poucas obras: um Row com altura intrínseca acompanha o tamanho da
    // fonte do sistema, sem altura fixa que estoure.
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < projects.length; i++) ...[
              if (i > 0) const SizedBox(width: 12),
              SizedBox(
                width: cardWidth,
                child: ProjectCard(
                  project: projects[i],
                  pendingRequests: pendingByProject[projects[i].id] ?? 0,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
