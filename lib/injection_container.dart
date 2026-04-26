import 'package:get_it/get_it.dart';
import 'package:water_app/features/auth/auth_injection.dart';
import 'package:water_app/features/dashboard/dashboard_injection.dart';
import 'package:water_app/features/payment/payment_injection.dart';
import 'package:water_app/features/payment_history/payment_history_injection.dart';
import 'package:water_app/features/profile/profile_injection.dart';
import 'package:water_app/features/scanner/scanner_injection.dart';
import 'package:water_app/features/support/support_injection.dart';

final sl = GetIt.instance;

void configureDependencies() {
  initAuthFeature();
  initDashboardFeature();
  initPaymentFeature();
  initScannerFeature();
  initSupportFeature();
  initPaymentHistoryFeature();
  initProfileFeature();
}
