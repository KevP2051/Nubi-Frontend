import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'models/auth_response.dart';
import 'models/change_password_request.dart';
import 'models/forgot_password_request.dart';
import 'models/login_request.dart';
import 'models/message_response.dart';
import 'models/refresh_request.dart';
import 'models/register_request.dart';
import 'models/reset_password_request.dart';

class AuthApi {
  AuthApi(this._client);

  final ApiClient _client;

  static AuthResponse _auth(Object? data) =>
      AuthResponse.fromJson(data! as Map<String, dynamic>);

  Future<AuthResponse> register(RegisterRequest request) =>
      _client.post('/auth/register', body: request.toJson(), decoder: _auth);

  Future<AuthResponse> login(LoginRequest request) =>
      _client.post('/auth/login', body: request.toJson(), decoder: _auth);

  Future<AuthResponse> refresh(RefreshRequest request) =>
      _client.post('/auth/refresh', body: request.toJson(), decoder: _auth);

  Future<void> logout(RefreshRequest request) =>
      _client.postVoid('/auth/logout', body: request.toJson());

  Future<AuthResponse> changePassword(ChangePasswordRequest request) =>
      _client.post(
        '/auth/change-password',
        body: request.toJson(),
        decoder: (data) => AuthResponse.fromJson(data! as Map<String, dynamic>),
      );

  Future<MessageResponse> forgotPassword(ForgotPasswordRequest request) =>
      _client.post(
        '/auth/forgot-password',
        body: request.toJson(),
        decoder: (data) => MessageResponse.fromJson(data! as Map<String, dynamic>),
      );

  Future<void> resetPassword(ResetPasswordRequest request) =>
      _client.postVoid('/auth/reset-password', body: request.toJson());
}

final authApiProvider = Provider<AuthApi>(
  (ref) => AuthApi(ref.read(apiClientProvider)),
);