import 'package:equatable/equatable.dart';

class ScanResult extends Equatable {
  final String meterId;
  final double currentReading;
  final DateTime timestamp;

  const ScanResult({
    required this.meterId,
    required this.currentReading,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [meterId, currentReading, timestamp];
}
