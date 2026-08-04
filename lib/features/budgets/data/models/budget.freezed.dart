part of 'budget.dart';

T _$identity<T>(T value) => value;

mixin _$BudgetResponse {

 String get id; int get year; int get month; double? get totalLimit; String? get notes; List<BudgetCategoryLimit> get categoryLimits; List<String> get warnings;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetResponseCopyWith<BudgetResponse> get copyWith => _$BudgetResponseCopyWithImpl<BudgetResponse>(this as BudgetResponse, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.totalLimit, totalLimit) || other.totalLimit == totalLimit)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.categoryLimits, categoryLimits)&&const DeepCollectionEquality().equals(other.warnings, warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,year,month,totalLimit,notes,const DeepCollectionEquality().hash(categoryLimits),const DeepCollectionEquality().hash(warnings));

@override
String toString() {
  return 'BudgetResponse(id: $id, year: $year, month: $month, totalLimit: $totalLimit, notes: $notes, categoryLimits: $categoryLimits, warnings: $warnings)';
}

}

abstract mixin class $BudgetResponseCopyWith<$Res>  {
  factory $BudgetResponseCopyWith(BudgetResponse value, $Res Function(BudgetResponse) _then) = _$BudgetResponseCopyWithImpl;
@useResult
$Res call({
 String id, int year, int month, double? totalLimit, String? notes, List<BudgetCategoryLimit> categoryLimits, List<String> warnings
});

}

class _$BudgetResponseCopyWithImpl<$Res>
    implements $BudgetResponseCopyWith<$Res> {
  _$BudgetResponseCopyWithImpl(this._self, this._then);

  final BudgetResponse _self;
  final $Res Function(BudgetResponse) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? year = null,Object? month = null,Object? totalLimit = freezed,Object? notes = freezed,Object? categoryLimits = null,Object? warnings = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,totalLimit: freezed == totalLimit ? _self.totalLimit : totalLimit
as double?,notes: freezed == notes ? _self.notes : notes
as String?,categoryLimits: null == categoryLimits ? _self.categoryLimits : categoryLimits
as List<BudgetCategoryLimit>,warnings: null == warnings ? _self.warnings : warnings
as List<String>,
  ));
}

}

extension BudgetResponsePatterns on BudgetResponse {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetResponse value)  $default,){
final _that = this;
switch (_that) {
case _BudgetResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int year,  int month,  double? totalLimit,  String? notes,  List<BudgetCategoryLimit> categoryLimits,  List<String> warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetResponse() when $default != null:
return $default(_that.id,_that.year,_that.month,_that.totalLimit,_that.notes,_that.categoryLimits,_that.warnings);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int year,  int month,  double? totalLimit,  String? notes,  List<BudgetCategoryLimit> categoryLimits,  List<String> warnings)  $default,) {final _that = this;
switch (_that) {
case _BudgetResponse():
return $default(_that.id,_that.year,_that.month,_that.totalLimit,_that.notes,_that.categoryLimits,_that.warnings);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int year,  int month,  double? totalLimit,  String? notes,  List<BudgetCategoryLimit> categoryLimits,  List<String> warnings)?  $default,) {final _that = this;
switch (_that) {
case _BudgetResponse() when $default != null:
return $default(_that.id,_that.year,_that.month,_that.totalLimit,_that.notes,_that.categoryLimits,_that.warnings);case _:
  return null;

}
}

}

@JsonSerializable()

class _BudgetResponse implements BudgetResponse {
  const _BudgetResponse({required this.id, required this.year, required this.month, this.totalLimit, this.notes, required final  List<BudgetCategoryLimit> categoryLimits, final  List<String> warnings = const []}): _categoryLimits = categoryLimits,_warnings = warnings;
  factory _BudgetResponse.fromJson(Map<String, dynamic> json) => _$BudgetResponseFromJson(json);

@override final  String id;
@override final  int year;
@override final  int month;
@override final  double? totalLimit;
@override final  String? notes;
 final  List<BudgetCategoryLimit> _categoryLimits;
@override List<BudgetCategoryLimit> get categoryLimits {
  if (_categoryLimits is EqualUnmodifiableListView) return _categoryLimits;

  return EqualUnmodifiableListView(_categoryLimits);
}

 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;

  return EqualUnmodifiableListView(_warnings);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetResponseCopyWith<_BudgetResponse> get copyWith => __$BudgetResponseCopyWithImpl<_BudgetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.totalLimit, totalLimit) || other.totalLimit == totalLimit)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other._categoryLimits, _categoryLimits)&&const DeepCollectionEquality().equals(other._warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,year,month,totalLimit,notes,const DeepCollectionEquality().hash(_categoryLimits),const DeepCollectionEquality().hash(_warnings));

@override
String toString() {
  return 'BudgetResponse(id: $id, year: $year, month: $month, totalLimit: $totalLimit, notes: $notes, categoryLimits: $categoryLimits, warnings: $warnings)';
}

}

abstract mixin class _$BudgetResponseCopyWith<$Res> implements $BudgetResponseCopyWith<$Res> {
  factory _$BudgetResponseCopyWith(_BudgetResponse value, $Res Function(_BudgetResponse) _then) = __$BudgetResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, int year, int month, double? totalLimit, String? notes, List<BudgetCategoryLimit> categoryLimits, List<String> warnings
});

}

class __$BudgetResponseCopyWithImpl<$Res>
    implements _$BudgetResponseCopyWith<$Res> {
  __$BudgetResponseCopyWithImpl(this._self, this._then);

  final _BudgetResponse _self;
  final $Res Function(_BudgetResponse) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? year = null,Object? month = null,Object? totalLimit = freezed,Object? notes = freezed,Object? categoryLimits = null,Object? warnings = null,}) {
  return _then(_BudgetResponse(
id: null == id ? _self.id : id
as String,year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,totalLimit: freezed == totalLimit ? _self.totalLimit : totalLimit
as double?,notes: freezed == notes ? _self.notes : notes
as String?,categoryLimits: null == categoryLimits ? _self._categoryLimits : categoryLimits
as List<BudgetCategoryLimit>,warnings: null == warnings ? _self._warnings : warnings
as List<String>,
  ));
}

}

mixin _$BudgetCategoryLimit {

 String get id; String get categoryId; String get categoryName; String get categoryIcon; String get categoryColor; double get limitAmount; int get alertThresholdPercent;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetCategoryLimitCopyWith<BudgetCategoryLimit> get copyWith => _$BudgetCategoryLimitCopyWithImpl<BudgetCategoryLimit>(this as BudgetCategoryLimit, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetCategoryLimit&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.limitAmount, limitAmount) || other.limitAmount == limitAmount)&&(identical(other.alertThresholdPercent, alertThresholdPercent) || other.alertThresholdPercent == alertThresholdPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,categoryName,categoryIcon,categoryColor,limitAmount,alertThresholdPercent);

@override
String toString() {
  return 'BudgetCategoryLimit(id: $id, categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, limitAmount: $limitAmount, alertThresholdPercent: $alertThresholdPercent)';
}

}

abstract mixin class $BudgetCategoryLimitCopyWith<$Res>  {
  factory $BudgetCategoryLimitCopyWith(BudgetCategoryLimit value, $Res Function(BudgetCategoryLimit) _then) = _$BudgetCategoryLimitCopyWithImpl;
@useResult
$Res call({
 String id, String categoryId, String categoryName, String categoryIcon, String categoryColor, double limitAmount, int alertThresholdPercent
});

}

class _$BudgetCategoryLimitCopyWithImpl<$Res>
    implements $BudgetCategoryLimitCopyWith<$Res> {
  _$BudgetCategoryLimitCopyWithImpl(this._self, this._then);

  final BudgetCategoryLimit _self;
  final $Res Function(BudgetCategoryLimit) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? limitAmount = null,Object? alertThresholdPercent = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,limitAmount: null == limitAmount ? _self.limitAmount : limitAmount
as double,alertThresholdPercent: null == alertThresholdPercent ? _self.alertThresholdPercent : alertThresholdPercent
as int,
  ));
}

}

extension BudgetCategoryLimitPatterns on BudgetCategoryLimit {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetCategoryLimit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetCategoryLimit() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetCategoryLimit value)  $default,){
final _that = this;
switch (_that) {
case _BudgetCategoryLimit():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetCategoryLimit value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetCategoryLimit() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double limitAmount,  int alertThresholdPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetCategoryLimit() when $default != null:
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.limitAmount,_that.alertThresholdPercent);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double limitAmount,  int alertThresholdPercent)  $default,) {final _that = this;
switch (_that) {
case _BudgetCategoryLimit():
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.limitAmount,_that.alertThresholdPercent);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double limitAmount,  int alertThresholdPercent)?  $default,) {final _that = this;
switch (_that) {
case _BudgetCategoryLimit() when $default != null:
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.limitAmount,_that.alertThresholdPercent);case _:
  return null;

}
}

}

@JsonSerializable()

class _BudgetCategoryLimit implements BudgetCategoryLimit {
  const _BudgetCategoryLimit({required this.id, required this.categoryId, required this.categoryName, required this.categoryIcon, required this.categoryColor, required this.limitAmount, required this.alertThresholdPercent});
  factory _BudgetCategoryLimit.fromJson(Map<String, dynamic> json) => _$BudgetCategoryLimitFromJson(json);

@override final  String id;
@override final  String categoryId;
@override final  String categoryName;
@override final  String categoryIcon;
@override final  String categoryColor;
@override final  double limitAmount;
@override final  int alertThresholdPercent;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetCategoryLimitCopyWith<_BudgetCategoryLimit> get copyWith => __$BudgetCategoryLimitCopyWithImpl<_BudgetCategoryLimit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetCategoryLimitToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetCategoryLimit&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.limitAmount, limitAmount) || other.limitAmount == limitAmount)&&(identical(other.alertThresholdPercent, alertThresholdPercent) || other.alertThresholdPercent == alertThresholdPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,categoryName,categoryIcon,categoryColor,limitAmount,alertThresholdPercent);

@override
String toString() {
  return 'BudgetCategoryLimit(id: $id, categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, limitAmount: $limitAmount, alertThresholdPercent: $alertThresholdPercent)';
}

}

abstract mixin class _$BudgetCategoryLimitCopyWith<$Res> implements $BudgetCategoryLimitCopyWith<$Res> {
  factory _$BudgetCategoryLimitCopyWith(_BudgetCategoryLimit value, $Res Function(_BudgetCategoryLimit) _then) = __$BudgetCategoryLimitCopyWithImpl;
@override @useResult
$Res call({
 String id, String categoryId, String categoryName, String categoryIcon, String categoryColor, double limitAmount, int alertThresholdPercent
});

}

class __$BudgetCategoryLimitCopyWithImpl<$Res>
    implements _$BudgetCategoryLimitCopyWith<$Res> {
  __$BudgetCategoryLimitCopyWithImpl(this._self, this._then);

  final _BudgetCategoryLimit _self;
  final $Res Function(_BudgetCategoryLimit) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? limitAmount = null,Object? alertThresholdPercent = null,}) {
  return _then(_BudgetCategoryLimit(
id: null == id ? _self.id : id
as String,categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,limitAmount: null == limitAmount ? _self.limitAmount : limitAmount
as double,alertThresholdPercent: null == alertThresholdPercent ? _self.alertThresholdPercent : alertThresholdPercent
as int,
  ));
}

}

mixin _$BudgetTracking {

 int get year; int get month; int get daysElapsed; int get daysInPeriod; OverallTracking? get overall; List<CategoryTracking> get categories; double get unbudgetedSpending;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetTrackingCopyWith<BudgetTracking> get copyWith => _$BudgetTrackingCopyWithImpl<BudgetTracking>(this as BudgetTracking, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetTracking&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.daysElapsed, daysElapsed) || other.daysElapsed == daysElapsed)&&(identical(other.daysInPeriod, daysInPeriod) || other.daysInPeriod == daysInPeriod)&&(identical(other.overall, overall) || other.overall == overall)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.unbudgetedSpending, unbudgetedSpending) || other.unbudgetedSpending == unbudgetedSpending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,month,daysElapsed,daysInPeriod,overall,const DeepCollectionEquality().hash(categories),unbudgetedSpending);

@override
String toString() {
  return 'BudgetTracking(year: $year, month: $month, daysElapsed: $daysElapsed, daysInPeriod: $daysInPeriod, overall: $overall, categories: $categories, unbudgetedSpending: $unbudgetedSpending)';
}

}

abstract mixin class $BudgetTrackingCopyWith<$Res>  {
  factory $BudgetTrackingCopyWith(BudgetTracking value, $Res Function(BudgetTracking) _then) = _$BudgetTrackingCopyWithImpl;
@useResult
$Res call({
 int year, int month, int daysElapsed, int daysInPeriod, OverallTracking? overall, List<CategoryTracking> categories, double unbudgetedSpending
});

$OverallTrackingCopyWith<$Res>? get overall;

}

class _$BudgetTrackingCopyWithImpl<$Res>
    implements $BudgetTrackingCopyWith<$Res> {
  _$BudgetTrackingCopyWithImpl(this._self, this._then);

  final BudgetTracking _self;
  final $Res Function(BudgetTracking) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? daysElapsed = null,Object? daysInPeriod = null,Object? overall = freezed,Object? categories = null,Object? unbudgetedSpending = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,daysElapsed: null == daysElapsed ? _self.daysElapsed : daysElapsed
as int,daysInPeriod: null == daysInPeriod ? _self.daysInPeriod : daysInPeriod
as int,overall: freezed == overall ? _self.overall : overall
as OverallTracking?,categories: null == categories ? _self.categories : categories
as List<CategoryTracking>,unbudgetedSpending: null == unbudgetedSpending ? _self.unbudgetedSpending : unbudgetedSpending
as double,
  ));
}

@override
@pragma('vm:prefer-inline')
$OverallTrackingCopyWith<$Res>? get overall {
    if (_self.overall == null) {
    return null;
  }

  return $OverallTrackingCopyWith<$Res>(_self.overall!, (value) {
    return _then(_self.copyWith(overall: value));
  });
}
}

extension BudgetTrackingPatterns on BudgetTracking {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetTracking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetTracking() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetTracking value)  $default,){
final _that = this;
switch (_that) {
case _BudgetTracking():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetTracking value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetTracking() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month,  int daysElapsed,  int daysInPeriod,  OverallTracking? overall,  List<CategoryTracking> categories,  double unbudgetedSpending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetTracking() when $default != null:
return $default(_that.year,_that.month,_that.daysElapsed,_that.daysInPeriod,_that.overall,_that.categories,_that.unbudgetedSpending);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month,  int daysElapsed,  int daysInPeriod,  OverallTracking? overall,  List<CategoryTracking> categories,  double unbudgetedSpending)  $default,) {final _that = this;
switch (_that) {
case _BudgetTracking():
return $default(_that.year,_that.month,_that.daysElapsed,_that.daysInPeriod,_that.overall,_that.categories,_that.unbudgetedSpending);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month,  int daysElapsed,  int daysInPeriod,  OverallTracking? overall,  List<CategoryTracking> categories,  double unbudgetedSpending)?  $default,) {final _that = this;
switch (_that) {
case _BudgetTracking() when $default != null:
return $default(_that.year,_that.month,_that.daysElapsed,_that.daysInPeriod,_that.overall,_that.categories,_that.unbudgetedSpending);case _:
  return null;

}
}

}

@JsonSerializable()

class _BudgetTracking implements BudgetTracking {
  const _BudgetTracking({required this.year, required this.month, required this.daysElapsed, required this.daysInPeriod, this.overall, required final  List<CategoryTracking> categories, required this.unbudgetedSpending}): _categories = categories;
  factory _BudgetTracking.fromJson(Map<String, dynamic> json) => _$BudgetTrackingFromJson(json);

@override final  int year;
@override final  int month;
@override final  int daysElapsed;
@override final  int daysInPeriod;
@override final  OverallTracking? overall;
 final  List<CategoryTracking> _categories;
@override List<CategoryTracking> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;

  return EqualUnmodifiableListView(_categories);
}

@override final  double unbudgetedSpending;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetTrackingCopyWith<_BudgetTracking> get copyWith => __$BudgetTrackingCopyWithImpl<_BudgetTracking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetTrackingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetTracking&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.daysElapsed, daysElapsed) || other.daysElapsed == daysElapsed)&&(identical(other.daysInPeriod, daysInPeriod) || other.daysInPeriod == daysInPeriod)&&(identical(other.overall, overall) || other.overall == overall)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.unbudgetedSpending, unbudgetedSpending) || other.unbudgetedSpending == unbudgetedSpending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,month,daysElapsed,daysInPeriod,overall,const DeepCollectionEquality().hash(_categories),unbudgetedSpending);

@override
String toString() {
  return 'BudgetTracking(year: $year, month: $month, daysElapsed: $daysElapsed, daysInPeriod: $daysInPeriod, overall: $overall, categories: $categories, unbudgetedSpending: $unbudgetedSpending)';
}

}

abstract mixin class _$BudgetTrackingCopyWith<$Res> implements $BudgetTrackingCopyWith<$Res> {
  factory _$BudgetTrackingCopyWith(_BudgetTracking value, $Res Function(_BudgetTracking) _then) = __$BudgetTrackingCopyWithImpl;
@override @useResult
$Res call({
 int year, int month, int daysElapsed, int daysInPeriod, OverallTracking? overall, List<CategoryTracking> categories, double unbudgetedSpending
});

@override $OverallTrackingCopyWith<$Res>? get overall;

}

class __$BudgetTrackingCopyWithImpl<$Res>
    implements _$BudgetTrackingCopyWith<$Res> {
  __$BudgetTrackingCopyWithImpl(this._self, this._then);

  final _BudgetTracking _self;
  final $Res Function(_BudgetTracking) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? daysElapsed = null,Object? daysInPeriod = null,Object? overall = freezed,Object? categories = null,Object? unbudgetedSpending = null,}) {
  return _then(_BudgetTracking(
year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,daysElapsed: null == daysElapsed ? _self.daysElapsed : daysElapsed
as int,daysInPeriod: null == daysInPeriod ? _self.daysInPeriod : daysInPeriod
as int,overall: freezed == overall ? _self.overall : overall
as OverallTracking?,categories: null == categories ? _self._categories : categories
as List<CategoryTracking>,unbudgetedSpending: null == unbudgetedSpending ? _self.unbudgetedSpending : unbudgetedSpending
as double,
  ));
}

@override
@pragma('vm:prefer-inline')
$OverallTrackingCopyWith<$Res>? get overall {
    if (_self.overall == null) {
    return null;
  }

  return $OverallTrackingCopyWith<$Res>(_self.overall!, (value) {
    return _then(_self.copyWith(overall: value));
  });
}
}

mixin _$OverallTracking {

 double get limitAmount; double get spent;

 double get committed; double get remaining; double get usedPercent; String get status;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverallTrackingCopyWith<OverallTracking> get copyWith => _$OverallTrackingCopyWithImpl<OverallTracking>(this as OverallTracking, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverallTracking&&(identical(other.limitAmount, limitAmount) || other.limitAmount == limitAmount)&&(identical(other.spent, spent) || other.spent == spent)&&(identical(other.committed, committed) || other.committed == committed)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.usedPercent, usedPercent) || other.usedPercent == usedPercent)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,limitAmount,spent,committed,remaining,usedPercent,status);

@override
String toString() {
  return 'OverallTracking(limitAmount: $limitAmount, spent: $spent, committed: $committed, remaining: $remaining, usedPercent: $usedPercent, status: $status)';
}

}

abstract mixin class $OverallTrackingCopyWith<$Res>  {
  factory $OverallTrackingCopyWith(OverallTracking value, $Res Function(OverallTracking) _then) = _$OverallTrackingCopyWithImpl;
@useResult
$Res call({
 double limitAmount, double spent, double committed, double remaining, double usedPercent, String status
});

}

class _$OverallTrackingCopyWithImpl<$Res>
    implements $OverallTrackingCopyWith<$Res> {
  _$OverallTrackingCopyWithImpl(this._self, this._then);

  final OverallTracking _self;
  final $Res Function(OverallTracking) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? limitAmount = null,Object? spent = null,Object? committed = null,Object? remaining = null,Object? usedPercent = null,Object? status = null,}) {
  return _then(_self.copyWith(
limitAmount: null == limitAmount ? _self.limitAmount : limitAmount
as double,spent: null == spent ? _self.spent : spent
as double,committed: null == committed ? _self.committed : committed
as double,remaining: null == remaining ? _self.remaining : remaining
as double,usedPercent: null == usedPercent ? _self.usedPercent : usedPercent
as double,status: null == status ? _self.status : status
as String,
  ));
}

}

extension OverallTrackingPatterns on OverallTracking {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverallTracking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverallTracking() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverallTracking value)  $default,){
final _that = this;
switch (_that) {
case _OverallTracking():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverallTracking value)?  $default,){
final _that = this;
switch (_that) {
case _OverallTracking() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double limitAmount,  double spent,  double committed,  double remaining,  double usedPercent,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverallTracking() when $default != null:
return $default(_that.limitAmount,_that.spent,_that.committed,_that.remaining,_that.usedPercent,_that.status);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double limitAmount,  double spent,  double committed,  double remaining,  double usedPercent,  String status)  $default,) {final _that = this;
switch (_that) {
case _OverallTracking():
return $default(_that.limitAmount,_that.spent,_that.committed,_that.remaining,_that.usedPercent,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double limitAmount,  double spent,  double committed,  double remaining,  double usedPercent,  String status)?  $default,) {final _that = this;
switch (_that) {
case _OverallTracking() when $default != null:
return $default(_that.limitAmount,_that.spent,_that.committed,_that.remaining,_that.usedPercent,_that.status);case _:
  return null;

}
}

}

@JsonSerializable()

class _OverallTracking implements OverallTracking {
  const _OverallTracking({required this.limitAmount, required this.spent, this.committed = 0, required this.remaining, required this.usedPercent, required this.status});
  factory _OverallTracking.fromJson(Map<String, dynamic> json) => _$OverallTrackingFromJson(json);

@override final  double limitAmount;
@override final  double spent;

@override@JsonKey() final  double committed;
@override final  double remaining;
@override final  double usedPercent;
@override final  String status;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverallTrackingCopyWith<_OverallTracking> get copyWith => __$OverallTrackingCopyWithImpl<_OverallTracking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverallTrackingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverallTracking&&(identical(other.limitAmount, limitAmount) || other.limitAmount == limitAmount)&&(identical(other.spent, spent) || other.spent == spent)&&(identical(other.committed, committed) || other.committed == committed)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.usedPercent, usedPercent) || other.usedPercent == usedPercent)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,limitAmount,spent,committed,remaining,usedPercent,status);

@override
String toString() {
  return 'OverallTracking(limitAmount: $limitAmount, spent: $spent, committed: $committed, remaining: $remaining, usedPercent: $usedPercent, status: $status)';
}

}

abstract mixin class _$OverallTrackingCopyWith<$Res> implements $OverallTrackingCopyWith<$Res> {
  factory _$OverallTrackingCopyWith(_OverallTracking value, $Res Function(_OverallTracking) _then) = __$OverallTrackingCopyWithImpl;
@override @useResult
$Res call({
 double limitAmount, double spent, double committed, double remaining, double usedPercent, String status
});

}

class __$OverallTrackingCopyWithImpl<$Res>
    implements _$OverallTrackingCopyWith<$Res> {
  __$OverallTrackingCopyWithImpl(this._self, this._then);

  final _OverallTracking _self;
  final $Res Function(_OverallTracking) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? limitAmount = null,Object? spent = null,Object? committed = null,Object? remaining = null,Object? usedPercent = null,Object? status = null,}) {
  return _then(_OverallTracking(
limitAmount: null == limitAmount ? _self.limitAmount : limitAmount
as double,spent: null == spent ? _self.spent : spent
as double,committed: null == committed ? _self.committed : committed
as double,remaining: null == remaining ? _self.remaining : remaining
as double,usedPercent: null == usedPercent ? _self.usedPercent : usedPercent
as double,status: null == status ? _self.status : status
as String,
  ));
}

}

mixin _$CategoryTracking {

 String get categoryId; String get categoryName; String get categoryIcon; String get categoryColor; double get limitAmount; double get spent;

 double get committed; double get remaining; double get usedPercent; int get transactionCount; String get status; int get alertThresholdPercent;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTrackingCopyWith<CategoryTracking> get copyWith => _$CategoryTrackingCopyWithImpl<CategoryTracking>(this as CategoryTracking, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTracking&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.limitAmount, limitAmount) || other.limitAmount == limitAmount)&&(identical(other.spent, spent) || other.spent == spent)&&(identical(other.committed, committed) || other.committed == committed)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.usedPercent, usedPercent) || other.usedPercent == usedPercent)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.alertThresholdPercent, alertThresholdPercent) || other.alertThresholdPercent == alertThresholdPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,categoryName,categoryIcon,categoryColor,limitAmount,spent,committed,remaining,usedPercent,transactionCount,status,alertThresholdPercent);

@override
String toString() {
  return 'CategoryTracking(categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, limitAmount: $limitAmount, spent: $spent, committed: $committed, remaining: $remaining, usedPercent: $usedPercent, transactionCount: $transactionCount, status: $status, alertThresholdPercent: $alertThresholdPercent)';
}

}

abstract mixin class $CategoryTrackingCopyWith<$Res>  {
  factory $CategoryTrackingCopyWith(CategoryTracking value, $Res Function(CategoryTracking) _then) = _$CategoryTrackingCopyWithImpl;
@useResult
$Res call({
 String categoryId, String categoryName, String categoryIcon, String categoryColor, double limitAmount, double spent, double committed, double remaining, double usedPercent, int transactionCount, String status, int alertThresholdPercent
});

}

class _$CategoryTrackingCopyWithImpl<$Res>
    implements $CategoryTrackingCopyWith<$Res> {
  _$CategoryTrackingCopyWithImpl(this._self, this._then);

  final CategoryTracking _self;
  final $Res Function(CategoryTracking) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? limitAmount = null,Object? spent = null,Object? committed = null,Object? remaining = null,Object? usedPercent = null,Object? transactionCount = null,Object? status = null,Object? alertThresholdPercent = null,}) {
  return _then(_self.copyWith(
categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,limitAmount: null == limitAmount ? _self.limitAmount : limitAmount
as double,spent: null == spent ? _self.spent : spent
as double,committed: null == committed ? _self.committed : committed
as double,remaining: null == remaining ? _self.remaining : remaining
as double,usedPercent: null == usedPercent ? _self.usedPercent : usedPercent
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,status: null == status ? _self.status : status
as String,alertThresholdPercent: null == alertThresholdPercent ? _self.alertThresholdPercent : alertThresholdPercent
as int,
  ));
}

}

extension CategoryTrackingPatterns on CategoryTracking {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryTracking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryTracking() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryTracking value)  $default,){
final _that = this;
switch (_that) {
case _CategoryTracking():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryTracking value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryTracking() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double limitAmount,  double spent,  double committed,  double remaining,  double usedPercent,  int transactionCount,  String status,  int alertThresholdPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryTracking() when $default != null:
return $default(_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.limitAmount,_that.spent,_that.committed,_that.remaining,_that.usedPercent,_that.transactionCount,_that.status,_that.alertThresholdPercent);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double limitAmount,  double spent,  double committed,  double remaining,  double usedPercent,  int transactionCount,  String status,  int alertThresholdPercent)  $default,) {final _that = this;
switch (_that) {
case _CategoryTracking():
return $default(_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.limitAmount,_that.spent,_that.committed,_that.remaining,_that.usedPercent,_that.transactionCount,_that.status,_that.alertThresholdPercent);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double limitAmount,  double spent,  double committed,  double remaining,  double usedPercent,  int transactionCount,  String status,  int alertThresholdPercent)?  $default,) {final _that = this;
switch (_that) {
case _CategoryTracking() when $default != null:
return $default(_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.limitAmount,_that.spent,_that.committed,_that.remaining,_that.usedPercent,_that.transactionCount,_that.status,_that.alertThresholdPercent);case _:
  return null;

}
}

}

@JsonSerializable()

class _CategoryTracking implements CategoryTracking {
  const _CategoryTracking({required this.categoryId, required this.categoryName, required this.categoryIcon, required this.categoryColor, required this.limitAmount, required this.spent, this.committed = 0, required this.remaining, required this.usedPercent, required this.transactionCount, required this.status, required this.alertThresholdPercent});
  factory _CategoryTracking.fromJson(Map<String, dynamic> json) => _$CategoryTrackingFromJson(json);

@override final  String categoryId;
@override final  String categoryName;
@override final  String categoryIcon;
@override final  String categoryColor;
@override final  double limitAmount;
@override final  double spent;

@override@JsonKey() final  double committed;
@override final  double remaining;
@override final  double usedPercent;
@override final  int transactionCount;
@override final  String status;
@override final  int alertThresholdPercent;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTrackingCopyWith<_CategoryTracking> get copyWith => __$CategoryTrackingCopyWithImpl<_CategoryTracking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryTrackingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryTracking&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.limitAmount, limitAmount) || other.limitAmount == limitAmount)&&(identical(other.spent, spent) || other.spent == spent)&&(identical(other.committed, committed) || other.committed == committed)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.usedPercent, usedPercent) || other.usedPercent == usedPercent)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.alertThresholdPercent, alertThresholdPercent) || other.alertThresholdPercent == alertThresholdPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,categoryName,categoryIcon,categoryColor,limitAmount,spent,committed,remaining,usedPercent,transactionCount,status,alertThresholdPercent);

@override
String toString() {
  return 'CategoryTracking(categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, limitAmount: $limitAmount, spent: $spent, committed: $committed, remaining: $remaining, usedPercent: $usedPercent, transactionCount: $transactionCount, status: $status, alertThresholdPercent: $alertThresholdPercent)';
}

}

abstract mixin class _$CategoryTrackingCopyWith<$Res> implements $CategoryTrackingCopyWith<$Res> {
  factory _$CategoryTrackingCopyWith(_CategoryTracking value, $Res Function(_CategoryTracking) _then) = __$CategoryTrackingCopyWithImpl;
@override @useResult
$Res call({
 String categoryId, String categoryName, String categoryIcon, String categoryColor, double limitAmount, double spent, double committed, double remaining, double usedPercent, int transactionCount, String status, int alertThresholdPercent
});

}

class __$CategoryTrackingCopyWithImpl<$Res>
    implements _$CategoryTrackingCopyWith<$Res> {
  __$CategoryTrackingCopyWithImpl(this._self, this._then);

  final _CategoryTracking _self;
  final $Res Function(_CategoryTracking) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? limitAmount = null,Object? spent = null,Object? committed = null,Object? remaining = null,Object? usedPercent = null,Object? transactionCount = null,Object? status = null,Object? alertThresholdPercent = null,}) {
  return _then(_CategoryTracking(
categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,limitAmount: null == limitAmount ? _self.limitAmount : limitAmount
as double,spent: null == spent ? _self.spent : spent
as double,committed: null == committed ? _self.committed : committed
as double,remaining: null == remaining ? _self.remaining : remaining
as double,usedPercent: null == usedPercent ? _self.usedPercent : usedPercent
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,status: null == status ? _self.status : status
as String,alertThresholdPercent: null == alertThresholdPercent ? _self.alertThresholdPercent : alertThresholdPercent
as int,
  ));
}

}