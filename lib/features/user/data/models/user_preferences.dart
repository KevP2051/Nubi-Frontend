import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/app_theme.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

@freezed
abstract class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    required String currency,

    required String locale,
    required String timezone,
    required WeekStartDay weekStartDay,

    required int monthStartDay,
    required AppTheme theme,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);

  const UserPreferences._();

  String get languageCode => locale.split('-').first;
}