import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../../core/logging/app_logger.dart';
import '../../../core/network/auth_interceptor.dart';
import '../../../core/network/nubi_dio.dart';
import '../../../core/session/session_controller.dart';
import '../../../core/storage/token_storage.dart';
import 'auth_api.dart';
import 'models/auth_response.dart';
import 'models/change_password_request.dart';
import 'models/forgot_password_request.dart';
import 'models/login_request.dart';
import 'models/refresh_request.dart';
import 'models/register_request.dart';
import 'models/reset_password_request.dart';

class AuthRepository {
  AuthRepository({
    required AuthApi api,
    required TokenStorage tokenStorage,
    required AuthInterceptor interceptor,
    required SessionController session,
    required AppLogger logger,
  })  : _api = api,
        _tokens = tokenStorage,
        _interceptor = interceptor,
        _session = session,
        _log = logger;

  final AuthApi _api;
  final TokenStorage _tokens;
  final AuthInterceptor _interceptor;
  final SessionController _session;
  final AppLogger _log;

  Future<void> _persist(AuthResponse res) async {
    _interceptor.setAccessToken(res.accessToken);
    await _tokens.writeRefreshToken(res.refreshToken);
  }

  Future<void> _wipe() async {
    _interceptor.setAccessToken(null);
    await _tokens.clear();
  }

  Future<void> login(LoginRequest request) async {
    final res = await _api.login(request);
    await _persist(res);
    _session.markSignedIn();
    _log.info('Signed in');
  }

  Future<void> register(RegisterRequest request) async {
    final res = await _api.register(request);
    await _persist(res);
    _session.markSignedIn();
    _log.info('Registered and signed in');
  }

  Future<void> logout() async {
    final refresh = await _tokens.readRefreshToken();
    if (refresh != null) {

      try {
        await _api.logout(RefreshRequest(refreshToken: refresh));
      } on ApiException catch (e) {
        _log.warn('Logout revoke failed (${e.code.wireName}); clearing locally anyway');
      }
    }
    await _wipe();
    _session.markSignedOut();
    _log.info('Signed out');
  }

  Future<void> changePassword(String currentPassword, String newPassword) async {
    final res = await _api.changePassword(ChangePasswordRequest(
      currentPassword: currentPassword,
      newPassword: newPassword,
    ));
    await _persist(res);
    _log.info('Password changed; session renewed');
  }

  Future<void> forgotPassword(String email) =>
      _api.forgotPassword(ForgotPasswordRequest(email: email));

  Future<void> resetPassword(String email, String code, String newPassword) =>
      _api.resetPassword(ResetPasswordRequest(
        email: email,
        code: code,
        newPassword: newPassword,
      ));

  Future<void> restoreSession() async {
    try {
      final refresh = await _tokens.readRefreshToken();
      if (refresh == null) {
        _session.markSignedOut();
        return;
      }
      final res = await _api.refresh(RefreshRequest(refreshToken: refresh));
      await _persist(res);
      _session.markSignedIn();
      _log.info('Session restored');
    } catch (e) {

      _log.warn('Session restore failed ($e); signing out');
      try {
        await _wipe();
      } catch (_) {

      }
      _session.markSignedOut();
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    api: ref.read(authApiProvider),
    tokenStorage: ref.read(tokenStorageProvider),
    interceptor: ref.read(authInterceptorProvider),
    session: ref.read(sessionControllerProvider.notifier),
    logger: ref.read(appLoggerProvider),
  );
});