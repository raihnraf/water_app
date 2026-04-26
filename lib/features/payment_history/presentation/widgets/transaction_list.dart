import 'package:flutter/material.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/utils/helpers.dart';
import 'package:water_app/features/payment_history/domain/entities/transaction.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;

  const TransactionList({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        return _TransactionItem(transaction: transaction);
      },
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final Transaction transaction;

  const _TransactionItem({required this.transaction});

  Color _getStatusBgColor(String status) {
    switch (status) {
      case 'unpaid':
        return AppColors.errorContainer;
      case 'paid':
        return AppColors.secondaryContainer;
      case 'received':
        return Colors.transparent;
      default:
        return AppColors.surfaceContainerHighest;
    }
  }

  Color _getStatusTextColor(String status) {
    switch (status) {
      case 'unpaid':
        return AppColors.onErrorContainer;
      case 'paid':
        return AppColors.onSecondaryContainer;
      case 'received':
        return AppColors.onSurfaceVariant;
      default:
        return AppColors.onSurfaceVariant;
    }
  }

  Color _getAmountColor(String status, bool isNegative) {
    if (isNegative) return AppColors.secondary;
    return AppColors.onSurface;
  }

  Color _getIconBgColor(String status) {
    if (status == 'received') {
      return AppColors.primaryContainer;
    }
    return AppColors.surfaceVariant;
  }

  Color _getIconColor(String status) {
    if (status == 'received') {
      return AppColors.onPrimaryContainer;
    }
    return AppColors.onSurfaceVariant;
  }

  IconData _getIcon(String name) {
    switch (name) {
      case 'receipt_long':
        return Icons.receipt_long;
      case 'account_balance':
        return Icons.account_balance;
      default:
        return Icons.receipt;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: transaction.isDimmed ? 0.8 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.outlineVariant.withOpacity(0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryContainer.withOpacity(0.04),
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
                color: _getIconBgColor(transaction.status),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getIcon(transaction.iconName),
                color: _getIconColor(transaction.status),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction.title,
                    style: AppTextStyles.bodyMd.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    transaction.subtitle,
                    style: AppTextStyles.bodySm,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  transaction.isNegative
                      ? '-${Helpers.formatCurrency(transaction.amount)}'
                      : Helpers.formatCurrency(transaction.amount),
                  style: AppTextStyles.h3.copyWith(
                    color: _getAmountColor(
                      transaction.status,
                      transaction.isNegative,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                if (transaction.statusLabel != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusBgColor(transaction.status),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: transaction.status == 'unpaid'
                            ? AppColors.error.withOpacity(0.2)
                            : AppColors.secondary.withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (transaction.status == 'paid')
                          const Icon(
                            Icons.check,
                            size: 12,
                            color: AppColors.onSecondaryContainer,
                          ),
                        Text(
                          transaction.statusLabel!,
                          style: AppTextStyles.labelCaps.copyWith(
                            color: _getStatusTextColor(transaction.status),
                          ),
                        ),
                      ],
                    ),
                  )
                else if (transaction.date != null)
                  Text(
                    transaction.date!,
                    style: AppTextStyles.bodySm,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
