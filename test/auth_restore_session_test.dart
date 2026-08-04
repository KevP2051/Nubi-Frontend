import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nubi/core/db/nubi_database.dart';

import 'support/in_memory_db.dart';

import 'package:nubi/core/logging/app_logger.dart';
import 'package:nubi/core/network/api_client.dart';
import 'package:nubi/core/network/auth_interceptor.dart';
import 'package:nubi/core/session/session_controller.dart';
import 'package:nubi/core/storage/token_storage.dart';
import 'package:nubi/features/auth/data/auth_api.dart';
import 'package:nubi/features/auth/data/auth_repository.dart';

/// Stands in for the platform channel blowing up (a PlatformException from
/// flutter_secure_storage is not an ApiException).
class _ThrowingTokenStorage extends TokenStorage {
  _ThrowingTokenStorage() : super(const FlutterSecureStorage());

  @override
  Future<String?> readRefreshToken() async => throw Exception('keystore boom');

  @override
  Future<void> clear() async => throw Exception('keystore boom');
}

AuthRepository _repo(TokenStorage tokens, SessionController session) {
  final dio = Dio();
  return AuthRepository(
    api: AuthApi(ApiClient(dio)),
    tokenStorage: tokens,
    interceptor: AuthInterceptor(
      tokenStorage: tokens,
      refreshClient: dio,
      onSessionLost: () {},
    ),
    session: session,
    logger: const AppLogger(minLevel: LogLevel.debug, enabled: false),
  );
}

void main() {
  test('restoreSession resolves to signedOut when token storage throws',
      () async {
    final container = ProviderContainer(overrides: [nubiDatabaseProvider.overrideWith(testDatabase)]);
    addTearDown(container.dispose);

    final session = container.read(sessionControllerProvider.notifier);
    expect(container.read(sessionControllerProvider), SessionStatus.unknown);

    await _repo(_ThrowingTokenStorage(), session).restoreSession();

    expect(container.read(sessionControllerProvider), SessionStatus.signedOut);
  });
}
