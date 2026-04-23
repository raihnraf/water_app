import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hello_vibe/injection_container.dart';
import 'package:hello_vibe/core/constants/app_colors.dart';
import 'package:hello_vibe/core/constants/app_strings.dart';
import 'package:hello_vibe/core/constants/app_text_styles.dart';
import 'package:hello_vibe/core/widgets/main_app_bar.dart';
import 'package:hello_vibe/features/payment_history/presentation/bloc/payment_history_cubit.dart';
import 'package:hello_vibe/features/payment_history/presentation/bloc/payment_history_state.dart';
import 'package:hello_vibe/features/payment_history/presentation/widgets/balance_card.dart';
import 'package:hello_vibe/features/payment_history/presentation/widgets/transaction_list.dart';
import 'package:hello_vibe/routing/app_routes.dart';

class PaymentHistoryPage extends StatelessWidget {
  const PaymentHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PaymentHistoryCubit>()..loadPaymentHistory(),
      child: const _PaymentHistoryView(),
    );
  }
}

class _PaymentHistoryView extends StatelessWidget {
  const _PaymentHistoryView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(),
      body: BlocBuilder<PaymentHistoryCubit, PaymentHistoryState>(
        builder: (context, state) {
          if (state.status == PaymentHistoryStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == PaymentHistoryStatus.error) {
            return Center(
              child: Text(
                state.errorMessage ?? AppStrings.errorGeneric,
                style: AppTextStyles.bodyMd,
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Page Header
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.paymentHistoryTitle,
                          style: AppTextStyles.h2,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppStrings.paymentHistorySubtitle,
                          style: AppTextStyles.bodySm,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Balance Card
                    if (state.balance != null)
                      BalanceCard(
                        balance: state.balance!,
                        onPayNow: () {
                          context.push(AppRoutes.payment);
                        },
                      ),
                    const SizedBox(height: 32),
                    // Filters
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.recentTransactions,
                          style: AppTextStyles.h3.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: AppColors.outlineVariant,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    'Okt 2023',
                                    style: AppTextStyles.bodySm.copyWith(
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.expand_more,
                                    size: 18,
                                    color: AppColors.outlineVariant,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: AppColors.outlineVariant,
                                ),
                              ),
                              child: const Icon(
                                Icons.tune,
                                size: 20,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Transaction List
                    TransactionList(transactions: state.transactions),
                    const SizedBox(height: 16),
                    // Load More
                    Center(
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          AppStrings.loadMoreTransactions,
                          style: AppTextStyles.labelCaps.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 100),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
