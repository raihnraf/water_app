import 'package:equatable/equatable.dart';
import 'package:hello_vibe/features/payment/domain/entities/bill.dart';

enum PaymentStatus { initial, loading, success, error }

class PaymentState extends Equatable {
  final Bill? bill;
  final PaymentStatus status;
  final bool isPaying;
  final String? errorMessage;

  const PaymentState({
    this.bill,
    this.status = PaymentStatus.initial,
    this.isPaying = false,
    this.errorMessage,
  });

  PaymentState copyWith({
    Bill? bill,
    PaymentStatus? status,
    bool? isPaying,
    String? errorMessage,
  }) {
    return PaymentState(
      bill: bill ?? this.bill,
      status: status ?? this.status,
      isPaying: isPaying ?? this.isPaying,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [bill, status, isPaying, errorMessage];
}
