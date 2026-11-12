import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Tons semânticos usados em selos de status, ícones e destaques.
enum StatusTone { warning, info, purple, success, danger, neutral, primary }

/// Par de cores (fundo + conteúdo) de um [StatusTone].
typedef ToneColors = ({Color background, Color foreground, Color dot});

/// Cores do app que não existem no [ColorScheme] do Material 3.
///
/// Uso: `Theme.of(context).extension<AppPalette>()!` ou `context.palette`.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.header,
    required this.onHeader,
    required this.onHeaderMuted,
    required this.headerField,
    required this.tones,
  });

  /// Fundo do cabeçalho escuro da tela inicial.
  final Color header;
  final Color onHeader;
  final Color onHeaderMuted;

  /// Fundo do campo de busca dentro do cabeçalho.
  final Color headerField;

  final Map<StatusTone, ToneColors> tones;

  ToneColors tone(StatusTone tone) => tones[tone]!;

  static const light = AppPalette(
    header: AppColors.navy,
    onHeader: Colors.white,
    onHeaderMuted: AppColors.navyMuted,
    headerField: AppColors.navyField,
    tones: {
      StatusTone.warning: (
        background: AppColors.warningContainer,
        foreground: AppColors.warning,
        dot: AppColors.warningDot,
      ),
      StatusTone.info: (
        background: AppColors.infoContainer,
        foreground: AppColors.info,
        dot: AppColors.infoDot,
      ),
      StatusTone.purple: (
        background: AppColors.purpleContainer,
        foreground: AppColors.purple,
        dot: AppColors.purple,
      ),
      StatusTone.success: (
        background: AppColors.successContainer,
        foreground: AppColors.success,
        dot: AppColors.success,
      ),
      StatusTone.danger: (
        background: AppColors.dangerContainer,
        foreground: AppColors.danger,
        dot: AppColors.danger,
      ),
      StatusTone.neutral: (
        background: AppColors.neutralContainer,
        foreground: AppColors.textPrimary,
        dot: AppColors.textSecondary,
      ),
      StatusTone.primary: (
        background: AppColors.primaryContainer,
        foreground: AppColors.primary,
        dot: AppColors.primary,
      ),
    },
  );

  static const dark = AppPalette(
    header: AppColors.navy,
    onHeader: Colors.white,
    onHeaderMuted: AppColors.navyMuted,
    headerField: AppColors.navyField,
    tones: {
      StatusTone.warning: (
        background: AppColors.warningContainerDark,
        foreground: AppColors.warningDark,
        dot: AppColors.warningDark,
      ),
      StatusTone.info: (
        background: AppColors.infoContainerDark,
        foreground: AppColors.infoDark,
        dot: AppColors.infoDark,
      ),
      StatusTone.purple: (
        background: AppColors.purpleContainerDark,
        foreground: AppColors.purpleDark,
        dot: AppColors.purpleDark,
      ),
      StatusTone.success: (
        background: AppColors.successContainerDark,
        foreground: AppColors.successDark,
        dot: AppColors.successDark,
      ),
      StatusTone.danger: (
        background: AppColors.dangerContainerDark,
        foreground: AppColors.danger,
        dot: AppColors.danger,
      ),
      StatusTone.neutral: (
        background: AppColors.neutralContainerDark,
        foreground: AppColors.textPrimaryDark,
        dot: AppColors.textSecondaryDark,
      ),
      StatusTone.primary: (
        background: AppColors.primaryContainerDark,
        foreground: AppColors.primaryDark,
        dot: AppColors.primaryDark,
      ),
    },
  );

  @override
  AppPalette copyWith({
    Color? header,
    Color? onHeader,
    Color? onHeaderMuted,
    Color? headerField,
    Map<StatusTone, ToneColors>? tones,
  }) {
    return AppPalette(
      header: header ?? this.header,
      onHeader: onHeader ?? this.onHeader,
      onHeaderMuted: onHeaderMuted ?? this.onHeaderMuted,
      headerField: headerField ?? this.headerField,
      tones: tones ?? this.tones,
    );
  }

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    ToneColors lerpTone(StatusTone k) => (
      background: Color.lerp(
        tones[k]!.background,
        other.tones[k]!.background,
        t,
      )!,
      foreground: Color.lerp(
        tones[k]!.foreground,
        other.tones[k]!.foreground,
        t,
      )!,
      dot: Color.lerp(tones[k]!.dot, other.tones[k]!.dot, t)!,
    );
    return AppPalette(
      header: Color.lerp(header, other.header, t)!,
      onHeader: Color.lerp(onHeader, other.onHeader, t)!,
      onHeaderMuted: Color.lerp(onHeaderMuted, other.onHeaderMuted, t)!,
      headerField: Color.lerp(headerField, other.headerField, t)!,
      tones: {for (final k in StatusTone.values) k: lerpTone(k)},
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}
