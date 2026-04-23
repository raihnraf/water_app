import 'package:equatable/equatable.dart';
import 'package:hello_vibe/features/payment_history/domain/entities/balance.dart';
import 'package:hello_vibe/features/payment_history/domain/entities/transaction.dart';

enum PaymentHistoryStatus { initial, loading, success, error }

class PaymentHistoryState extends Equatable {
  final PaymentHistoryStatus status;
  final Balance? balance;
  final List<Transaction> transactions;
  final String? errorMessage;

  const PaymentHistoryState({
    this.status = PaymentHistoryStatus.initial,
    this.balance,
    this.transactions = const [],
    this.errorMessage,
  });

  PaymentHistoryState copyWith({
    PaymentHistoryStatus? status,
    Balance? balance,
    List<Transaction>? transactions,
    String? errorMessage,
  }) {
    return PaymentHistoryState(
      status: status ?? this.status,
      balance: balance ?? this.balance,
      transactions: transactions ?? this.transactions,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, balance, transactions, errorMessage];
}
