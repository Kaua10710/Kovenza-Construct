import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_strings.dart';
import '../cart_page.dart';
import '../cart_scope.dart';

/// Ícone do carrinho com o número de itens; abre a [CartPage].
class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    final count = CartScope.of(context).itemCount;
    return IconButton(
      tooltip: AppStrings.cart,
      color: color,
      onPressed: () =>
          Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => const CartPage())),
      icon: Badge.count(
        count: count,
        isLabelVisible: count > 0,
        offset: const Offset(6, -6),
        child: const Icon(LucideIcons.shoppingCart, size: 26),
      ),
    );
  }
}
