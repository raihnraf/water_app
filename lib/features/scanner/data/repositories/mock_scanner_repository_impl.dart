import 'dart:math';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/scanner/data/models/scan_result_model.dart';
import 'package:hello_vibe/features/scanner/domain/entities/scan_result.dart';
import 'package:hello_vibe/features/scanner/domain/repositories/scanner_repository.dart';

class MockScannerRepositoryImpl implements ScannerRepository {
  @override
  Future<Result<ScanResult>> submitScan(String imagePath) async {
    await Future.delayed(const Duration(seconds: 1));
    return Success(
      ScanResultModel(
        meterId: 'TKR-MTR-${Random().nextInt(99999).toString().padLeft(5, '0')}',
        currentReading: 4250 + Random().nextInt(500).toDouble(),
        timestamp: DateTime.now(),
      ),
    );
  }
}
