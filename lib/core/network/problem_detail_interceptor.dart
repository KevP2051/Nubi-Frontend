import 'package:dio/dio.dart';

import '../error/api_exception.dart';

class ProblemDetailInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final response = err.response;
    final data = response?.data;

    ApiException translated;
    if (data is Map<String, dynamic>) {
      translated = ApiException.fromProblemDetail(
        data,
        status: response?.statusCode,
      );
    } else {
      translated = ApiException.network(_reasonForType(err.type));
    }

    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: translated,
        stackTrace: err.stackTrace,
      ),

      true,
    );
  }

  String _reasonForType(DioExceptionType type) {
    switch (type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return 'La conexión tardó demasiado. Inténtalo en un momento.';
      case DioExceptionType.badCertificate:
        return 'El certificado del servidor no es válido.';
      case DioExceptionType.connectionError:
        return 'No pudimos conectar con el servidor.';
      case DioExceptionType.cancel:
        return 'Petición cancelada.';
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        return 'Algo salió mal. Inténtalo de nuevo.';
    }
  }
}