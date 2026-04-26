import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_sizes.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/utils/helpers.dart';
import 'package:water_app/routing/app_routes.dart';

class PaymentSuccessOverlay {
  static void show(BuildContext context, {required double amount, required String referenceNumber}) {
    HapticFeedback.lightImpact();
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: AppColors.primary.withOpacity(0.85),
      builder: (context) {
        return _PaymentSuccessDialog(
          amount: amount,
          referenceNumber: referenceNumber,
        );
      },
    );
  }
}

class _PaymentSuccessDialog extends StatefulWidget {
  final double amount;
  final String referenceNumber;

  const _PaymentSuccessDialog({
    required this.amount,
    required this.referenceNumber,
  });

  @override
  State<_PaymentSuccessDialog> createState() => _PaymentSuccessDialogState();
}

class _PaymentSuccessDialogState extends State<_PaymentSuccessDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _controller.forward();

    // Auto dismiss after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _controller.reverse().then((_) {
          if (mounted) {
            Navigator.of(context).pop();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return ScaleTransition(
      scale: _scaleAnimation,
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.all(24),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary.withOpacity(0.95),
                AppColors.primaryContainer.withOpacity(0.95),
              ],
            ),
            borderRadius: BorderRadius.circular(AppSizes.radiusFull),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusFull),
            child: Stack(
              children: [
                // Decorative ambient background elements
                Positioned(
                  top: -60,
                  right: -60,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -40,
                  left: -40,
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      color: AppColors.primaryFixedDim.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Padding(
                      padding: const EdgeInsets.all(AppSizes.spacing2xl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Success Icon
                      Container(
                        width: AppSizes.avatarLg,
                        height: AppSizes.avatarLg,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLowest,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.secondary.withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.check_circle,
                          size: AppSizes.iconXxl,
                          color: AppColors.secondary,
                        ),
                      ),
                      const SizedBox(height: AppSizes.spacingXl),
                      Text(
                        AppStrings.paymentSuccess,
                        style: AppTextStyles.h1.copyWith(
                          color: AppColors.onPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSizes.spacingSm),
                      Text(
                        AppStrings.paymentSuccessMessage,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMd.copyWith(
                          color: AppColors.surfaceContainerHigh,
                        ),
                      ),
                      const SizedBox(height: AppSizes.spacing2xl),
                      // Glassmorphism Receipt Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSizes.spacingXl),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppSizes.radiusXl),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.15),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppStrings.totalPaid,
                                  style: AppTextStyles.bodySm.copyWith(
                                    color: AppColors.surfaceContainerHighest,
                                  ),
                                ),
                                Text(
                                  Helpers.formatCurrency(widget.amount),
                                  style: AppTextStyles.h2.copyWith(
                                    color: AppColors.onPrimary,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              color: Colors.white.withOpacity(0.15),
                              height: AppSizes.spacingXl,
                            ),
                            _ReceiptRow(
                              label: AppStrings.refNumber,
                              value: widget.referenceNumber,
                            ),
                            const SizedBox(height: AppSizes.spacingMd),
                            _ReceiptRow(
                              label: AppStrings.dateTime,
                              value: Helpers.formatDateTime(now),
                            ),
                            const SizedBox(height: AppSizes.spacingMd),
                            const _ReceiptRow(
                              label: AppStrings.paymentMethod,
                              value: AppStrings.qris,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSizes.spacing2xl),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            context.go(AppRoutes.dashboard);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.surfaceContainerLowest,
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: AppSizes.spacingLg),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            AppStrings.backToDashboard,
                            style: AppTextStyles.h3.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReceiptRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySm.copyWith(
            color: AppColors.surfaceContainerHighest,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodySm.copyWith(
            color: AppColors.onPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
