import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../error/api_exception.dart';
import 'nubi_dio.dart';

class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? query,
    required T Function(Object? data) decoder,
  }) async {
    final res = await _send(() => _dio.get<Object?>(path, queryParameters: query));
    return decoder(res.data);
  }

  Future<T> post<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    required T Function(Object? data) decoder,
  }) async {
    final res = await _send(
        () => _dio.post<Object?>(path, data: body, queryParameters: query));
    return decoder(res.data);
  }

  Future<void> postVoid(String path, {Object? body, Map<String, dynamic>? query}) async {
    await _send(() => _dio.post<Object?>(path, data: body, queryParameters: query));
  }

  Future<T> put<T>(
    String path, {
    Object? body,
    required T Function(Object? data) decoder,
  }) async {
    final res = await _send(() => _dio.put<Object?>(path, data: body));
    return decoder(res.data);
  }

  Future<void> putVoid(String path, {Object? body}) async {
    await _send(() => _dio.put<Object?>(path, data: body));
  }

  Future<T> patch<T>(
    String path, {
    Object? body,
    required T Function(Object? data) decoder,
  }) async {
    final res = await _send(() => _dio.patch<Object?>(path, data: body));
    return decoder(res.data);
  }

  Future<void> deleteVoid(String path, {Map<String, dynamic>? query}) async {
    await _send(() => _dio.delete<Object?>(path, queryParameters: query));
  }

  Future<Response<Object?>> _send(Future<Response<Object?>> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      final err = e.error;
      if (err is ApiException) throw err;
      throw ApiException.network();
    }
  }
}

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(ref.read(dioProvider)),
);