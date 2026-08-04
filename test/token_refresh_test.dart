import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/network/auth_interceptor.dart';
import 'package:nubi/core/network/problem_detail_interceptor.dart';
import 'package:nubi/core/storage/token_storage.dart';

/// El 401 -> refresh -> reintento depende de que los DOS interceptores de error
/// se ejecuten, en orden: ProblemDetailInterceptor traduce y AuthInterceptor
/// decide si renovar.
///
/// `handler.reject(err)` corta esa cadena por defecto, y cuando eso pasa **no
/// falla nada de forma visible**: las peticiones simplemente devuelven "token
/// expirado" para siempre y la única salida es volver a entrar. Ya ocurrió una
/// vez; estos tests existen para que no vuelva a pasar en silencio.
void main() {
  late _FakeTokenStorage storage;
  late List<String> requestedPaths;
  late Dio dio;
  late int sessionLostCount;

  /// Cuántas veces responde 401 antes de aceptar el token.
  late int failuresLeft;

  setUp(() {
    storage = _FakeTokenStorage('refresh-viejo');
    requestedPaths = [];
    sessionLostCount = 0;
    failuresLeft = 1;

    final adapter = _FakeAdapter(
      onRequest: (options) {
        requestedPaths.add(options.path);

        if (options.path.endsWith('/auth/refresh')) {
          if (storage.token == null || storage.token == 'refresh-revocado') {
            return _json(401, {'code': 'TOKEN_INVALID', 'status': 401});
          }
          return _json(200, {
            'accessToken': 'access-nuevo',
            'refreshToken': 'refresh-nuevo',
          });
        }

        final auth = options.headers['Authorization'];
        if (auth == 'Bearer access-nuevo' || failuresLeft <= 0) {
          return _json(200, {'ok': true});
        }
        failuresLeft--;
        return _json(401, {'code': 'TOKEN_EXPIRED', 'status': 401});
      },
    );

    final refreshClient = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = adapter
      ..interceptors.add(ProblemDetailInterceptor());

    final auth = AuthInterceptor(
      tokenStorage: storage,
      refreshClient: refreshClient,
      onSessionLost: () => sessionLostCount++,
    )..setAccessToken('access-viejo');

    dio = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = adapter
      ..interceptors.addAll([ProblemDetailInterceptor(), auth]);
  });

  test('un 401 por token expirado se renueva y la petición se reintenta sola',
      () async {
    final response = await dio.post<Map<String, dynamic>>('/recurring-transactions',
        data: {'x': 1});

    expect(response.statusCode, 200);
    expect(requestedPaths, [
      '/recurring-transactions', // 401
      '/auth/refresh', // renovación
      '/recurring-transactions', // reintento, ya con el token nuevo
    ]);
    expect(storage.token, 'refresh-nuevo', reason: 'el refresh rota y se guarda');
    expect(sessionLostCount, 0);
  });

  test('el cuerpo del POST sobrevive al reintento', () async {
    late Object? bodyOnRetry;
    dio.interceptors.insert(
      0,
      InterceptorsWrapper(onRequest: (options, handler) {
        if (options.path.endsWith('/recurring-transactions')) {
          bodyOnRetry = options.data;
        }
        handler.next(options);
      }),
    );

    await dio.post<Map<String, dynamic>>('/recurring-transactions',
        data: {'description': 'Netflix'});

    // Si el reintento perdiera el cuerpo, el servidor respondería 400 y el
    // usuario vería un error de validación imposible de explicar.
    expect(bodyOnRetry, {'description': 'Netflix'});
  });

  test('si el servidor rechaza la renovación se pierde la sesión, sin bucle',
      () async {
    storage.token = 'refresh-revocado';

    await expectLater(
      dio.post<Map<String, dynamic>>('/recurring-transactions'),
      throwsA(isA<DioException>()),
    );

    expect(sessionLostCount, 1);
    expect(requestedPaths.where((p) => p.endsWith('/auth/refresh')).length, 1,
        reason: 'un solo intento: reintentar en bucle revocaría la sesión');
    expect(storage.token, isNull,
        reason: 'un refresh rechazado se borra: reutilizarlo revoca todas las '
            'sesiones del usuario por la detección de reuso del backend');
  });

  test('sin refresh token guardado ni se intenta la renovación', () async {
    storage.token = null;

    await expectLater(
      dio.post<Map<String, dynamic>>('/recurring-transactions'),
      throwsA(isA<DioException>()),
    );

    expect(sessionLostCount, 1);
    expect(requestedPaths.any((p) => p.endsWith('/auth/refresh')), isFalse,
        reason: 'no hay nada que enviar: gastar una petición sería ruido');
  });

  test('un 400 no dispara ninguna renovación', () async {
    final adapter = _FakeAdapter(onRequest: (options) {
      requestedPaths.add(options.path);
      return _json(400, {'code': 'VALIDATION_FAILED', 'status': 400});
    });
    dio.httpClientAdapter = adapter;

    await expectLater(
      dio.post<Map<String, dynamic>>('/recurring-transactions'),
      throwsA(isA<DioException>()),
    );

    expect(requestedPaths.any((p) => p.endsWith('/auth/refresh')), isFalse);
  });
}

ResponseBody _json(int status, Map<String, dynamic> body) => ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );

class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter({required this.onRequest});

  final ResponseBody Function(RequestOptions options) onRequest;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Object?>? requestStream,
          Future<void>? cancelFuture) async =>
      onRequest(options);

  @override
  void close({bool force = false}) {}
}

class _FakeTokenStorage extends TokenStorage {
  _FakeTokenStorage(this.token) : super(const FlutterSecureStorage());

  String? token;

  @override
  Future<String?> readRefreshToken() async => token;

  @override
  Future<void> writeRefreshToken(String value) async => token = value;

  @override
  Future<void> clear() async => token = null;
}
