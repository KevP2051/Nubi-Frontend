import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../logging/app_logger.dart';
import '../session/session_controller.dart';
import '../storage/token_storage.dart';
import 'auth_interceptor.dart';
import 'logging_interceptor.dart';
import 'problem_detail_interceptor.dart';

final authInterceptorProvider = Provider<AuthInterceptor>((ref) {
  final config = ref.read(appConfigProvider);
  final tokenStorage = ref.read(tokenStorageProvider);

  final refresh = Dio(BaseOptions(
    baseUrl: config.apiBaseUrl,
    connectTimeout: config.connectTimeout,
    receiveTimeout: config.receiveTimeout,
    contentType: 'application/json',
    responseType: ResponseType.json,
  ));
  refresh.interceptors.add(ProblemDetailInterceptor());

  return AuthInterceptor(
    tokenStorage: tokenStorage,
    refreshClient: refresh,
    onSessionLost: () async {
      ref.read(sessionControllerProvider.notifier).markSignedOut();
    },
  );
});

final dioProvider = Provider<Dio>((ref) {
  final config = ref.read(appConfigProvider);
  final logger = ref.read(appLoggerProvider);

  final dio = Dio(BaseOptions(
    baseUrl: config.apiBaseUrl,
    connectTimeout: config.connectTimeout,
    receiveTimeout: config.receiveTimeout,
    contentType: 'application/json',
    responseType: ResponseType.json,
  ));

  dio.interceptors.addAll([
    LoggingInterceptor(logger, enabled: config.enableNetworkLogging),
    ProblemDetailInterceptor(),
    ref.read(authInterceptorProvider),
  ]);
  return dio;
});