import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/scanner/domain/entities/scan_result.dart';
import 'package:hello_vibe/features/scanner/domain/repositories/scanner_repository.dart';
import 'package:hello_vibe/features/scanner/presentation/bloc/scanner_state.dart';

class ScannerCubit extends Cubit<ScannerState> {
  final ScannerRepository _repository;

  ScannerCubit(this._repository) : super(const ScannerState());

  Future<void> captureAndSubmit() async {
    emit(state.copyWith(status: ScannerStatus.capturing));
    await Future.delayed(const Duration(milliseconds: 300));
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
