import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/core/constants/app_colors.dart';
import 'package:hello_vibe/core/constants/app_strings.dart';
import 'package:hello_vibe/core/constants/app_text_styles.dart';
import 'package:hello_vibe/core/utils/helpers.dart';
import 'package:hello_vibe/core/widgets/loading_indicator.dart';
import 'package:hello_vibe/features/payment/presentation/bloc/payment_cubit.dart';
import 'package:hello_vibe/features/payment/presentation/bloc/payment_state.dart';
import 'package:hello_vibe/features/payment/presentation/widgets/qris_bottom_sheet.dart';
import 'package:hello_vibe/injection_container.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PaymentCubit>()..loadBill(),
      child: const _PaymentView(),
    );
  }
}

class _PaymentView extends StatelessWidget {
  const _PaymentView();

  void _showQrisSheet(BuildContext context) {
    HapticFeedback.mediumImpact();
    QrisBottomSheet.show(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            backgroundColor: AppColors.surface.withOpacity(0.9),
            surfaceTintColor: Colors.transparent,
            title: Text(
              AppStrings.appName,
              style: AppTextStyles.h3.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
            centerTitle: true,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.outlineVariant.withOpacity(0.3),
                  ),
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://i.pravatar.cc/150?img=5',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.person,
                      color: AppColors.outline,
                    ),
                  ),
                ),
              ),
            ),
            leadingWidth: 56,
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                color: AppColors.primary,
                onPressed: () {},
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.paymentTitle,
                            style: AppTextStyles.h2.copyWith(color: AppColors.primary),
                          ),
                          const SizedBox(height: 4),
                          BlocBuilder<PaymentCubit, PaymentState>(
                            builder: (context, state) {
                              final bill = state.bill;
                              if (bill == null) return const SizedBox.shrink();
                              return Text(
                                '${AppStrings.paymentSubtitle}: ${bill.period}',
                                style: AppTextStyles.bodySm,
                                overflow: TextOverflow.ellipsis,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    BlocBuilder<PaymentCubit, PaymentState>(
                      builder: (context, state) {
                        final bill = state.bill;
                        if (bill == null) return const SizedBox.shrink();
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: bill.isPaid
                                ? AppColors.secondaryContainer.withOpacity(0.3)
                                : AppColors.errorContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                            child: Text(
                              bill.isPaid ? AppStrings.billPaid : AppStrings.billUnpaid,
                              style: AppTextStyles.labelCaps.copyWith(
                                color: bill.isPaid ? AppColors.secondary : AppColors.onErrorContainer,
                              ),
                            ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                BlocBuilder<PaymentCubit, PaymentState>(
                  builder: (context, state) {
                    if (state.status == PaymentStatus.loading) {
                      return const SizedBox(
                        height: 400,
                        child: LoadingIndicator(),
                      );
                    }
                    if (state.status == PaymentStatus.error) {
                      return Center(
                        child: Text(
                          state.errorMessage ?? AppStrings.errorGeneric,
                          style: AppTextStyles.bodyMd,
                        ),
                      );
                    }
                    final bill = state.bill;
                    if (bill == null) return const SizedBox.shrink();

                    return Column(
                      children: [
                        // Bill Summary Card
                        _BillSummaryCard(bill: bill),
                        const SizedBox(height: 16),
                        // Usage Info Card
                        _UsageInfoCard(usage: bill.usage),
                        const SizedBox(height: 24),
                        // Pay Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: state.isPaying
                                ? null
                                : () => _showQrisSheet(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.secondary,
                              foregroundColor: AppColors.onSecondary,
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            icon: state.isPaying
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.qr_code, size: 20),
                            label: Text(
                              state.isPaying ? 'Memproses...' : AppStrings.payNow,
                              style: AppTextStyles.button.copyWith(
                                color: AppColors.onSecondary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _BillSummaryCard extends StatelessWidget {
  final dynamic bill;

  const _BillSummaryCard({required this.bill});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.outlineVariant.withOpacity(0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryContainer.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative subtle shape
          Positioned(
            top: -40,
            right: -40,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.totalAmountDue,
                style: AppTextStyles.bodySm,
              ),
              const SizedBox(height: 8),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  Helpers.formatCurrency(bill.amount),
                  style: AppTextStyles.h1.copyWith(color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 16),
              const Divider(
                color: AppColors.surfaceContainerHighest,
              ),
              const SizedBox(height: 12),
              _BillRow(
                label: AppStrings.dueDate,
                value: Helpers.formatDate(bill.dueDate),
                isHighlight: true,
              ),
              const SizedBox(height: 12),
              const Divider(
                color: AppColors.surfaceContainerHighest,
              ),
              const SizedBox(height: 12),
              const _BillRow(
                label: AppStrings.customerId,
                value: 'TKR-9827364',
                isHighlight: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UsageInfoCard extends StatelessWidget {
  final double usage;

  const _UsageInfoCard({required this.usage});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.outlineVariant.withOpacity(0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryContainer.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.water_drop,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.usageThisMonth.toUpperCase(),
                  style: AppTextStyles.labelCaps,
                ),
                const SizedBox(height: 4),
                Text(
                  '${usage.toStringAsFixed(0)} ${AppStrings.cubicMeter}',
                  style: AppTextStyles.h3.copyWith(color: AppColors.primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BillRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isHighlight;

  const _BillRow({
    required this.label,
    required this.value,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySm,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodyMd.copyWith(
              fontWeight: FontWeight.w600,
              color: isHighlight ? AppColors.error : AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
