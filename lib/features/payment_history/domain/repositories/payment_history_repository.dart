import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/payment_history/domain/entities/balance.dart';
import 'package:hello_vibe/features/payment_history/domain/entities/transaction.dart';

abstract class PaymentHistoryRepository {
  Future<Result<Balance>> getCurrentBalance();
  Future<Result<List<Transaction>>> getTransactions();
}
