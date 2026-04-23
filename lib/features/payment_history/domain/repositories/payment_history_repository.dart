import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/payment_history/domain/entities/balance.dart';
import 'package:water_app/features/payment_history/domain/entities/transaction.dart';

abstract class PaymentHistoryRepository {
  Future<Result<Balance>> getCurrentBalance();
  Future<Result<List<Transaction>>> getTransactions();
}
