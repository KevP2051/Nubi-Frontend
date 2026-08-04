import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_environment.dart';

@immutable
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.connectTimeout,
    required this.receiveTimeout,
    required this.enableNetworkLogging,
    required this.enableVerboseLogging,
  });

  final AppEnvironment environment;
  final String apiBaseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;

  final bool enableNetworkLogging;
  final bool enableVerboseLogging;

  static const _envDefine = String.fromEnvironment('NUBI_ENV', defaultValue: 'dev');
  static const _urlOverride = String.fromEnvironment('NUBI_API_URL');

  factory AppConfig.resolve() {
    final env = AppEnvironment.fromName(_envDefine);

    final baseUrl = _urlOverride.isNotEmpty
        ? _urlOverride
        : (env.isDev ? _devBaseUrl() : env.defaultBaseUrl);

    requireSecureUrl(env, baseUrl);

    return AppConfig(
      environment: env,
      apiBaseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      enableNetworkLogging: !env.isProd,
      enableVerboseLogging: env.isDev,
    );
  }

  @visibleForTesting
  static void requireSecureUrl(AppEnvironment env, String url) {
    if (env.isDev || url.startsWith('https://')) return;

    throw StateError(
      'La API de ${env.name} tiene que ir por HTTPS, y está apuntando a "$url". '
      'Por ahí viajan credenciales y movimientos del usuario. '
      'Corrige NUBI_API_URL o el host por defecto del entorno.',
    );
  }

  static String _devBaseUrl() => 'http://localhost:8080/api/v1';

  @override
  String toString() =>
      'AppConfig(env: ${environment.name}, baseUrl: $apiBaseUrl)';
}

final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.resolve(),
);