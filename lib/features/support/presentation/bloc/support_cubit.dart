import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/support/domain/repositories/support_repository.dart';
import 'package:water_app/features/support/presentation/bloc/support_state.dart';

class SupportCubit extends Cubit<SupportState> {
  final SupportRepository _repository;

  SupportCubit(this._repository) : super(const SupportState());

  Future<void> loadSupportData() async {
    emit(state.copyWith(status: SupportStatus.loading));

    final categoriesResult = await _repository.getCategories();
    final ticketsResult = await _repository.getTickets();

    final categories = switch (categoriesResult) {
      Success(:final data) => data,
      Error() => null,
    };
    final tickets = switch (ticketsResult) {
      Success(:final data) => data,
      Error() => null,
    };

    if (categories == null || tickets == null) {
      emit(state.copyWith(
        status: SupportStatus.error,
        errorMessage: 'Gagal memuat data bantuan',
      ));
      return;
    }

    emit(state.copyWith(
      status: SupportStatus.success,
      categories: categories,
      tickets: tickets,
    ));
  }
}
