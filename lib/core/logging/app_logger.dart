import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';

enum LogLevel { debug, info, warn, error }

class AppLogger {
  const AppLogger({required this.minLevel, required this.enabled});

  final LogLevel minLevel;
  final bool enabled;

  void debug(String message) => _log(LogLevel.debug, message);
  void info(String message) => _log(LogLevel.info, message);
  void warn(String message, [Object? error, StackTrace? st]) =>
      _log(LogLevel.warn, message, error, st);
  void error(String message, [Object? error, StackTrace? st]) =>
      _log(LogLevel.error, message, error, st);

  void _log(LogLevel level, String message, [Object? error, StackTrace? st]) {
    if (!enabled || level.index < minLevel.index) return;
    developer.log(
      message,
      name: 'Nubi',
      level: _severity(level),
      error: error,
      stackTrace: st,
      time: DateTime.now(),
    );
  }

  int _severity(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return 500;
      case LogLevel.info:
        return 800;
      case LogLevel.warn:
        return 900;
      case LogLevel.error:
        return 1000;
    }
  }
}

final appLoggerProvider = Provider<AppLogger>((ref) {
  final config = ref.watch(appConfigProvider);
  return AppLogger(
    minLevel: config.enableVerboseLogging ? LogLevel.debug : LogLevel.info,
    enabled: config.enableNetworkLogging || config.enableVerboseLogging,
  );
});