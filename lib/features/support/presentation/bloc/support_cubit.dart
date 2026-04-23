import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/support/domain/repositories/support_repository.dart';
import 'package:hello_vibe/features/support/presentation/bloc/support_state.dart';

class SupportCubit extends Cubit<SupportState> {
  final SupportRepository _repository;

  SupportCubit(this._repository) : super(const SupportState());

  Future<void> loadSupportData() async {
    emit(state.copyWith(status: SupportStatus.loading));

    final categoriesResult = await _repository.getCategories();
    final ticketsResult = await _repository.getTickets();

    if (categoriesResult is Error || ticketsResult is Error) {
      emit(state.copyWith(
        status: SupportStatus.error,
        errorMessage: 'Gagal memuat data bantuan',
      ));
      return;
    }

    final categories = (categoriesResult as Success).data;
    final tickets = (ticketsResult as Success).data;

    emit(state.copyWith(
      status: SupportStatus.success,
      categories: categories,
      tickets: tickets,
    ));
  }
}
