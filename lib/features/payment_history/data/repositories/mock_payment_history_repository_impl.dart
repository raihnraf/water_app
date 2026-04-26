import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/payment_history/domain/entities/balance.dart';
import 'package:water_app/features/payment_history/domain/entities/transaction.dart';
import 'package:water_app/features/payment_history/domain/repositories/payment_history_repository.dart';

class MockPaymentHistoryRepositoryImpl implements PaymentHistoryRepository {
  @override
  Future<Result<Balance>> getCurrentBalance() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const Success(
      Balance(
        currentBalance: 1850000,
        dueDate: 'Jatuh tempo 15 Okt',
        isOverdue: false,
      ),
    );
  }

  @override
  Future<Result<List<Transaction>>> getTransactions() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const Success([
      Transaction(
        id: 'tx-1',
        title: 'Tagihan Utilitas Oktober',
        subtitle: 'Diterbitkan: 01 Okt 2026',
        amount: 1850000,
        status: 'unpaid',
        statusLabel: 'BELUM DIBAYAR',
        iconName: 'receipt_long',
      ),
      Transaction(
        id: 'tx-2',
        title: 'Tagihan Utilitas September',
        subtitle: 'Diterbitkan: 01 Sep 2026',
        amount: 1750000,
        status: 'paid',
        statusLabel: 'DIBAYAR',
        iconName: 'receipt_long',
      ),
      Transaction(
        id: 'tx-3',
        title: 'Pembayaran Diterima',
        subtitle: 'Dibayar via Transfer Bank berakhiran 4092',
        amount: 1750000,
        isNegative: true,
        status: 'received',
        date: '14 Sep 2026',
        iconName: 'account_balance',
        isDimmed: true,
      ),
      Transaction(
        id: 'tx-4',
        title: 'Tagihan Utilitas Agustus',
        subtitle: 'Diterbitkan: 01 Agu 2026',
        amount: 2000000,
        status: 'paid',
        statusLabel: 'DIBAYAR',
        iconName: 'receipt_long',
      ),
    ]);
  }
}
