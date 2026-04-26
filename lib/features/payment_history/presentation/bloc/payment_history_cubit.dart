import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/payment_history/domain/entities/balance.dart';
import 'package:water_app/features/payment_history/domain/entities/transaction.dart';
import 'package:water_app/features/payment_history/domain/repositories/payment_history_repository.dart';
import 'package:water_app/features/payment_history/presentation/bloc/payment_history_state.dart';

class PaymentHistoryCubit extends Cubit<PaymentHistoryState> {
  final PaymentHistoryRepository _repository;

  PaymentHistoryCubit(this._repository) : super(const PaymentHistoryState());

  Future<void> loadPaymentHistory() async {
    emit(state.copyWith(status: PaymentHistoryStatus.loading));

    final (balanceResult, transactionsResult) = await (
      _repository.getCurrentBalance(),
      _repository.getTransactions(),
    ).wait;

    switch (balanceResult) {
      case Success<Balance>():
        switch (transactionsResult) {
          case Success<List<Transaction>>():
            emit(state.copyWith(
              status: PaymentHistoryStatus.success,
              balance: balanceResult.data,
              transactions: transactionsResult.data,
            ));
          case Error<List<Transaction>>():
            _emitError();
        }
      case Error<Balance>():
        _emitError();
    }
  }

  void _emitError() {
    emit(state.copyWith(
      status: PaymentHistoryStatus.error,
      errorMessage: AppStrings.loadPaymentHistoryFailed,
    ));
  }
}
