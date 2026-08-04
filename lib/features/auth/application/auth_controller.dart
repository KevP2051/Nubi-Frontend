import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../data/auth_repository.dart';
import '../data/models/login_request.dart';
import '../data/models/register_request.dart';

class AuthController {
  AuthController(this._ref);

  final Ref _ref;

  AuthRepository get _repo => _ref.read(authRepositoryProvider);

  Future<ApiException?> login({
    required String email,
    required String password,
  }) =>
      _run(() => _repo.login(
            LoginRequest(email: email.trim().toLowerCase(), password: password),
          ));

  Future<ApiException?> register({
    required String fullName,
    required String email,
    required String password,
  }) =>
      _run(() => _repo.register(RegisterRequest(
            fullName: fullName.trim(),
            email: email.trim().toLowerCase(),
            password: password,
          )));

  Future<ApiException?> forgotPassword(String email) =>
      _run(() => _repo.forgotPassword(email.trim().toLowerCase()));

  Future<ApiException?> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) =>
      _run(() => _repo.resetPassword(
            email.trim().toLowerCase(),
            code.trim(),
            newPassword,
          ));

  Future<ApiException?> changePassword({
    required String currentPassword,
    required String newPassword,
  }) =>
      _run(() => _repo.changePassword(currentPassword, newPassword));

  Future<void> logout() => _repo.logout();

  Future<ApiException?> _run(Future<void> Function() action) async {
    try {
      await action();
      return null;
    } on ApiException catch (e) {
      return e;
    }
  }
}

final authControllerProvider = Provider<AuthController>(
  (ref) => AuthController(ref),
);