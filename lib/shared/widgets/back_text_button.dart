import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/constants/app_strings.dart';

/// Botão "‹ Voltar" para o `leading` da AppBar.
///
/// Use junto com `leadingWidth: BackTextButton.width`.
class BackTextButton extends StatelessWidget {
  const BackTextButton({super.key});

  static const double width = 112;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () => Navigator.of(context).maybePop(),
      icon: const Icon(LucideIcons.chevronLeft, size: 24),
      label: const Text(AppStrings.back, style: TextStyle(fontSize: 17)),
      style: TextButton.styleFrom(padding: const EdgeInsets.only(left: 8)),
    );
  }
}
