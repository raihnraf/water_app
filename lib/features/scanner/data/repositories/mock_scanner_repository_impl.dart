import 'dart:math';
import 'package:water_app/core/constants/mock_config.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/scanner/data/models/scan_result_model.dart';
import 'package:water_app/features/scanner/domain/entities/scan_result.dart';
import 'package:water_app/features/scanner/domain/repositories/scanner_repository.dart';

class MockScannerRepositoryImpl implements ScannerRepository {
  @override
  Future<Result<ScanResult>> submitScan(String imagePath) async {
    // M-01: Mock delay moved to repository with centralized config
    await Future.delayed(MockConfig.getEffectiveDelay(MockConfig.readDelay));
    return Success(
      ScanResultModel(
        meterId: 'TKR-MTR-${Random().nextInt(99999).toString().padLeft(5, '0')}',
        currentReading: 4250 + Random().nextInt(500).toDouble(),
        timestamp: DateTime.now(),
      ),
    );
  }
}
