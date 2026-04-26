import 'package:envied/envied.dart';

part 'app_env.g.dart';

@Envied(path: '.env')
abstract class AppEnv {
  @EnviedField(varName: 'API_BASE_URL', obfuscate: true)
  static final String apiBaseUrl = _AppEnv.apiBaseUrl;

  @EnviedField(varName: 'ENVIRONMENT', defaultValue: 'development')
  static const String environment = _AppEnv.environment;

  @EnviedField(varName: 'ENABLE_ANALYTICS', defaultValue: 'false')
  static const String enableAnalytics = _AppEnv.enableAnalytics;

  @EnviedField(varName: 'ENABLE_CRASHLYTICS', defaultValue: 'false')
  static const String enableCrashlytics = _AppEnv.enableCrashlytics;
}
