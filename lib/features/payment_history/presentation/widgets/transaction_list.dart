import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_strings.dart';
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
        return _TransactionItem(
          key: ValueKey('transaction_${transaction.id}'),
          transaction: transaction,
        );
      },
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final Transaction transaction;

  const _TransactionItem({
    super.key,
    required this.transaction,
  });

  bool get _isNegative => transaction.status == TransactionStatus.received;

  bool get _isDimmed => transaction.status == TransactionStatus.received;

  String get _subtitle {
    if (transaction.date != null) {
      return 'Diterbitkan: ${DateFormat('dd MMM yyyy', 'id_ID').format(transaction.date!)}';
    }
    return '';
  }

  Color _getStatusBgColor(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.unpaid:
        return AppColors.errorContainer;
      case TransactionStatus.paid:
        return AppColors.secondaryContainer;
      case TransactionStatus.received:
        return Colors.transparent;
    }
  }

  Color _getStatusTextColor(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.unpaid:
        return AppColors.onErrorContainer;
      case TransactionStatus.paid:
        return AppColors.onSecondaryContainer;
      case TransactionStatus.received:
        return AppColors.onSurfaceVariant;
    }
  }

  Color _getAmountColor() {
    if (_isNegative) return AppColors.secondary;
    return AppColors.onSurface;
  }

  Color _getIconBgColor(TransactionStatus status) {
    if (status == TransactionStatus.received) {
      return AppColors.primaryContainer;
    }
    return AppColors.surfaceVariant;
  }

  Color _getIconColor(TransactionStatus status) {
    if (status == TransactionStatus.received) {
      return AppColors.onPrimaryContainer;
    }
    return AppColors.onSurfaceVariant;
  }

  IconData _getIcon(TransactionStatus status) {
    if (status == TransactionStatus.received) {
      return Icons.account_balance;
    }
    return Icons.receipt_long;
  }

  String _statusLabel(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.unpaid:
        return AppStrings.unpaid;
      case TransactionStatus.paid:
        return AppStrings.paid;
      case TransactionStatus.received:
        return AppStrings.received;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: _isDimmed ? 0.8 : 1.0,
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
                _getIcon(transaction.status),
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
                    _subtitle,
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
                  _isNegative
                      ? '-${Helpers.formatCurrency(transaction.amount)}'
                      : Helpers.formatCurrency(transaction.amount),
                  style: AppTextStyles.h3.copyWith(
                    color: _getAmountColor(),
                  ),
                ),
                const SizedBox(height: 4),
                if (transaction.status != TransactionStatus.received)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusBgColor(transaction.status),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: transaction.status == TransactionStatus.unpaid
                            ? AppColors.error.withOpacity(0.2)
                            : AppColors.secondary.withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (transaction.status == TransactionStatus.paid)
                          const Icon(
                            Icons.check,
                            size: 12,
                            color: AppColors.onSecondaryContainer,
                          ),
                        Text(
                          _statusLabel(transaction.status),
                          style: AppTextStyles.labelCaps.copyWith(
                            color: _getStatusTextColor(transaction.status),
                          ),
                        ),
                      ],
                    ),
                  )
                else if (transaction.date != null)
                  Text(
                    Helpers.formatDate(transaction.date!),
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
