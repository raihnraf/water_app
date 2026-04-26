import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/payment/domain/entities/bill.dart';
import 'package:water_app/features/payment/domain/repositories/payment_repository.dart';
import 'package:water_app/features/payment/presentation/bloc/payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  final PaymentRepository _repository;

  PaymentCubit(this._repository) : super(const PaymentState());

  Future<void> loadBill() async {
    emit(state.copyWith(status: PaymentStatus.loading));
    final result = await _repository.getCurrentBill();
    switch (result) {
      case Success<Bill>():
        emit(state.copyWith(status: PaymentStatus.success, bill: result.data));
      case Error<Bill>():
        emit(state.copyWith(
          status: PaymentStatus.error,
          errorMessage: result.failure.message,
        ));
    }
  }

  Future<void> pay() async {
    if (state.bill == null) return;
    emit(state.copyWith(isPaying: true));
    final result = await _repository.processPayment(state.bill!.id);
    switch (result) {
      case Success<bool>():
        final refNumber = _generateReferenceNumber();
        emit(state.copyWith(
          isPaying: false,
          referenceNumber: refNumber,
          paymentCompleted: true,
        ));
      case Error<bool>():
        emit(state.copyWith(
          isPaying: false,
          errorMessage: result.failure.message,
        ));
    }
  }

  void resetPaymentCompleted() {
    emit(state.copyWith(paymentCompleted: false));
  }

  String _generateReferenceNumber() {
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString().substring(6);
    final random = Random().nextInt(900) + 100;
    return 'TRX-$timestamp$random';
  }
}
