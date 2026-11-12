import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/coming_soon.dart';
import '../../../shared/widgets/grouped_card.dart';
import '../../../shared/widgets/icon_tile.dart';
import '../../../shared/widgets/large_title.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/status_chip.dart';
import '../../cart/presentation/cart_scope.dart';
import '../../material_requests/data/material_request.dart';
import '../../material_requests/data/material_requests_repository.dart';
import '../../material_requests/presentation/material_requests_page.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../notifications/presentation/notifications_page.dart';
import '../data/user_profile.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({
    super.key,
    this.profileRepository = const UserProfileRepository(),
    this.requestsRepository = const MaterialRequestsRepository(),
    this.notificationsRepository = const NotificationsRepository(),
  });

  final UserProfileRepository profileRepository;
  final MaterialRequestsRepository requestsRepository;
  final NotificationsRepository notificationsRepository;

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  late UserProfile _profile = widget.profileRepository.fetchCurrent();

  bool get _isSiteManager => _profile.siteManagerEnabledAt != null;

  void _toggleSiteManager(bool enabled) {
    setState(() {
      _profile = UserProfile(
        name: _profile.name,
        email: _profile.email,
        siteManagerEnabledAt: enabled ? DateTime.now() : null,
      );
    });
  }

  void _restoreDemoData() {
    CartScope.read(context).reset();
    setState(() => _profile = widget.profileRepository.fetchCurrent());
    showMessage(context, AppStrings.demoDataRestored);
  }

  void _push(Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final awaitingReview = widget.requestsRepository
        .fetchAll()
        .where((r) => r.status == MaterialRequestStatus.awaitingReview)
        .length;
    final unread = widget.notificationsRepository.unreadCount();

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const LargeTitle(AppStrings.tabAccount),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                _ProfileCard(profile: _profile, isSiteManager: _isSiteManager),
                const SectionHeader(
                  title: AppStrings.accountCategories,
                  padding: EdgeInsets.fromLTRB(20, 24, 20, 8),
                ),
                _SiteManagerCard(
                  enabledAt: _profile.siteManagerEnabledAt,
                  onChanged: _toggleSiteManager,
                ),
                const SizedBox(height: 24),
                GroupedCard(
                  children: [
                    if (_isSiteManager) ...[
                      _MenuRow(
                        icon: LucideIcons.clipboardList,
                        label: AppStrings.materialRequests,
                        trailing: _CountText(awaitingReview),
                        onTap: () => _push(const MaterialRequestsPage()),
                      ),
                      _MenuRow(
                        icon: LucideIcons.users,
                        label: AppStrings.linkedProviders,
                        onTap: () => showComingSoon(context),
                      ),
                    ],
                    _MenuRow(
                      icon: LucideIcons.creditCard,
                      label: AppStrings.paymentMethods,
                      onTap: () => showComingSoon(context),
                    ),
                    _MenuRow(
                      icon: LucideIcons.building2,
                      label: AppStrings.partnerCompanies,
                      onTap: () => showComingSoon(context),
                    ),
                    _MenuRow(
                      icon: LucideIcons.bell,
                      label: AppStrings.notifications,
                      trailing: unread > 0 ? Badge.count(count: unread) : null,
                      onTap: () => _push(const NotificationsPage()),
                    ),
                    _MenuRow(
                      icon: LucideIcons.settings,
                      label: AppStrings.preferences,
                      onTap: () => showComingSoon(context),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                GroupedCard(
                  children: [
                    _MenuRow(
                      icon: LucideIcons.arrowLeftRight,
                      tone: StatusTone.neutral,
                      label: AppStrings.switchDemoScenario,
                      onTap: () => showComingSoon(context),
                    ),
                    _MenuRow(
                      icon: LucideIcons.rotateCcw,
                      tone: StatusTone.neutral,
                      label: AppStrings.restoreDemoData,
                      onTap: _restoreDemoData,
                    ),
                    _MenuRow(
                      icon: LucideIcons.logOut,
                      tone: StatusTone.danger,
                      label: AppStrings.signOut,
                      destructive: true,
                      showChevron: false,
                      onTap: () => showComingSoon(context),
                    ),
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

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.profile, required this.isSiteManager});

  final UserProfile profile;
  final bool isSiteManager;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              InitialsAvatar(
                initials: Formatters.initials(profile.name),
                tone: StatusTone.primary,
                size: 68,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      profile.email,
                      style: TextStyle(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        const TagChip(
                          label: AppStrings.roleUser,
                          tone: StatusTone.neutral,
                        ),
                        if (isSiteManager)
                          const TagChip(
                            label: AppStrings.roleSiteManager,
                            tone: StatusTone.primary,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SiteManagerCard extends StatelessWidget {
  const _SiteManagerCard({required this.enabledAt, required this.onChanged});

  final DateTime? enabledAt;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
              child: Row(
                children: [
                  const IconTile(icon: LucideIcons.hardHat),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          AppStrings.roleSiteManager,
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          enabledAt == null
                              ? AppStrings.disabled
                              : AppStrings.enabledOn(
                                  Formatters.date(enabledAt!),
                                ),
                          style: TextStyle(
                            color: colorScheme.onSurfaceVariant,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(value: enabledAt != null, onChanged: onChanged),
                ],
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Text(
                AppStrings.sameAccountNote,
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.tone = StatusTone.primary,
    this.trailing,
    this.destructive = false,
    this.showChevron = true,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final StatusTone tone;
  final Widget? trailing;
  final bool destructive;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        child: Row(
          children: [
            IconTile(icon: icon, tone: tone),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w500,
                  color: destructive ? colorScheme.error : null,
                ),
              ),
            ),
            if (trailing != null)
              Padding(padding: const EdgeInsets.only(left: 8), child: trailing),
            if (showChevron)
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: colorScheme.outline.withValues(alpha: 0.7),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CountText extends StatelessWidget {
  const _CountText(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$count',
      style: TextStyle(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        fontSize: 15,
      ),
    );
  }
}
