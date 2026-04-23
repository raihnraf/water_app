import 'package:get_it/get_it.dart';
import 'package:hello_vibe/features/dashboard/dashboard_injection.dart';
import 'package:hello_vibe/features/payment/payment_injection.dart';
import 'package:hello_vibe/features/payment_history/payment_history_injection.dart';
import 'package:hello_vibe/features/scanner/scanner_injection.dart';
import 'package:hello_vibe/features/support/support_injection.dart';

final sl = GetIt.instance;

void configureDependencies() {
  initDashboardFeature();
  initPaymentFeature();
  initScannerFeature();
  initSupportFeature();
  initPaymentHistoryFeature();
}
