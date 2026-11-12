import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_palette.dart';
import '../../../shared/widgets/coming_soon.dart';
import '../../../shared/widgets/grouped_card.dart';
import '../../../shared/widgets/large_title.dart';
import '../../cart/presentation/widgets/cart_icon_button.dart';
import '../data/order.dart';
import '../data/orders_repository.dart';
import 'widgets/order_tile.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key, this.repository = const OrdersRepository()});

  final OrdersRepository repository;

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  OrderStage _stage = OrderStage.inProgress;

  static const _labels = {
    OrderStage.inProgress: AppStrings.ordersInProgress,
    OrderStage.completed: AppStrings.ordersCompleted,
    OrderStage.rejected: AppStrings.ordersRejected,
  };

  @override
  Widget build(BuildContext context) {
    final orders = widget.repository.fetchByStage(_stage);
    final inProgressCount = widget.repository
        .fetchByStage(OrderStage.inProgress)
        .length;

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const LargeTitle(AppStrings.tabOrders, trailing: CartIconButton()),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: _SegmentedTabs(
              selected: _stage,
              labels: _labels,
              counts: {OrderStage.inProgress: inProgressCount},
              onChanged: (stage) => setState(() => _stage = stage),
            ),
          ),
          Expanded(
            child: orders.isEmpty
                ? const Center(child: EmptyMessage(AppStrings.noOrders))
                : ListView(
                    padding: const EdgeInsets.only(bottom: 24),
                    children: [
                      GroupedCard(
                        children: [for (final o in orders) OrderTile(order: o)],
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

/// Controle segmentado estilo iOS: trilho cinza com a opção ativa em branco.
class _SegmentedTabs extends StatelessWidget {
  const _SegmentedTabs({
    required this.selected,
    required this.labels,
    required this.counts,
    required this.onChanged,
  });

  final OrderStage selected;
  final Map<OrderStage, String> labels;
  final Map<OrderStage, int> counts;
  final ValueChanged<OrderStage> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final highlight = context.palette.tone(StatusTone.warning);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          for (final stage in OrderStage.values)
            Expanded(
              child: Semantics(
                selected: stage == selected,
                button: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(stage),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    height: 38,
                    decoration: BoxDecoration(
                      color: stage == selected
                          ? colorScheme.surfaceContainerLowest
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: stage == selected
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ]
                          : null,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            labels[stage]!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: stage == selected
                                  ? colorScheme.onSurface
                                  : colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        if ((counts[stage] ?? 0) > 0) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: highlight.dot,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${counts[stage]}',
                              style: TextStyle(
                                color: colorScheme.onPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
