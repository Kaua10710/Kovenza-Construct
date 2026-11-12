import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/coming_soon.dart';
import '../../../shared/widgets/large_title.dart';
import '../../cart/presentation/widgets/cart_icon_button.dart';

/// Provisória: o catálogo ainda não tem design.
class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LargeTitle(AppStrings.tabCatalog, trailing: CartIconButton()),
          Expanded(
            child: ComingSoonView(
              icon: LucideIcons.package,
              title: AppStrings.tabCatalog,
            ),
          ),
        ],
      ),
    );
  }
}
