import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/utils/helpers.dart';
import 'package:water_app/core/widgets/app_bottom_sheet.dart';
import 'package:water_app/features/payment/presentation/bloc/payment_cubit.dart';
import 'package:water_app/features/payment/presentation/bloc/payment_state.dart';
import 'package:water_app/features/payment/presentation/widgets/payment_success_overlay.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrisBottomSheet {
  static void show(BuildContext context) {
    HapticFeedback.mediumImpact();
    final bill = context.read<PaymentCubit>().state.bill;
    if (bill == null) return;

    AppBottomSheet.show(
      context: context,
      child: BlocListener<PaymentCubit, PaymentState>(
        listener: (context, state) {
          if (state.paymentCompleted) {
            context.read<PaymentCubit>().resetPaymentCompleted();
            Navigator.of(context).pop();
            if (context.mounted) {
              PaymentSuccessOverlay.show(
                context,
                amount: bill.amount,
                referenceNumber: state.referenceNumber ?? 'N/A',
              );
            }
          }
        },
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
                child: ElevatedButton.icon(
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
                  icon: BlocBuilder<PaymentCubit, PaymentState>(
                    builder: (context, state) {
                      if (state.isPaying) {
                        return const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        );
                      }
                      return const Icon(Icons.check_circle, size: 20);
                    },
                  ),
                  label: BlocBuilder<PaymentCubit, PaymentState>(
                    builder: (context, state) {
                      return Text(
                        state.isPaying ? AppStrings.processing : AppStrings.confirmPayment,
                        style: AppTextStyles.button,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  static void _onPayPressed(BuildContext context) {
    HapticFeedback.mediumImpact();
    context.read<PaymentCubit>().pay();
  }
}
