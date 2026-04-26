import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// ThemeExtension for custom app sizes and spacing.
///
/// This enables runtime theme swapping, test-time injection,
/// and accessibility-aware size scaling.
@immutable
class AppSizesExtension extends ThemeExtension<AppSizesExtension> {
  final double padding;
  final double spacingXs;
  final double spacingSm;
  final double spacingMd;
  final double spacingLg;
  final double spacingXl;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusXl;
  final double iconSm;
  final double iconMd;
  final double iconLg;
  final double avatarSm;
  final double avatarMd;
  final double avatarLg;

  const AppSizesExtension({
    required this.padding,
    required this.spacingXs,
    required this.spacingSm,
    required this.spacingMd,
    required this.spacingLg,
    required this.spacingXl,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusXl,
    required this.iconSm,
    required this.iconMd,
    required this.iconLg,
    required this.avatarSm,
    required this.avatarMd,
    required this.avatarLg,
  });

  /// Standard size configuration
  static const AppSizesExtension standard = AppSizesExtension(
    padding: 20,
    spacingXs: 4,
    spacingSm: 8,
    spacingMd: 12,
    spacingLg: 16,
    spacingXl: 24,
    radiusSm: 4,
    radiusMd: 8,
    radiusLg: 12,
    radiusXl: 20,
    iconSm: 16,
    iconMd: 24,
    iconLg: 32,
    avatarSm: 40,
    avatarMd: 56,
    avatarLg: 72,
  );

  /// Accessibility-friendly larger sizes
  static const AppSizesExtension accessible = AppSizesExtension(
    padding: 28,
    spacingXs: 6,
    spacingSm: 12,
    spacingMd: 16,
    spacingLg: 20,
    spacingXl: 32,
    radiusSm: 6,
    radiusMd: 10,
    radiusLg: 16,
    radiusXl: 24,
    iconSm: 20,
    iconMd: 28,
    iconLg: 40,
    avatarSm: 48,
    avatarMd: 64,
    avatarLg: 88,
  );

  @override
  AppSizesExtension copyWith({
    double? padding,
    double? spacingXs,
    double? spacingSm,
    double? spacingMd,
    double? spacingLg,
    double? spacingXl,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusXl,
    double? iconSm,
    double? iconMd,
    double? iconLg,
    double? avatarSm,
    double? avatarMd,
    double? avatarLg,
  }) {
    return AppSizesExtension(
      padding: padding ?? this.padding,
      spacingXs: spacingXs ?? this.spacingXs,
      spacingSm: spacingSm ?? this.spacingSm,
      spacingMd: spacingMd ?? this.spacingMd,
      spacingLg: spacingLg ?? this.spacingLg,
      spacingXl: spacingXl ?? this.spacingXl,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusXl: radiusXl ?? this.radiusXl,
      iconSm: iconSm ?? this.iconSm,
      iconMd: iconMd ?? this.iconMd,
      iconLg: iconLg ?? this.iconLg,
      avatarSm: avatarSm ?? this.avatarSm,
      avatarMd: avatarMd ?? this.avatarMd,
      avatarLg: avatarLg ?? this.avatarLg,
    );
  }

  @override
  AppSizesExtension lerp(AppSizesExtension? other, double t) {
    if (other is! AppSizesExtension) return this;
    return AppSizesExtension(
      padding: lerpDouble(padding, other.padding, t)!,
      spacingXs: lerpDouble(spacingXs, other.spacingXs, t)!,
      spacingSm: lerpDouble(spacingSm, other.spacingSm, t)!,
      spacingMd: lerpDouble(spacingMd, other.spacingMd, t)!,
      spacingLg: lerpDouble(spacingLg, other.spacingLg, t)!,
      spacingXl: lerpDouble(spacingXl, other.spacingXl, t)!,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t)!,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t)!,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t)!,
      radiusXl: lerpDouble(radiusXl, other.radiusXl, t)!,
      iconSm: lerpDouble(iconSm, other.iconSm, t)!,
      iconMd: lerpDouble(iconMd, other.iconMd, t)!,
      iconLg: lerpDouble(iconLg, other.iconLg, t)!,
      avatarSm: lerpDouble(avatarSm, other.avatarSm, t)!,
      avatarMd: lerpDouble(avatarMd, other.avatarMd, t)!,
      avatarLg: lerpDouble(avatarLg, other.avatarLg, t)!,
    );
  }
}