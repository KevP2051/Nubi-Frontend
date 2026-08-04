import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsStorage {
  PrefsStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _kThemeMode = 'nubi.theme_mode';
  static const _kLocale = 'nubi.locale';
  static const _kOnboardingSeen = 'nubi.onboarding_seen';

  static const _kLegacyProfilePhoto = 'nubi.profile_photo_path';

  String? readThemeMode() => _prefs.getString(_kThemeMode);
  Future<void> writeThemeMode(String mode) => _prefs.setString(_kThemeMode, mode);

  String? readLocale() => _prefs.getString(_kLocale);
  Future<void> writeLocale(String locale) => _prefs.setString(_kLocale, locale);

  bool readOnboardingSeen() => _prefs.getBool(_kOnboardingSeen) ?? false;
  Future<void> markOnboardingSeen() => _prefs.setBool(_kOnboardingSeen, true);

  static String _photoKey(String userId) => 'nubi.profile_photo_path.$userId';

  String? readProfilePhotoPath(String userId) =>
      _prefs.getString(_photoKey(userId));
  Future<void> writeProfilePhotoPath(String userId, String path) =>
      _prefs.setString(_photoKey(userId), path);
  Future<void> clearProfilePhotoPath(String userId) =>
      _prefs.remove(_photoKey(userId));

  String? readLegacyProfilePhotoPath() =>
      _prefs.getString(_kLegacyProfilePhoto);
  Future<void> clearLegacyProfilePhotoPath() =>
      _prefs.remove(_kLegacyProfilePhoto);
}

final prefsStorageProvider = Provider<PrefsStorage>(
  (ref) => throw UnimplementedError('override in main() with the resolved instance'),
);