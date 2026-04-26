import 'package:flutter/material.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_sizes.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/utils/helpers.dart';
import 'package:water_app/core/widgets/app_card.dart';
import 'package:water_app/core/widgets/decorative_blob.dart';
import 'package:water_app/features/payment_history/domain/entities/balance.dart';

class BalanceCard extends StatelessWidget {
  final Balance balance;
  final VoidCallback onPayNow;

  const BalanceCard({
    super.key,
    required this.balance,
    required this.onPayNow,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSizes.spacingXl),
          color: AppColors.surface,
          borderOpacity: 0.5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.currentBalance.toUpperCase(),
                style: AppTextStyles.labelCaps.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Text(
                    Helpers.formatCurrency(balance.currentBalance),
                    style: AppTextStyles.h1,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.info,
                        size: 16,
                        color: AppColors.error,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        Helpers.formatDate(balance.dueDate),
                        style: AppTextStyles.bodySm.copyWith(
                          color: AppColors.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onPayNow,
                  icon: const Icon(Icons.payments),
                  label: Text(AppStrings.payNow.toUpperCase()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: AppTextStyles.labelCaps.copyWith(
                      color: AppColors.onPrimary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Decorative blur
        const Positioned(
          top: -40,
          right: -40,
          child: DecorativeBlob(
            color: AppColors.primaryFixed50,
            size: 128,
          ),
        ),
      ],
    );
  }
}
