import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:water_app/core/env/app_env.dart';

class AppLogger {
  static final Logger _logger = Logger('water_app');
  static bool _initialized = false;

  static void init() {
    if (_initialized) return;

    Logger.root.level = kDebugMode ? Level.ALL : Level.WARNING;
    Logger.root.onRecord.listen((record) {
      final message =
          '${record.level.name}: ${record.time}: ${record.message}';

      if (record.level >= Level.SEVERE) {
        _reportError(message, record.error, record.stackTrace);
      }

      if (kDebugMode) {
        debugPrint(message);
      }
    });

    _initialized = true;
    info('AppLogger initialized');
  }

  static void info(String message) => _logger.info(message);
  static void warning(String message) => _logger.warning(message);
  static void error(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) => _logger.severe(message, error, stackTrace);

  static void _reportError(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    if (AppEnv.enableCrashlytics == 'true') {
      final exception = error ?? Exception(message);
      final trace = stackTrace ?? StackTrace.current;

      unawaited(
        FirebaseCrashlytics.instance.recordError(
          exception,
          trace,
          reason: message,
        ),
      );
    }
  }
}

extension LoggerRecordLevelExtension on Level {
  bool get isError => value >= Level.SEVERE.value;
}
