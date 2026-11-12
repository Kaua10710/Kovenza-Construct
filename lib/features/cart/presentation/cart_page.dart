import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/back_text_button.dart';
import '../../../shared/widgets/coming_soon.dart';
import '../../../shared/widgets/grouped_card.dart';
import '../../../shared/widgets/icon_tile.dart';
import '../../../shared/widgets/section_header.dart';
import '../../catalog/presentation/product_category_style.dart';
import '../domain/cart_controller.dart';
import 'cart_scope.dart';
import 'widgets/quantity_stepper.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  Future<void> _confirmClear(BuildContext context, CartController cart) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.clearCart),
        content: const Text(AppStrings.clearCartQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text(AppStrings.clear),
          ),
        ],
      ),
    );
    if (confirmed ?? false) cart.clear();
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final groups = cart.itemsBySupplier;

    return Scaffold(
      appBar: AppBar(
        leading: const BackTextButton(),
        leadingWidth: BackTextButton.width,
        title: const Text(AppStrings.cart),
        actions: [
          IconButton(
            tooltip: AppStrings.clearCart,
            onPressed: cart.isEmpty ? null : () => _confirmClear(context, cart),
            icon: const Icon(LucideIcons.trash2),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: cart.isEmpty
          ? const _EmptyCart()
          : ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                for (final entry in groups.entries) ...[
                  SectionHeader(
                    title: entry.key,
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  ),
                  GroupedCard(
                    children: [
                      for (final item in entry.value) _CartItemRow(item: item),
                    ],
                  ),
                ],
              ],
            ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : _CartSummaryBar(totalCents: cart.totalCents),
    );
  }
}

class _CartItemRow extends StatelessWidget {
  const _CartItemRow({required this.item});

  final CartItem item;

  void _remove(BuildContext context) {
    final cart = CartScope.read(context);
    final messenger = ScaffoldMessenger.of(context);
    final removed = cart.remove(item.product.id);
    if (removed == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text(AppStrings.itemRemoved),
          action: SnackBarAction(
            label: AppStrings.undo,
            onPressed: () => cart.restore(removed.item, removed.index),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final product = item.product;
    final cart = CartScope.read(context);

    return Dismissible(
      key: ValueKey(product.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: context.palette.tone(StatusTone.danger).background,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: Icon(LucideIcons.trash2, color: colorScheme.error),
      ),
      onDismissed: (_) => _remove(context),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconTile(
              icon: product.category.icon,
              tone: product.category.tone,
              size: 60,
              iconSize: 26,
              radius: 14,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '${Formatters.currency(product.unitPriceCents)}'
                              '/${product.unit}',
                              style: TextStyle(
                                color: colorScheme.onSurfaceVariant,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        Formatters.currency(item.totalCents),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  QuantityStepper(
                    quantity: item.quantity,
                    unit: product.unit,
                    min: CartController.minQuantity,
                    max: CartController.maxQuantity,
                    onChanged: (q) => cart.setQuantity(product.id, q),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartSummaryBar extends StatelessWidget {
  const _CartSummaryBar({required this.totalCents});

  final int totalCents;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 16, 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.products,
                      style: TextStyle(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      Formatters.currency(totalCents),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton(
                onPressed: () => showComingSoon(context),
                child: const Text(AppStrings.continueLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const IconTile(
              icon: LucideIcons.shoppingCart,
              size: 72,
              iconSize: 34,
              radius: 36,
            ),
            const SizedBox(height: 16),
            const Text(
              AppStrings.emptyCart,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              AppStrings.emptyCartHint,
              textAlign: TextAlign.center,
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
