import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/payment_history/domain/entities/balance.dart';
import 'package:water_app/features/payment_history/domain/entities/transaction.dart';
import 'package:water_app/features/payment_history/domain/repositories/payment_history_repository.dart';

class MockPaymentHistoryRepositoryImpl implements PaymentHistoryRepository {
  @override
  Future<Result<Balance>> getCurrentBalance() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Success(
      Balance(
        currentBalance: 1850000,
        dueDate: DateTime(2026, 10, 15),
        isOverdue: false,
      ),
    );
  }

  @override
  Future<Result<List<Transaction>>> getTransactions() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return Success([
      Transaction(
        id: 'tx-1',
        title: 'Tagihan Utilitas Oktober',
        amount: 1850000,
        status: TransactionStatus.unpaid,
        date: DateTime(2026, 10, 1),
      ),
      Transaction(
        id: 'tx-2',
        title: 'Tagihan Utilitas September',
        amount: 1750000,
        status: TransactionStatus.paid,
        date: DateTime(2026, 9, 1),
      ),
      Transaction(
        id: 'tx-3',
        title: 'Pembayaran Diterima',
        amount: 1750000,
        status: TransactionStatus.received,
        date: DateTime(2026, 9, 14),
      ),
      Transaction(
        id: 'tx-4',
        title: 'Tagihan Utilitas Agustus',
        amount: 2000000,
        status: TransactionStatus.paid,
        date: DateTime(2026, 8, 1),
      ),
    ]);
  }
}
