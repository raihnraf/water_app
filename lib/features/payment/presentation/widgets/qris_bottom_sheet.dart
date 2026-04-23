import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/core/constants/app_colors.dart';
import 'package:hello_vibe/core/constants/app_strings.dart';
import 'package:hello_vibe/core/constants/app_text_styles.dart';
import 'package:hello_vibe/core/utils/helpers.dart';
import 'package:hello_vibe/core/widgets/app_bottom_sheet.dart';
import 'package:hello_vibe/features/payment/presentation/bloc/payment_cubit.dart';
import 'package:hello_vibe/features/payment/presentation/widgets/payment_success_overlay.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrisBottomSheet {
  static void show(BuildContext context) {
    HapticFeedback.mediumImpact();
    final bill = context.read<PaymentCubit>().state.bill;
    if (bill == null) return;

    AppBottomSheet.show(
      context: context,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.scanToPay,
              style: AppTextStyles.h2.copyWith(color: AppColors.primary),
            ),
            const SizedBox(height: 4),
            Text(
              AppStrings.scanToPaySubtitle,
              style: AppTextStyles.bodySm,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            // QR Card
            Container(
              width: 260,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.surfaceContainerHighest,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryContainer.withOpacity(0.04),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // QRIS Logo Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'QR',
                        style: AppTextStyles.h3.copyWith(
                          color: const Color(0xFFED1C24),
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                        ),
                      ),
                      Text(
                        'IS',
                        style: AppTextStyles.h3.copyWith(
                          color: const Color(0xFF00529C),
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(
                    color: AppColors.surfaceContainerHighest,
                  ),
                  const SizedBox(height: 12),
                  // QR Code
                  Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: QrImageView(
                      data: 'MOCK-QRIS-TKR-${bill.id}',
                      version: QrVersions.auto,
                      size: 180,
                      padding: const EdgeInsets.all(12),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppStrings.amount,
                    style: AppTextStyles.bodySm,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    Helpers.formatCurrency(bill.amount),
                    style: AppTextStyles.h2.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _onPayPressed(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  AppStrings.confirmPayment,
                  style: AppTextStyles.button,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  static Future<void> _onPayPressed(BuildContext context) async {
    final cubit = context.read<PaymentCubit>();
    final success = await cubit.pay();
    if (success && context.mounted) {
      Navigator.of(context).pop();
      PaymentSuccessOverlay.show(context);
    }
  }
}
