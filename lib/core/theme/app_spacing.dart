import 'dart:ui';

import 'package:flutter/material.dart';

@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 16,
    this.xl = 24,
    this.xxl = 32,
    this.cardRadius = 14,
    this.iconBoxRadius = 10,
    this.pillRadius = 999,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double cardRadius;
  final double iconBoxRadius;
  final double pillRadius;

  static const AppSpacing standard = AppSpacing();

  @override
  AppSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? cardRadius,
    double? iconBoxRadius,
    double? pillRadius,
  }) {
    return AppSpacing(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      cardRadius: cardRadius ?? this.cardRadius,
      iconBoxRadius: iconBoxRadius ?? this.iconBoxRadius,
      pillRadius: pillRadius ?? this.pillRadius,
    );
  }

  @override
  AppSpacing lerp(ThemeExtension<AppSpacing>? other, double t) {
    if (other is! AppSpacing) return this;
    return AppSpacing(
      xs: lerpDouble(xs, other.xs, t)!,
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      xl: lerpDouble(xl, other.xl, t)!,
      xxl: lerpDouble(xxl, other.xxl, t)!,
      cardRadius: lerpDouble(cardRadius, other.cardRadius, t)!,
      iconBoxRadius: lerpDouble(iconBoxRadius, other.iconBoxRadius, t)!,
      pillRadius: lerpDouble(pillRadius, other.pillRadius, t)!,
    );
  }
}

extension AppSpacingBuildContext on BuildContext {
  AppSpacing get appSpacing =>
      Theme.of(this).extension<AppSpacing>() ?? AppSpacing.standard;
}
