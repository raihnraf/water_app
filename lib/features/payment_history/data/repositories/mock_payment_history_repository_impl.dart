import 'package:hello_vibe/core/errors/failures.dart';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/payment_history/domain/entities/balance.dart';
import 'package:hello_vibe/features/payment_history/domain/entities/transaction.dart';
import 'package:hello_vibe/features/payment_history/domain/repositories/payment_history_repository.dart';

class MockPaymentHistoryRepositoryImpl implements PaymentHistoryRepository {
  @override
  Future<Result<Balance>> getCurrentBalance() async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return const Success(
        Balance(
          currentBalance: 'Rp1.850.000',
          dueDate: 'Jatuh tempo 15 Okt',
          isOverdue: false,
        ),
      );
    } catch (e) {
      return const Error(ServerFailure('Gagal memuat saldo'));
    }
  }

  @override
  Future<Result<List<Transaction>>> getTransactions() async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      return const Success([
        Transaction(
          id: 'tx-1',
          title: 'Tagihan Utilitas Oktober',
          subtitle: 'Diterbitkan: 01 Okt 2023',
          amount: 'Rp1.850.000',
          status: 'unpaid',
          statusLabel: 'BELUM DIBAYAR',
          iconName: 'receipt_long',
        ),
        Transaction(
          id: 'tx-2',
          title: 'Tagihan Utilitas September',
          subtitle: 'Diterbitkan: 01 Sep 2023',
          amount: 'Rp1.750.000',
          status: 'paid',
          statusLabel: 'DIBAYAR',
          iconName: 'receipt_long',
        ),
        Transaction(
          id: 'tx-3',
          title: 'Pembayaran Diterima',
          subtitle: 'Dibayar via Transfer Bank berakhiran 4092',
          amount: '-Rp1.750.000',
          isNegative: true,
          status: 'received',
          date: '14 Sep 2023',
          iconName: 'account_balance',
          isDimmed: true,
        ),
        Transaction(
          id: 'tx-4',
          title: 'Tagihan Utilitas Agustus',
          subtitle: 'Diterbitkan: 01 Agu 2023',
          amount: 'Rp2.000.000',
          status: 'paid',
          statusLabel: 'DIBAYAR',
          iconName: 'receipt_long',
        ),
      ]);
    } catch (e) {
      return const Error(ServerFailure('Gagal memuat transaksi'));
    }
  }
}
