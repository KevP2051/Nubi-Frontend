import 'package:dio/dio.dart';

import '../error/api_exception.dart';
import '../logging/app_logger.dart';

class LoggingInterceptor extends Interceptor {
  LoggingInterceptor(this._logger, {required this.enabled});

  final AppLogger _logger;
  final bool enabled;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (enabled) {
      _logger.debug('→ ${options.method} ${options.uri}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (enabled) {
      _logger.debug(
          '← ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.uri}');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (enabled) {
      final e = err.error;
      final summary = e is ApiException
          ? '${e.status} ${e.code.wireName}'
          : (err.message ?? err.type.name);
      _logger.warn('✗ ${err.requestOptions.method} ${err.requestOptions.uri} → $summary');
    }
    handler.next(err);
  }
}