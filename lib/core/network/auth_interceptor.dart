import 'dart:async';

import 'package:dio/dio.dart';

import '../error/error_code.dart';
import '../storage/token_storage.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required this.tokenStorage,
    required this.refreshClient,
    required this.onSessionLost,
  });

  final TokenStorage tokenStorage;

  final Dio refreshClient;

  final FutureOr<void> Function() onSessionLost;

  String? _accessToken;
  Future<String?>? _pendingRefresh;

  void setAccessToken(String? token) => _accessToken = token;
  String? get accessToken => _accessToken;

  static const _publicAuthPaths = {
    '/auth/register',
    '/auth/login',
    '/auth/refresh',
    '/auth/forgot-password',
    '/auth/reset-password',
  };

  bool _isPublicAuthEndpoint(String path) =>
      _publicAuthPaths.any(path.endsWith);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_accessToken != null && !_isPublicAuthEndpoint(options.path)) {
      options.headers['Authorization'] = 'Bearer $_accessToken';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    final apiError = err.error;
    final is401 = err.response?.statusCode == 401;
    final unauthenticated = apiError is Exception &&
        err.error.toString().contains(ErrorCode.tokenExpired.wireName);

    final tokenRelated = is401 &&
        !_isPublicAuthEndpoint(err.requestOptions.path) &&
        err.requestOptions.headers.containsKey('Authorization');

    if (!tokenRelated && !unauthenticated) {
      return handler.next(err);
    }

    final refreshed = await (_pendingRefresh ??= _refresh());
    _pendingRefresh = null;

    if (refreshed == null) {
      await onSessionLost();
      return handler.next(err);
    }

    final retry = err.requestOptions
      ..headers['Authorization'] = 'Bearer $refreshed';
    try {
      final response = await refreshClient.fetch(retry);
      handler.resolve(response);
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<String?> _refresh() async {
    final refreshToken = await tokenStorage.readRefreshToken();
    if (refreshToken == null) return null;

    try {
      final response = await refreshClient.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refreshToken': refreshToken},
      );
      final data = response.data;
      if (data == null) return null;

      final newAccess = data['accessToken'] as String?;
      final newRefresh = data['refreshToken'] as String?;
      if (newAccess == null || newRefresh == null) return null;

      _accessToken = newAccess;
      await tokenStorage.writeRefreshToken(newRefresh);
      return newAccess;
    } on DioException {
      await tokenStorage.clear();
      return null;
    }
  }
}