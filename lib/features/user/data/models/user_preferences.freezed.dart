part of 'user_preferences.dart';

T _$identity<T>(T value) => value;

mixin _$UserPreferences {

 String get currency;

 String get locale; String get timezone; WeekStartDay get weekStartDay;
 int get monthStartDay; AppTheme get theme;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserPreferencesCopyWith<UserPreferences> get copyWith => _$UserPreferencesCopyWithImpl<UserPreferences>(this as UserPreferences, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserPreferences&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.weekStartDay, weekStartDay) || other.weekStartDay == weekStartDay)&&(identical(other.monthStartDay, monthStartDay) || other.monthStartDay == monthStartDay)&&(identical(other.theme, theme) || other.theme == theme));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currency,locale,timezone,weekStartDay,monthStartDay,theme);

@override
String toString() {
  return 'UserPreferences(currency: $currency, locale: $locale, timezone: $timezone, weekStartDay: $weekStartDay, monthStartDay: $monthStartDay, theme: $theme)';
}

}

abstract mixin class $UserPreferencesCopyWith<$Res>  {
  factory $UserPreferencesCopyWith(UserPreferences value, $Res Function(UserPreferences) _then) = _$UserPreferencesCopyWithImpl;
@useResult
$Res call({
 String currency, String locale, String timezone, WeekStartDay weekStartDay, int monthStartDay, AppTheme theme
});

}

class _$UserPreferencesCopyWithImpl<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  _$UserPreferencesCopyWithImpl(this._self, this._then);

  final UserPreferences _self;
  final $Res Function(UserPreferences) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? currency = null,Object? locale = null,Object? timezone = null,Object? weekStartDay = null,Object? monthStartDay = null,Object? theme = null,}) {
  return _then(_self.copyWith(
currency: null == currency ? _self.currency : currency
as String,locale: null == locale ? _self.locale : locale
as String,timezone: null == timezone ? _self.timezone : timezone
as String,weekStartDay: null == weekStartDay ? _self.weekStartDay : weekStartDay
as WeekStartDay,monthStartDay: null == monthStartDay ? _self.monthStartDay : monthStartDay
as int,theme: null == theme ? _self.theme : theme
as AppTheme,
  ));
}

}

extension UserPreferencesPatterns on UserPreferences {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserPreferences value)  $default,){
final _that = this;
switch (_that) {
case _UserPreferences():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String currency,  String locale,  String timezone,  WeekStartDay weekStartDay,  int monthStartDay,  AppTheme theme)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that.currency,_that.locale,_that.timezone,_that.weekStartDay,_that.monthStartDay,_that.theme);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String currency,  String locale,  String timezone,  WeekStartDay weekStartDay,  int monthStartDay,  AppTheme theme)  $default,) {final _that = this;
switch (_that) {
case _UserPreferences():
return $default(_that.currency,_that.locale,_that.timezone,_that.weekStartDay,_that.monthStartDay,_that.theme);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String currency,  String locale,  String timezone,  WeekStartDay weekStartDay,  int monthStartDay,  AppTheme theme)?  $default,) {final _that = this;
switch (_that) {
case _UserPreferences() when $default != null:
return $default(_that.currency,_that.locale,_that.timezone,_that.weekStartDay,_that.monthStartDay,_that.theme);case _:
  return null;

}
}

}

@JsonSerializable()

class _UserPreferences extends UserPreferences {
  const _UserPreferences({required this.currency, required this.locale, required this.timezone, required this.weekStartDay, required this.monthStartDay, required this.theme}): super._();
  factory _UserPreferences.fromJson(Map<String, dynamic> json) => _$UserPreferencesFromJson(json);

@override final  String currency;

@override final  String locale;
@override final  String timezone;
@override final  WeekStartDay weekStartDay;

@override final  int monthStartDay;
@override final  AppTheme theme;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserPreferencesCopyWith<_UserPreferences> get copyWith => __$UserPreferencesCopyWithImpl<_UserPreferences>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserPreferencesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserPreferences&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.weekStartDay, weekStartDay) || other.weekStartDay == weekStartDay)&&(identical(other.monthStartDay, monthStartDay) || other.monthStartDay == monthStartDay)&&(identical(other.theme, theme) || other.theme == theme));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currency,locale,timezone,weekStartDay,monthStartDay,theme);

@override
String toString() {
  return 'UserPreferences(currency: $currency, locale: $locale, timezone: $timezone, weekStartDay: $weekStartDay, monthStartDay: $monthStartDay, theme: $theme)';
}

}

abstract mixin class _$UserPreferencesCopyWith<$Res> implements $UserPreferencesCopyWith<$Res> {
  factory _$UserPreferencesCopyWith(_UserPreferences value, $Res Function(_UserPreferences) _then) = __$UserPreferencesCopyWithImpl;
@override @useResult
$Res call({
 String currency, String locale, String timezone, WeekStartDay weekStartDay, int monthStartDay, AppTheme theme
});

}

class __$UserPreferencesCopyWithImpl<$Res>
    implements _$UserPreferencesCopyWith<$Res> {
  __$UserPreferencesCopyWithImpl(this._self, this._then);

  final _UserPreferences _self;
  final $Res Function(_UserPreferences) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? currency = null,Object? locale = null,Object? timezone = null,Object? weekStartDay = null,Object? monthStartDay = null,Object? theme = null,}) {
  return _then(_UserPreferences(
currency: null == currency ? _self.currency : currency
as String,locale: null == locale ? _self.locale : locale
as String,timezone: null == timezone ? _self.timezone : timezone
as String,weekStartDay: null == weekStartDay ? _self.weekStartDay : weekStartDay
as WeekStartDay,monthStartDay: null == monthStartDay ? _self.monthStartDay : monthStartDay
as int,theme: null == theme ? _self.theme : theme
as AppTheme,
  ));
}

}