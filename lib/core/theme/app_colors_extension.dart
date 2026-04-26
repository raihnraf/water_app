import 'package:flutter/material.dart';

/// ThemeExtension for custom app colors.
///
/// This enables runtime theme swapping, test-time injection,
/// and accessibility-aware color schemes.
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  // Primary
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color primaryFixed;

  // Secondary
  final Color secondary;
  final Color onSecondary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;

  // Tertiary
  final Color tertiary;
  final Color onTertiary;

  // Error
  final Color error;
  final Color onError;
  final Color errorContainer;

  // Surface
  final Color surface;
  final Color onSurface;
  final Color surfaceVariant;
  final Color onSurfaceVariant;
  final Color surfaceContainer;

  // Background
  final Color background;
  final Color onBackground;

  // Outline
  final Color outline;
  final Color outlineVariant;

  // Semantic
  final Color success;

  const AppColorsExtension({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.primaryFixed,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.tertiary,
    required this.onTertiary,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.surface,
    required this.onSurface,
    required this.surfaceVariant,
    required this.onSurfaceVariant,
    required this.surfaceContainer,
    required this.background,
    required this.onBackground,
    required this.outline,
    required this.outlineVariant,
    required this.success,
  });

  /// Light theme colors
  static const AppColorsExtension light = AppColorsExtension(
    primary: Color(0xFF001e40),
    onPrimary: Color(0xFFffffff),
    primaryContainer: Color(0xFF003366),
    onPrimaryContainer: Color(0xFF799dd6),
    primaryFixed: Color(0xFFd5e3ff),
    secondary: Color(0xFF00696b),
    onSecondary: Color(0xFFffffff),
    secondaryContainer: Color(0xFF56f5f8),
    onSecondaryContainer: Color(0xFF006e70),
    tertiary: Color(0xFF1b1f21),
    onTertiary: Color(0xFFffffff),
    error: Color(0xFFba1a1a),
    onError: Color(0xFFffffff),
    errorContainer: Color(0xFFffdad6),
    surface: Color(0xFFf9f9ff),
    onSurface: Color(0xFF111c2c),
    surfaceVariant: Color(0xFFd8e3fa),
    onSurfaceVariant: Color(0xFF43474f),
    surfaceContainer: Color(0xFFe7eeff),
    background: Color(0xFFf9f9ff),
    onBackground: Color(0xFF111c2c),
    outline: Color(0xFF737780),
    outlineVariant: Color(0xFFc3c6d1),
    success: Color(0xFF00696b),
  );

  /// Dark theme colors
  static const AppColorsExtension dark = AppColorsExtension(
    primary: Color(0xFFa7c8ff),
    onPrimary: Color(0xFF003061),
    primaryContainer: Color(0xFF004689),
    onPrimaryContainer: Color(0xFFd5e3ff),
    primaryFixed: Color(0xFFd5e3ff),
    secondary: Color(0xFF4cdadb),
    onSecondary: Color(0xFF003738),
    secondaryContainer: Color(0xFF004f51),
    onSecondaryContainer: Color(0xFF56f5f8),
    tertiary: Color(0xFFc4c7c9),
    onTertiary: Color(0xFF2d3133),
    error: Color(0xFFffb4ab),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000a),
    surface: Color(0xFF111c2c),
    onSurface: Color(0xFFebf1ff),
    surfaceVariant: Color(0xFF43474f),
    onSurfaceVariant: Color(0xFFc3c6d1),
    surfaceContainer: Color(0xFF263142),
    background: Color(0xFF111c2c),
    onBackground: Color(0xFFebf1ff),
    outline: Color(0xFF8d9199),
    outlineVariant: Color(0xFF43474f),
    success: Color(0xFF4cdadb),
  );

  @override
  AppColorsExtension copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? primaryFixed,
    Color? secondary,
    Color? onSecondary,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? tertiary,
    Color? onTertiary,
    Color? error,
    Color? onError,
    Color? errorContainer,
    Color? surface,
    Color? onSurface,
    Color? surfaceVariant,
    Color? onSurfaceVariant,
    Color? surfaceContainer,
    Color? background,
    Color? onBackground,
    Color? outline,
    Color? outlineVariant,
    Color? success,
  }) {
    return AppColorsExtension(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      primaryFixed: primaryFixed ?? this.primaryFixed,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      onSecondaryContainer: onSecondaryContainer ?? this.onSecondaryContainer,
      tertiary: tertiary ?? this.tertiary,
      onTertiary: onTertiary ?? this.onTertiary,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      errorContainer: errorContainer ?? this.errorContainer,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      success: success ?? this.success,
    );
  }

  @override
  AppColorsExtension lerp(AppColorsExtension? other, double t) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer: Color.lerp(primaryContainer, other.primaryContainer, t)!,
      onPrimaryContainer: Color.lerp(onPrimaryContainer, other.onPrimaryContainer, t)!,
      primaryFixed: Color.lerp(primaryFixed, other.primaryFixed, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      secondaryContainer: Color.lerp(secondaryContainer, other.secondaryContainer, t)!,
      onSecondaryContainer: Color.lerp(onSecondaryContainer, other.onSecondaryContainer, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      onTertiary: Color.lerp(onTertiary, other.onTertiary, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      onSurfaceVariant: Color.lerp(onSurfaceVariant, other.onSurfaceVariant, t)!,
      surfaceContainer: Color.lerp(surfaceContainer, other.surfaceContainer, t)!,
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
      success: Color.lerp(success, other.success, t)!,
    );
  }
}