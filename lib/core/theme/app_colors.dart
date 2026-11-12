import 'package:flutter/material.dart';

/// Cores da marca. Troque aqui quando a identidade visual estiver definida.
///
/// As telas não usam estas constantes diretamente: elas leem
/// `Theme.of(context).colorScheme` e a extensão `AppPalette`.
abstract final class AppColors {
  // Marca
  static const primary = Color(0xFF1E6FE3);
  static const primaryContainer = Color(0xFFE6F0FD);
  static const navy = Color(0xFF0E1D36);
  static const navyField = Color(0xFF24334C);
  static const navyMuted = Color(0xFFA9B4C6);

  // Neutros (tema claro)
  static const background = Color(0xFFF4F6FA);
  static const surface = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF1B2333);
  static const textSecondary = Color(0xFF6B7385);
  static const border = Color(0xFFE2E6ED);
  static const neutralContainer = Color(0xFFE9ECF1);

  // Neutros (tema escuro)
  static const backgroundDark = Color(0xFF0B1220);
  static const surfaceDark = Color(0xFF152033);
  static const textPrimaryDark = Color(0xFFE8ECF3);
  static const textSecondaryDark = Color(0xFF98A2B5);
  static const borderDark = Color(0xFF26324A);
  static const neutralContainerDark = Color(0xFF223049);

  // Estados
  static const danger = Color(0xFFE5484D);
  static const dangerContainer = Color(0xFFFDECEC);
  static const warning = Color(0xFFB45309);
  static const warningDot = Color(0xFFD97706);
  static const warningContainer = Color(0xFFFEF5E3);
  static const info = Color(0xFF1D6FA8);
  static const infoDot = Color(0xFF2E8BC9);
  static const infoContainer = Color(0xFFE8F3FC);
  static const purple = Color(0xFF7C3AED);
  static const purpleContainer = Color(0xFFF2EDFE);
  static const success = Color(0xFF15803D);
  static const successContainer = Color(0xFFE6F6EC);

  // Estados (tema escuro)
  static const dangerContainerDark = Color(0xFF3A1D24);
  static const warningDark = Color(0xFFF5B454);
  static const warningContainerDark = Color(0xFF3A2C14);
  static const infoDark = Color(0xFF7CC0EE);
  static const infoContainerDark = Color(0xFF13304A);
  static const purpleDark = Color(0xFFB79CFA);
  static const purpleContainerDark = Color(0xFF2B2148);
  static const successDark = Color(0xFF6FD69A);
  static const successContainerDark = Color(0xFF14352A);
  static const primaryContainerDark = Color(0xFF1A3460);
  static const primaryDark = Color(0xFF6EA6F5);
}
