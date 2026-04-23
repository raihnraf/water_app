import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/dashboard/domain/entities/usage_data.dart';
import 'package:hello_vibe/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:hello_vibe/features/dashboard/presentation/bloc/dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final DashboardRepository _repository;

  DashboardCubit(this._repository) : super(const DashboardState());

  Future<void> loadData() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = state.filter == FilterType.weekly
        ? await _repository.getWeeklyUsage()
        : await _repository.getMonthlyUsage();

    switch (result) {
      case Success<List<UsageData>>():
        emit(state.copyWith(isLoading: false, data: result.data));
      case Error<List<UsageData>>():
        emit(state.copyWith(
          isLoading: false,
          errorMessage: result.failure.message,
        ));
    }
  }

  void changeFilter(FilterType filter) {
    if (state.filter == filter) return;
    emit(state.copyWith(filter: filter));
    loadData();
  }
}
