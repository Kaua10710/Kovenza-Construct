import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/app_strings.dart';
import '../../account/presentation/account_page.dart';
import '../../catalog/presentation/catalog_page.dart';
import '../../home/presentation/home_page.dart';
import '../../material_requests/data/material_requests_repository.dart';
import '../../orders/presentation/orders_page.dart';
import '../../projects/presentation/projects_page.dart';

enum AppTab { home, projects, catalog, orders, account }

/// Estrutura principal com as cinco abas e a barra de navegação inferior.
class MainShellPage extends StatefulWidget {
  const MainShellPage({
    super.key,
    this.initialTab = AppTab.home,
    this.requestsRepository = const MaterialRequestsRepository(),
  });

  final AppTab initialTab;
  final MaterialRequestsRepository requestsRepository;

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  late AppTab _tab = widget.initialTab;

  void _select(AppTab tab) => setState(() => _tab = tab);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final pendingRequests = widget.requestsRepository.fetchPending().length;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: IndexedStack(
          index: _tab.index,
          children: [
            HomePage(
              onOpenProjects: () => _select(AppTab.projects),
              onOpenOrders: () => _select(AppTab.orders),
              onOpenCatalog: () => _select(AppTab.catalog),
            ),
            const ProjectsPage(),
            const CatalogPage(),
            const OrdersPage(),
            const AccountPage(),
          ],
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
          ),
          child: NavigationBar(
            selectedIndex: _tab.index,
            onDestinationSelected: (i) => _select(AppTab.values[i]),
            destinations: [
              const NavigationDestination(
                icon: Icon(LucideIcons.house),
                label: AppStrings.tabHome,
              ),
              NavigationDestination(
                icon: Badge.count(
                  count: pendingRequests,
                  isLabelVisible: pendingRequests > 0,
                  child: const Icon(LucideIcons.hardHat),
                ),
                label: AppStrings.tabProjects,
              ),
              const NavigationDestination(
                icon: Icon(LucideIcons.package),
                label: AppStrings.tabCatalog,
              ),
              const NavigationDestination(
                icon: Icon(LucideIcons.receipt),
                label: AppStrings.tabOrders,
              ),
              const NavigationDestination(
                icon: Icon(LucideIcons.user),
                label: AppStrings.tabAccount,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
