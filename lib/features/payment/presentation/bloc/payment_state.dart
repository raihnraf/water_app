import 'package:equatable/equatable.dart';
import 'package:water_app/features/payment/domain/entities/bill.dart';

enum PaymentStatus { initial, loading, success, error }

class PaymentState extends Equatable {
  final Bill? bill;
  final PaymentStatus status;
  final bool isPaying;
  final String? errorMessage;
  final String? referenceNumber;
  final bool paymentCompleted;

  const PaymentState({
    this.bill,
    this.status = PaymentStatus.initial,
    this.isPaying = false,
    this.errorMessage,
    this.referenceNumber,
    this.paymentCompleted = false,
  });

  PaymentState copyWith({
    Bill? bill,
    PaymentStatus? status,
    bool? isPaying,
    String? errorMessage,
    String? referenceNumber,
    bool? paymentCompleted,
  }) {
    return PaymentState(
      bill: bill ?? this.bill,
      status: status ?? this.status,
      isPaying: isPaying ?? this.isPaying,
      errorMessage: errorMessage,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      paymentCompleted: paymentCompleted ?? this.paymentCompleted,
    );
  }

  @override
  List<Object?> get props => [bill, status, isPaying, errorMessage, referenceNumber, paymentCompleted];
}
