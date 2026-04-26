import 'package:flutter/material.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_sizes.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';

class ErrorRetryView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorRetryView({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.spacingXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              size: AppSizes.iconXl,
              color: AppColors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSizes.spacingLg),
            Text(
              message,
              style: AppTextStyles.bodyMd,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppSizes.spacingLg),
              ElevatedButton.icon(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.spacingXl,
                    vertical: AppSizes.spacingMd,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                  ),
                  elevation: 0,
                ),
                icon: const Icon(Icons.refresh, size: AppSizes.iconMd),
                label: const Text(AppStrings.retryLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
