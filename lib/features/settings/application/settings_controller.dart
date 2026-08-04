import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/enums/app_theme.dart';
import '../../../core/error/api_exception.dart';
import '../../../core/storage/prefs_storage.dart';
import '../../user/data/models/user_preferences.dart';
import '../../user/data/user_api.dart';

class AppSettings {
  const AppSettings({required this.theme, required this.locale});

  final AppTheme theme;

  final String locale;

  String get languageCode => locale.split('-').first;

  AppSettings copyWith({AppTheme? theme, String? locale}) =>
      AppSettings(theme: theme ?? this.theme, locale: locale ?? this.locale);
}

class SettingsController extends Notifier<AppSettings> {
  @override
  AppSettings build() {
    final prefs = ref.read(prefsStorageProvider);
    return AppSettings(
      theme: AppTheme.fromWireName(prefs.readThemeMode()),
      locale: prefs.readLocale() ?? 'es-CO',
    );
  }

  Future<void> setTheme(AppTheme theme) async {
    state = state.copyWith(theme: theme);
    await ref.read(prefsStorageProvider).writeThemeMode(theme.wireName);

    unawaited(_push((p) => p.copyWith(theme: theme)));
  }

  Future<void> setLocale(String locale) async {
    state = state.copyWith(locale: locale);
    await ref.read(prefsStorageProvider).writeLocale(locale);
    unawaited(_push((p) => p.copyWith(locale: locale)));
  }

  Future<ApiException?> savePreferences(UserPreferences next) async {
    try {
      final saved = await ref.read(userApiProvider).updatePreferences(next);
      ref.invalidate(userPreferencesProvider);

      await _adopt(saved);
      return null;
    } on ApiException catch (e) {
      return e;
    }
  }

  Future<void> syncFromServer() async {
    try {
      final server = await ref.read(userPreferencesProvider.future);
      await _adopt(server);
    } catch (_) {

    }
  }

  Future<void> _adopt(UserPreferences server) async {
    state = AppSettings(theme: server.theme, locale: server.locale);
    final prefs = ref.read(prefsStorageProvider);
    await prefs.writeThemeMode(server.theme.wireName);
    await prefs.writeLocale(server.locale);
  }

  Future<void> _push(UserPreferences Function(UserPreferences) change) async {
    try {

      final current = await ref.read(userPreferencesProvider.future);
      await ref.read(userApiProvider).updatePreferences(change(current));
      ref.invalidate(userPreferencesProvider);
    } catch (_) {

    }
  }
}

final settingsControllerProvider =
    NotifierProvider<SettingsController, AppSettings>(SettingsController.new);