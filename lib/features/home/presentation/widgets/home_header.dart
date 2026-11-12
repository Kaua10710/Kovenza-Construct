import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/icon_tile.dart';
import '../../../cart/presentation/widgets/cart_icon_button.dart';

/// Cabeçalho escuro da Início: saudação, carrinho, sino e busca.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.userName,
    required this.unreadNotifications,
    required this.onNotifications,
    required this.onSearch,
    this.now,
  });

  final String userName;
  final int unreadNotifications;
  final VoidCallback onNotifications;
  final VoidCallback onSearch;

  /// Hora usada na saudação (injetável para testes).
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final topInset = MediaQuery.paddingOf(context).top;

    return ColoredBox(
      color: palette.header,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, topInset + 12, 8, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                InitialsAvatar(
                  initials: Formatters.initials(userName),
                  tone: StatusTone.primary,
                  size: 48,
                  borderColor: palette.onHeaderMuted.withValues(alpha: 0.6),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Formatters.greeting(now ?? DateTime.now()),
                        style: TextStyle(
                          color: palette.onHeaderMuted,
                          fontSize: 14.5,
                        ),
                      ),
                      Text(
                        userName.split(' ').first,
                        style: TextStyle(
                          color: palette.onHeader,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                CartIconButton(color: palette.onHeader),
                IconButton(
                  tooltip: AppStrings.notifications,
                  color: palette.onHeader,
                  onPressed: onNotifications,
                  icon: Badge.count(
                    count: unreadNotifications,
                    isLabelVisible: unreadNotifications > 0,
                    offset: const Offset(6, -6),
                    child: const Icon(LucideIcons.bell, size: 26),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Material(
                color: palette.headerField,
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: onSearch,
                  child: SizedBox(
                    height: 54,
                    child: Row(
                      children: [
                        const SizedBox(width: 16),
                        Icon(
                          LucideIcons.search,
                          color: palette.onHeaderMuted,
                          size: 22,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            AppStrings.searchHint,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: palette.onHeaderMuted,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
