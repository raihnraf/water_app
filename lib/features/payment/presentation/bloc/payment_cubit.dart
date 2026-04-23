import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/payment/domain/entities/bill.dart';
import 'package:hello_vibe/features/payment/domain/repositories/payment_repository.dart';
import 'package:hello_vibe/features/payment/presentation/bloc/payment_state.dart';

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

  Future<bool> pay() async {
    if (state.bill == null) return false;
    emit(state.copyWith(isPaying: true));
    final result = await _repository.processPayment(state.bill!.id);
    emit(state.copyWith(isPaying: false));
    switch (result) {
      case Success<bool>():
        return result.data;
      case Error<bool>():
        return false;
    }
  }
}
