import 'package:flutter/material.dart';
import 'package:water_app/core/constants/app_colors.dart';

class AppSizes {
  AppSizes._();

  // Spacing scale
  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacingMd = 12;
  static const double spacingLg = 16;
  static const double spacingXl = 24;
  static const double spacing2xl = 32;
  static const double spacing3xl = 48;

  // Border radius
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
  static const double radiusFull = 32;

  // Icon sizes
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;
  static const double iconXl = 40;
  static const double iconXxl = 48;

  // Avatar sizes
  static const double avatarSm = 32;
  static const double avatarMd = 48;
  static const double avatarLg = 80;

  // Button sizes
  static const double buttonHeight = 56;
  static const double buttonCaptureSize = 80;

  // Divider
  static const double dividerThickness = 1;
  static const double dividerHeight = 48;

  // Font sizes (for overrides beyond AppTextStyles)
  static const double fontSizeDisplay = 36;
  static const double fontSizeHeadline = 22;
  static const double fontSizeCaption = 12;
  static const double fontSizeSmall = 11;

  // Card/Container sizes
  static const double cardPadding = 16;
  static const double cardElevationBlur = 20;
  static const double cardShadowOffset = 4;

  // Scan line
  static const double scanLineWidth = 3;

  // Misc
  static const double avatarEditButtonSize = 32;
  static const double avatarEditIconSize = 16;
  static const double settingsIconContainer = 40;

  // Box shadows
  static const BoxShadow shadowSm = BoxShadow(
    color: AppColors.primaryContainer08,
    blurRadius: 20,
    offset: Offset(0, 4),
  );

  static const BoxShadow shadowMd = BoxShadow(
    color: AppColors.primaryContainer15,
    blurRadius: 30,
    offset: Offset(0, 8),
  );

  static const BoxShadow shadowLg = BoxShadow(
    color: AppColors.primaryContainer15,
    blurRadius: 40,
    offset: Offset(0, 12),
  );
}
