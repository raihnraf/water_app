import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/payment_history/domain/repositories/payment_history_repository.dart';
import 'package:hello_vibe/features/payment_history/presentation/bloc/payment_history_state.dart';

class PaymentHistoryCubit extends Cubit<PaymentHistoryState> {
  final PaymentHistoryRepository _repository;

  PaymentHistoryCubit(this._repository) : super(const PaymentHistoryState());

  Future<void> loadPaymentHistory() async {
    emit(state.copyWith(status: PaymentHistoryStatus.loading));

    final balanceResult = await _repository.getCurrentBalance();
    final transactionsResult = await _repository.getTransactions();

    if (balanceResult is Error || transactionsResult is Error) {
      emit(state.copyWith(
        status: PaymentHistoryStatus.error,
        errorMessage: 'Gagal memuat riwayat pembayaran',
      ));
      return;
    }

    final balance = (balanceResult as Success).data;
    final transactions = (transactionsResult as Success).data;

    emit(state.copyWith(
      status: PaymentHistoryStatus.success,
      balance: balance,
      transactions: transactions,
    ));
  }
}
