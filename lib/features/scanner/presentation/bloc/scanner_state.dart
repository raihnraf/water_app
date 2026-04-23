import 'package:equatable/equatable.dart';
import 'package:hello_vibe/features/scanner/domain/entities/scan_result.dart';

enum ScannerStatus { initial, capturing, processing, success, error }

class ScannerState extends Equatable {
  final ScannerStatus status;
  final ScanResult? result;
  final String? errorMessage;

  const ScannerState({
    this.status = ScannerStatus.initial,
    this.result,
    this.errorMessage,
  });

  ScannerState copyWith({
    ScannerStatus? status,
    ScanResult? result,
    String? errorMessage,
  }) {
    return ScannerState(
      status: status ?? this.status,
      result: result ?? this.result,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, result, errorMessage];
}
