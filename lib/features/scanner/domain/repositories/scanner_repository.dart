import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/scanner/domain/entities/scan_result.dart';

abstract class ScannerRepository {
  Future<Result<ScanResult>> submitScan(String imagePath);
}
