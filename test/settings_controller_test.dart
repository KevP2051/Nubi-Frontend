import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nubi/core/enums/app_theme.dart';
import 'package:nubi/core/error/api_exception.dart';
import 'package:nubi/core/error/error_code.dart';
import 'package:nubi/core/storage/prefs_storage.dart';
import 'package:nubi/features/settings/application/settings_controller.dart';
import 'package:nubi/features/user/data/models/user_preferences.dart';
import 'package:nubi/features/user/data/user_api.dart';

/// Theme and language are local-first: the UI must render from the on-device
/// copy alone, because before sign-in `/users/me/preferences` can only answer
/// 401 — and the splash and login screens still need a theme.
///
/// [serverPreferences] null stands in for "signed out": the write-through fails
/// and the local save has to survive it.
Future<ProviderContainer> _containerWith(
  Map<String, Object> stored, {
  UserPreferences? serverPreferences,
}) async {
  SharedPreferences.setMockInitialValues(stored);
  final prefs = await SharedPreferences.getInstance();
  return ProviderContainer(
    overrides: [
      prefsStorageProvider.overrideWithValue(PrefsStorage(prefs)),
      // Never let a test reach the real Dio client.
      userPreferencesProvider.overrideWith((ref) async {
        if (serverPreferences == null) {
          throw const ApiException(
            code: ErrorCode.unauthenticated,
            status: 401,
            title: 'No autenticado',
            detail: '',
          );
        }
        return serverPreferences;
      }),
    ],
  );
}

void main() {
  test('falls back to system theme and es-CO when nothing is stored', () async {
    final container = await _containerWith({});
    addTearDown(container.dispose);

    final settings = container.read(settingsControllerProvider);

    expect(settings.theme, AppTheme.system);
    expect(settings.locale, 'es-CO');
    expect(settings.languageCode, 'es');
  });

  test('reads the stored theme and locale without touching the network',
      () async {
    // No API client is overridden here on purpose: if the controller needed the
    // server to produce its initial state, this test would blow up.
    final container = await _containerWith({
      'nubi.theme_mode': 'DARK',
      'nubi.locale': 'en-US',
    });
    addTearDown(container.dispose);

    final settings = container.read(settingsControllerProvider);

    expect(settings.theme, AppTheme.dark);
    expect(settings.theme.themeMode, ThemeMode.dark);
    expect(settings.languageCode, 'en');
  });

  test('setTheme persists locally even when the server push fails', () async {
    // Signed out: the write-through to /users/me/preferences throws. The local
    // save must still stand, otherwise the toggle would visibly bounce back.
    final container = await _containerWith({});
    addTearDown(container.dispose);

    final controller = container.read(settingsControllerProvider.notifier);
    await controller.setTheme(AppTheme.light);

    expect(container.read(settingsControllerProvider).theme, AppTheme.light);

    final prefs = await SharedPreferences.getInstance();
    // Stored as the backend's wire name so both copies share one vocabulary.
    expect(prefs.getString('nubi.theme_mode'), 'LIGHT');
  });

  test('setLocale persists locally even when the server push fails', () async {
    final container = await _containerWith({});
    addTearDown(container.dispose);

    await container.read(settingsControllerProvider.notifier).setLocale('en-US');

    expect(container.read(settingsControllerProvider).languageCode, 'en');

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('nubi.locale'), 'en-US');
  });
}
