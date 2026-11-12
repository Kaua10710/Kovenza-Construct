import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_palette.dart';
import '../data/product.dart';

extension ProductCategoryStyle on ProductCategory {
  IconData get icon => switch (this) {
    ProductCategory.finishing => LucideIcons.paintbrush,
    ProductCategory.hydraulic => LucideIcons.droplets,
    ProductCategory.electrical => LucideIcons.zap,
    ProductCategory.structural => LucideIcons.brickWall,
  };

  StatusTone get tone => switch (this) {
    ProductCategory.finishing => StatusTone.purple,
    ProductCategory.hydraulic => StatusTone.info,
    ProductCategory.electrical => StatusTone.warning,
    ProductCategory.structural => StatusTone.neutral,
  };
}
