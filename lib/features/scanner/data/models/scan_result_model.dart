import 'package:hello_vibe/features/scanner/domain/entities/scan_result.dart';

class ScanResultModel extends ScanResult {
  const ScanResultModel({
    required super.meterId,
    required super.currentReading,
    required super.timestamp,
  });

  factory ScanResultModel.fromJson(Map<String, dynamic> json) {
    return ScanResultModel(
      meterId: json['meterId'] as String,
      currentReading: (json['currentReading'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'meterId': meterId,
      'currentReading': currentReading,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
