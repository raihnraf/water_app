import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/scanner/domain/entities/scan_result.dart';

abstract class ScannerRepository {
  Future<Result<ScanResult>> submitScan(String imagePath);
}
