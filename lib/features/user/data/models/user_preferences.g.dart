part of 'user_preferences.dart';

_UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) =>
    _UserPreferences(
      currency: json['currency'] as String,
      locale: json['locale'] as String,
      timezone: json['timezone'] as String,
      weekStartDay: $enumDecode(_$WeekStartDayEnumMap, json['weekStartDay']),
      monthStartDay: (json['monthStartDay'] as num).toInt(),
      theme: $enumDecode(_$AppThemeEnumMap, json['theme']),
    );

Map<String, dynamic> _$UserPreferencesToJson(_UserPreferences instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'locale': instance.locale,
      'timezone': instance.timezone,
      'weekStartDay': _$WeekStartDayEnumMap[instance.weekStartDay]!,
      'monthStartDay': instance.monthStartDay,
      'theme': _$AppThemeEnumMap[instance.theme]!,
    };

const _$WeekStartDayEnumMap = {
  WeekStartDay.monday: 'MONDAY',
  WeekStartDay.sunday: 'SUNDAY',
};

const _$AppThemeEnumMap = {
  AppTheme.light: 'LIGHT',
  AppTheme.dark: 'DARK',
  AppTheme.system: 'SYSTEM',
};