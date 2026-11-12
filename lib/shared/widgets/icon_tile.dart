import 'package:flutter/material.dart';

import '../../core/theme/app_palette.dart';

/// Ícone dentro de um quadrado arredondado colorido.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    this.tone = StatusTone.primary,
    this.size = 40,
    this.iconSize = 22,
    this.radius = 12,
  });

  final IconData icon;
  final StatusTone tone;
  final double size;
  final double iconSize;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette.tone(tone);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(icon, size: iconSize, color: colors.foreground),
    );
  }
}

/// Avatar redondo com iniciais.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({
    super.key,
    required this.initials,
    this.tone = StatusTone.neutral,
    this.size = 44,
    this.borderColor,
  });

  final String initials;
  final StatusTone tone;
  final double size;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette.tone(tone);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.background,
        shape: BoxShape.circle,
        border: borderColor == null
            ? null
            : Border.all(color: borderColor!, width: 2),
      ),
      child: Text(
        initials,
        style: TextStyle(
          color: colors.foreground,
          fontWeight: FontWeight.w600,
          fontSize: size * 0.33,
        ),
      ),
    );
  }
}
