import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/icon_tile.dart';

/// Números do resumo da Início.
class HomeSummary {
  const HomeSummary({
    required this.activeProjects,
    required this.toApprove,
    required this.openOrders,
    required this.paidThisMonthCents,
  });

  final int activeProjects;
  final int toApprove;
  final int openOrders;
  final int paidThisMonthCents;
}

/// Grade 2×2 com os indicadores principais.
class SummaryGrid extends StatelessWidget {
  const SummaryGrid({super.key, required this.summary});

  final HomeSummary summary;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(width: 12, height: 12);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _StatCard(
                    label: AppStrings.statActiveProjects,
                    value: '${summary.activeProjects}',
                    icon: LucideIcons.hardHat,
                    tone: StatusTone.primary,
                  ),
                ),
                gap,
                Expanded(
                  child: _StatCard(
                    label: AppStrings.statToApprove,
                    value: '${summary.toApprove}',
                    icon: LucideIcons.clipboardList,
                    tone: StatusTone.warning,
                  ),
                ),
              ],
            ),
          ),
          gap,
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _StatCard(
                    label: AppStrings.statOpenOrders,
                    value: '${summary.openOrders}',
                    icon: LucideIcons.receipt,
                    tone: StatusTone.primary,
                  ),
                ),
                gap,
                Expanded(
                  child: _StatCard(
                    label: AppStrings.statPaidThisMonth,
                    value: Formatters.currency(summary.paidThisMonthCents),
                    icon: LucideIcons.wallet,
                    tone: StatusTone.success,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.tone,
  });

  final String label;
  final String value;
  final IconData icon;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 14, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: colorScheme.onSurface.withValues(alpha: 0.75),
                      fontSize: 15,
                    ),
                  ),
                ),
                IconTile(
                  icon: icon,
                  tone: tone,
                  size: 36,
                  iconSize: 20,
                  radius: 10,
                ),
              ],
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
