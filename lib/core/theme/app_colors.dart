import 'package:flutter/material.dart';

abstract final class AppPalette {
  static const Color primary = Color(0xFF0891B2);
  static const Color primarySoft = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color danger = Color(0xFFE5484D);
}

@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.primary,
    required this.primarySoft,
    required this.ink,
    required this.mutedText,
    required this.danger,
    required this.dangerSoft,
    required this.background,
    required this.surface,
    required this.cardBorder,
    required this.unreadBorder,
    required this.chipBorder,
    required this.chipText,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarSurface,
    required this.snackbarAction,
  });

  final Color primary;
  final Color primarySoft;
  final Color ink;
  final Color mutedText;
  final Color danger;
  final Color dangerSoft;
  final Color background;
  final Color surface;
  final Color cardBorder;
  final Color unreadBorder;
  final Color chipBorder;
  final Color chipText;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarSurface;
  final Color snackbarAction;

  static final AppThemeColors light = AppThemeColors(
    primary: AppPalette.primary,
    primarySoft: AppPalette.primarySoft,
    ink: AppPalette.ink,
    mutedText: const Color(0xFF6B7C88),
    danger: AppPalette.danger,
    dangerSoft: AppPalette.danger.withValues(alpha: 0.13),
    background: Colors.white,
    surface: Colors.white,
    cardBorder: const Color(0xFFE7EDF2),
    unreadBorder: const Color(0xFFD6DFE6),
    chipBorder: const Color(0xFF94A3B8),
    chipText: const Color(0xFF374A54),
    skeletonBase: const Color(0xFFDCE3EC),
    skeletonHighlight: const Color(0xFFEAEEF5),
    snackbarSurface: AppPalette.ink,
    snackbarAction: const Color(0xFFF59E0B),
  );

  static final AppThemeColors dark = AppThemeColors(
    primary: AppPalette.primary,
    primarySoft: const Color(0xFF123846),
    ink: const Color(0xFFF1F5F9),
    mutedText: const Color(0xFF94A3B8),
    danger: AppPalette.danger,
    dangerSoft: AppPalette.danger.withValues(alpha: 0.18),
    background: const Color(0xFF091820),
    surface: AppPalette.ink,
    cardBorder: const Color(0xFF1E3A4A),
    unreadBorder: const Color(0xFF1E4C60),
    chipBorder: const Color(0xFF1E3A4A),
    chipText: const Color(0xFF94A3B8),
    skeletonBase: const Color(0xFF163240),
    skeletonHighlight: const Color(0xFF1F4254),
    snackbarSurface: AppPalette.ink,
    snackbarAction: const Color(0xFFFBBF24),
  );

  @override
  AppThemeColors copyWith({
    Color? primary,
    Color? primarySoft,
    Color? ink,
    Color? mutedText,
    Color? danger,
    Color? dangerSoft,
    Color? background,
    Color? surface,
    Color? cardBorder,
    Color? unreadBorder,
    Color? chipBorder,
    Color? chipText,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarSurface,
    Color? snackbarAction,
  }) {
    return AppThemeColors(
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      ink: ink ?? this.ink,
      mutedText: mutedText ?? this.mutedText,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      cardBorder: cardBorder ?? this.cardBorder,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      chipBorder: chipBorder ?? this.chipBorder,
      chipText: chipText ?? this.chipText,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      snackbarSurface: snackbarSurface ?? this.snackbarSurface,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      primary: Color.lerp(primary, other.primary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      unreadBorder: Color.lerp(unreadBorder, other.unreadBorder, t)!,
      chipBorder: Color.lerp(chipBorder, other.chipBorder, t)!,
      chipText: Color.lerp(chipText, other.chipText, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      snackbarSurface: Color.lerp(snackbarSurface, other.snackbarSurface, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
    );
  }
}

extension AppColorsBuildContext on BuildContext {
  AppThemeColors get appColors =>
      Theme.of(this).extension<AppThemeColors>() ?? AppThemeColors.light;
}
