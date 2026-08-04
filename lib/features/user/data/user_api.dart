import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'models/user_preferences.dart';
import 'models/user_response.dart';

class UserApi {
  UserApi(this._client);
  final ApiClient _client;

  static UserResponse _user(Object? d) =>
      UserResponse.fromJson(d! as Map<String, dynamic>);
  static UserPreferences _prefs(Object? d) =>
      UserPreferences.fromJson(d! as Map<String, dynamic>);

  Future<UserResponse> me() => _client.get('/users/me', decoder: _user);

  Future<UserResponse> updateProfile({required String fullName}) =>
      _client.patch('/users/me', body: {'fullName': fullName}, decoder: _user);

  Future<UserPreferences> preferences() =>
      _client.get('/users/me/preferences', decoder: _prefs);

  Future<UserPreferences> updatePreferences(UserPreferences prefs) =>
      _client.put('/users/me/preferences', body: {
        'currency': prefs.currency,
        'locale': prefs.locale,
        'timezone': prefs.timezone,
        'weekStartDay': prefs.weekStartDay.wireName,
        'monthStartDay': prefs.monthStartDay,
        'theme': prefs.theme.wireName,
      }, decoder: _prefs);
}

final userApiProvider = Provider<UserApi>((ref) => UserApi(ref.read(apiClientProvider)));

final currentUserProvider =
    FutureProvider<UserResponse>((ref) => ref.read(userApiProvider).me());

final userPreferencesProvider = FutureProvider<UserPreferences>(
    (ref) => ref.read(userApiProvider).preferences());