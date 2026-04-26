import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/scanner/domain/entities/scan_result.dart';
import 'package:water_app/features/scanner/domain/repositories/scanner_repository.dart';
import 'package:water_app/features/scanner/presentation/bloc/scanner_state.dart';

class ScannerCubit extends Cubit<ScannerState> {
  final ScannerRepository _repository;

  ScannerCubit(this._repository) : super(const ScannerState());

  Future<void> captureAndSubmit() async {
    emit(state.copyWith(status: ScannerStatus.capturing));
    // M-01: UI animation delay kept here as it's UX-related, not mock data
    await Future.delayed(const Duration(milliseconds: 150));
    emit(state.copyWith(status: ScannerStatus.processing));

    final result = await _repository.submitScan('mock_image_path');
    switch (result) {
      case Success<ScanResult>():
        emit(state.copyWith(
          status: ScannerStatus.success,
          result: result.data,
        ));
      case Error<ScanResult>():
        emit(state.copyWith(
          status: ScannerStatus.error,
          errorMessage: result.failure.message,
        ));
    }
  }

  void reset() {
    emit(const ScannerState());
  }
}
