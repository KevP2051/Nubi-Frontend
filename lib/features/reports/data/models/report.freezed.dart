part of 'report.dart';

T _$identity<T>(T value) => value;

mixin _$CategoryBreakdown {

 String get from; String get to; TransactionType get type; double get total; List<CategorySlice> get categories;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryBreakdownCopyWith<CategoryBreakdown> get copyWith => _$CategoryBreakdownCopyWithImpl<CategoryBreakdown>(this as CategoryBreakdown, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryBreakdown&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.type, type) || other.type == type)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.categories, categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,type,total,const DeepCollectionEquality().hash(categories));

@override
String toString() {
  return 'CategoryBreakdown(from: $from, to: $to, type: $type, total: $total, categories: $categories)';
}

}

abstract mixin class $CategoryBreakdownCopyWith<$Res>  {
  factory $CategoryBreakdownCopyWith(CategoryBreakdown value, $Res Function(CategoryBreakdown) _then) = _$CategoryBreakdownCopyWithImpl;
@useResult
$Res call({
 String from, String to, TransactionType type, double total, List<CategorySlice> categories
});

}

class _$CategoryBreakdownCopyWithImpl<$Res>
    implements $CategoryBreakdownCopyWith<$Res> {
  _$CategoryBreakdownCopyWithImpl(this._self, this._then);

  final CategoryBreakdown _self;
  final $Res Function(CategoryBreakdown) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? type = null,Object? total = null,Object? categories = null,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from
as String,to: null == to ? _self.to : to
as String,type: null == type ? _self.type : type
as TransactionType,total: null == total ? _self.total : total
as double,categories: null == categories ? _self.categories : categories
as List<CategorySlice>,
  ));
}

}

extension CategoryBreakdownPatterns on CategoryBreakdown {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryBreakdown value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryBreakdown() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryBreakdown value)  $default,){
final _that = this;
switch (_that) {
case _CategoryBreakdown():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryBreakdown value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryBreakdown() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  TransactionType type,  double total,  List<CategorySlice> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryBreakdown() when $default != null:
return $default(_that.from,_that.to,_that.type,_that.total,_that.categories);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  TransactionType type,  double total,  List<CategorySlice> categories)  $default,) {final _that = this;
switch (_that) {
case _CategoryBreakdown():
return $default(_that.from,_that.to,_that.type,_that.total,_that.categories);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  TransactionType type,  double total,  List<CategorySlice> categories)?  $default,) {final _that = this;
switch (_that) {
case _CategoryBreakdown() when $default != null:
return $default(_that.from,_that.to,_that.type,_that.total,_that.categories);case _:
  return null;

}
}

}

@JsonSerializable()

class _CategoryBreakdown implements CategoryBreakdown {
  const _CategoryBreakdown({required this.from, required this.to, required this.type, required this.total, final  List<CategorySlice> categories = const <CategorySlice>[]}): _categories = categories;
  factory _CategoryBreakdown.fromJson(Map<String, dynamic> json) => _$CategoryBreakdownFromJson(json);

@override final  String from;
@override final  String to;
@override final  TransactionType type;
@override final  double total;
 final  List<CategorySlice> _categories;
@override@JsonKey() List<CategorySlice> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;

  return EqualUnmodifiableListView(_categories);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryBreakdownCopyWith<_CategoryBreakdown> get copyWith => __$CategoryBreakdownCopyWithImpl<_CategoryBreakdown>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryBreakdownToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryBreakdown&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.type, type) || other.type == type)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._categories, _categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,type,total,const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'CategoryBreakdown(from: $from, to: $to, type: $type, total: $total, categories: $categories)';
}

}

abstract mixin class _$CategoryBreakdownCopyWith<$Res> implements $CategoryBreakdownCopyWith<$Res> {
  factory _$CategoryBreakdownCopyWith(_CategoryBreakdown value, $Res Function(_CategoryBreakdown) _then) = __$CategoryBreakdownCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, TransactionType type, double total, List<CategorySlice> categories
});

}

class __$CategoryBreakdownCopyWithImpl<$Res>
    implements _$CategoryBreakdownCopyWith<$Res> {
  __$CategoryBreakdownCopyWithImpl(this._self, this._then);

  final _CategoryBreakdown _self;
  final $Res Function(_CategoryBreakdown) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? type = null,Object? total = null,Object? categories = null,}) {
  return _then(_CategoryBreakdown(
from: null == from ? _self.from : from
as String,to: null == to ? _self.to : to
as String,type: null == type ? _self.type : type
as TransactionType,total: null == total ? _self.total : total
as double,categories: null == categories ? _self._categories : categories
as List<CategorySlice>,
  ));
}

}

mixin _$CategorySlice {

 String get categoryId; String get name; String get icon; String get color; double get total;
 double get percent; int get transactionCount;
 double get average;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorySliceCopyWith<CategorySlice> get copyWith => _$CategorySliceCopyWithImpl<CategorySlice>(this as CategorySlice, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorySlice&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.total, total) || other.total == total)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.average, average) || other.average == average));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,name,icon,color,total,percent,transactionCount,average);

@override
String toString() {
  return 'CategorySlice(categoryId: $categoryId, name: $name, icon: $icon, color: $color, total: $total, percent: $percent, transactionCount: $transactionCount, average: $average)';
}

}

abstract mixin class $CategorySliceCopyWith<$Res>  {
  factory $CategorySliceCopyWith(CategorySlice value, $Res Function(CategorySlice) _then) = _$CategorySliceCopyWithImpl;
@useResult
$Res call({
 String categoryId, String name, String icon, String color, double total, double percent, int transactionCount, double average
});

}

class _$CategorySliceCopyWithImpl<$Res>
    implements $CategorySliceCopyWith<$Res> {
  _$CategorySliceCopyWithImpl(this._self, this._then);

  final CategorySlice _self;
  final $Res Function(CategorySlice) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? name = null,Object? icon = null,Object? color = null,Object? total = null,Object? percent = null,Object? transactionCount = null,Object? average = null,}) {
  return _then(_self.copyWith(
categoryId: null == categoryId ? _self.categoryId : categoryId
as String,name: null == name ? _self.name : name
as String,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,total: null == total ? _self.total : total
as double,percent: null == percent ? _self.percent : percent
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,average: null == average ? _self.average : average
as double,
  ));
}

}

extension CategorySlicePatterns on CategorySlice {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategorySlice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategorySlice() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategorySlice value)  $default,){
final _that = this;
switch (_that) {
case _CategorySlice():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategorySlice value)?  $default,){
final _that = this;
switch (_that) {
case _CategorySlice() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String categoryId,  String name,  String icon,  String color,  double total,  double percent,  int transactionCount,  double average)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategorySlice() when $default != null:
return $default(_that.categoryId,_that.name,_that.icon,_that.color,_that.total,_that.percent,_that.transactionCount,_that.average);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String categoryId,  String name,  String icon,  String color,  double total,  double percent,  int transactionCount,  double average)  $default,) {final _that = this;
switch (_that) {
case _CategorySlice():
return $default(_that.categoryId,_that.name,_that.icon,_that.color,_that.total,_that.percent,_that.transactionCount,_that.average);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String categoryId,  String name,  String icon,  String color,  double total,  double percent,  int transactionCount,  double average)?  $default,) {final _that = this;
switch (_that) {
case _CategorySlice() when $default != null:
return $default(_that.categoryId,_that.name,_that.icon,_that.color,_that.total,_that.percent,_that.transactionCount,_that.average);case _:
  return null;

}
}

}

@JsonSerializable()

class _CategorySlice implements CategorySlice {
  const _CategorySlice({required this.categoryId, required this.name, required this.icon, required this.color, required this.total, required this.percent, required this.transactionCount, required this.average});
  factory _CategorySlice.fromJson(Map<String, dynamic> json) => _$CategorySliceFromJson(json);

@override final  String categoryId;
@override final  String name;
@override final  String icon;
@override final  String color;
@override final  double total;

@override final  double percent;
@override final  int transactionCount;

@override final  double average;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategorySliceCopyWith<_CategorySlice> get copyWith => __$CategorySliceCopyWithImpl<_CategorySlice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategorySliceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategorySlice&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.total, total) || other.total == total)&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.average, average) || other.average == average));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,name,icon,color,total,percent,transactionCount,average);

@override
String toString() {
  return 'CategorySlice(categoryId: $categoryId, name: $name, icon: $icon, color: $color, total: $total, percent: $percent, transactionCount: $transactionCount, average: $average)';
}

}

abstract mixin class _$CategorySliceCopyWith<$Res> implements $CategorySliceCopyWith<$Res> {
  factory _$CategorySliceCopyWith(_CategorySlice value, $Res Function(_CategorySlice) _then) = __$CategorySliceCopyWithImpl;
@override @useResult
$Res call({
 String categoryId, String name, String icon, String color, double total, double percent, int transactionCount, double average
});

}

class __$CategorySliceCopyWithImpl<$Res>
    implements _$CategorySliceCopyWith<$Res> {
  __$CategorySliceCopyWithImpl(this._self, this._then);

  final _CategorySlice _self;
  final $Res Function(_CategorySlice) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? name = null,Object? icon = null,Object? color = null,Object? total = null,Object? percent = null,Object? transactionCount = null,Object? average = null,}) {
  return _then(_CategorySlice(
categoryId: null == categoryId ? _self.categoryId : categoryId
as String,name: null == name ? _self.name : name
as String,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,total: null == total ? _self.total : total
as double,percent: null == percent ? _self.percent : percent
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,average: null == average ? _self.average : average
as double,
  ));
}

}

mixin _$BalanceEvolution {

 String get from; String get to; Granularity get granularity; double get openingBalance; List<BalancePoint> get points;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BalanceEvolutionCopyWith<BalanceEvolution> get copyWith => _$BalanceEvolutionCopyWithImpl<BalanceEvolution>(this as BalanceEvolution, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BalanceEvolution&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.granularity, granularity) || other.granularity == granularity)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&const DeepCollectionEquality().equals(other.points, points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,granularity,openingBalance,const DeepCollectionEquality().hash(points));

@override
String toString() {
  return 'BalanceEvolution(from: $from, to: $to, granularity: $granularity, openingBalance: $openingBalance, points: $points)';
}

}

abstract mixin class $BalanceEvolutionCopyWith<$Res>  {
  factory $BalanceEvolutionCopyWith(BalanceEvolution value, $Res Function(BalanceEvolution) _then) = _$BalanceEvolutionCopyWithImpl;
@useResult
$Res call({
 String from, String to, Granularity granularity, double openingBalance, List<BalancePoint> points
});

}

class _$BalanceEvolutionCopyWithImpl<$Res>
    implements $BalanceEvolutionCopyWith<$Res> {
  _$BalanceEvolutionCopyWithImpl(this._self, this._then);

  final BalanceEvolution _self;
  final $Res Function(BalanceEvolution) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? granularity = null,Object? openingBalance = null,Object? points = null,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from
as String,to: null == to ? _self.to : to
as String,granularity: null == granularity ? _self.granularity : granularity
as Granularity,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance
as double,points: null == points ? _self.points : points
as List<BalancePoint>,
  ));
}

}

extension BalanceEvolutionPatterns on BalanceEvolution {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BalanceEvolution value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BalanceEvolution() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BalanceEvolution value)  $default,){
final _that = this;
switch (_that) {
case _BalanceEvolution():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BalanceEvolution value)?  $default,){
final _that = this;
switch (_that) {
case _BalanceEvolution() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  Granularity granularity,  double openingBalance,  List<BalancePoint> points)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BalanceEvolution() when $default != null:
return $default(_that.from,_that.to,_that.granularity,_that.openingBalance,_that.points);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  Granularity granularity,  double openingBalance,  List<BalancePoint> points)  $default,) {final _that = this;
switch (_that) {
case _BalanceEvolution():
return $default(_that.from,_that.to,_that.granularity,_that.openingBalance,_that.points);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  Granularity granularity,  double openingBalance,  List<BalancePoint> points)?  $default,) {final _that = this;
switch (_that) {
case _BalanceEvolution() when $default != null:
return $default(_that.from,_that.to,_that.granularity,_that.openingBalance,_that.points);case _:
  return null;

}
}

}

@JsonSerializable()

class _BalanceEvolution implements BalanceEvolution {
  const _BalanceEvolution({required this.from, required this.to, required this.granularity, required this.openingBalance, final  List<BalancePoint> points = const <BalancePoint>[]}): _points = points;
  factory _BalanceEvolution.fromJson(Map<String, dynamic> json) => _$BalanceEvolutionFromJson(json);

@override final  String from;
@override final  String to;
@override final  Granularity granularity;
@override final  double openingBalance;
 final  List<BalancePoint> _points;
@override@JsonKey() List<BalancePoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;

  return EqualUnmodifiableListView(_points);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BalanceEvolutionCopyWith<_BalanceEvolution> get copyWith => __$BalanceEvolutionCopyWithImpl<_BalanceEvolution>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BalanceEvolutionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BalanceEvolution&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.granularity, granularity) || other.granularity == granularity)&&(identical(other.openingBalance, openingBalance) || other.openingBalance == openingBalance)&&const DeepCollectionEquality().equals(other._points, _points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,granularity,openingBalance,const DeepCollectionEquality().hash(_points));

@override
String toString() {
  return 'BalanceEvolution(from: $from, to: $to, granularity: $granularity, openingBalance: $openingBalance, points: $points)';
}

}

abstract mixin class _$BalanceEvolutionCopyWith<$Res> implements $BalanceEvolutionCopyWith<$Res> {
  factory _$BalanceEvolutionCopyWith(_BalanceEvolution value, $Res Function(_BalanceEvolution) _then) = __$BalanceEvolutionCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, Granularity granularity, double openingBalance, List<BalancePoint> points
});

}

class __$BalanceEvolutionCopyWithImpl<$Res>
    implements _$BalanceEvolutionCopyWith<$Res> {
  __$BalanceEvolutionCopyWithImpl(this._self, this._then);

  final _BalanceEvolution _self;
  final $Res Function(_BalanceEvolution) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? granularity = null,Object? openingBalance = null,Object? points = null,}) {
  return _then(_BalanceEvolution(
from: null == from ? _self.from : from
as String,to: null == to ? _self.to : to
as String,granularity: null == granularity ? _self.granularity : granularity
as Granularity,openingBalance: null == openingBalance ? _self.openingBalance : openingBalance
as double,points: null == points ? _self._points : points
as List<BalancePoint>,
  ));
}

}

mixin _$BalancePoint {

 String get date; double get income; double get expense; double get net;
 double get balance; int get transactionCount;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BalancePointCopyWith<BalancePoint> get copyWith => _$BalancePointCopyWithImpl<BalancePoint>(this as BalancePoint, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BalancePoint&&(identical(other.date, date) || other.date == date)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,income,expense,net,balance,transactionCount);

@override
String toString() {
  return 'BalancePoint(date: $date, income: $income, expense: $expense, net: $net, balance: $balance, transactionCount: $transactionCount)';
}

}

abstract mixin class $BalancePointCopyWith<$Res>  {
  factory $BalancePointCopyWith(BalancePoint value, $Res Function(BalancePoint) _then) = _$BalancePointCopyWithImpl;
@useResult
$Res call({
 String date, double income, double expense, double net, double balance, int transactionCount
});

}

class _$BalancePointCopyWithImpl<$Res>
    implements $BalancePointCopyWith<$Res> {
  _$BalancePointCopyWithImpl(this._self, this._then);

  final BalancePoint _self;
  final $Res Function(BalancePoint) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? income = null,Object? expense = null,Object? net = null,Object? balance = null,Object? transactionCount = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date
as String,income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,balance: null == balance ? _self.balance : balance
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,
  ));
}

}

extension BalancePointPatterns on BalancePoint {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BalancePoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BalancePoint() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BalancePoint value)  $default,){
final _that = this;
switch (_that) {
case _BalancePoint():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BalancePoint value)?  $default,){
final _that = this;
switch (_that) {
case _BalancePoint() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  double income,  double expense,  double net,  double balance,  int transactionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BalancePoint() when $default != null:
return $default(_that.date,_that.income,_that.expense,_that.net,_that.balance,_that.transactionCount);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  double income,  double expense,  double net,  double balance,  int transactionCount)  $default,) {final _that = this;
switch (_that) {
case _BalancePoint():
return $default(_that.date,_that.income,_that.expense,_that.net,_that.balance,_that.transactionCount);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  double income,  double expense,  double net,  double balance,  int transactionCount)?  $default,) {final _that = this;
switch (_that) {
case _BalancePoint() when $default != null:
return $default(_that.date,_that.income,_that.expense,_that.net,_that.balance,_that.transactionCount);case _:
  return null;

}
}

}

@JsonSerializable()

class _BalancePoint implements BalancePoint {
  const _BalancePoint({required this.date, required this.income, required this.expense, required this.net, required this.balance, required this.transactionCount});
  factory _BalancePoint.fromJson(Map<String, dynamic> json) => _$BalancePointFromJson(json);

@override final  String date;
@override final  double income;
@override final  double expense;
@override final  double net;

@override final  double balance;
@override final  int transactionCount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BalancePointCopyWith<_BalancePoint> get copyWith => __$BalancePointCopyWithImpl<_BalancePoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BalancePointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BalancePoint&&(identical(other.date, date) || other.date == date)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,income,expense,net,balance,transactionCount);

@override
String toString() {
  return 'BalancePoint(date: $date, income: $income, expense: $expense, net: $net, balance: $balance, transactionCount: $transactionCount)';
}

}

abstract mixin class _$BalancePointCopyWith<$Res> implements $BalancePointCopyWith<$Res> {
  factory _$BalancePointCopyWith(_BalancePoint value, $Res Function(_BalancePoint) _then) = __$BalancePointCopyWithImpl;
@override @useResult
$Res call({
 String date, double income, double expense, double net, double balance, int transactionCount
});

}

class __$BalancePointCopyWithImpl<$Res>
    implements _$BalancePointCopyWith<$Res> {
  __$BalancePointCopyWithImpl(this._self, this._then);

  final _BalancePoint _self;
  final $Res Function(_BalancePoint) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? income = null,Object? expense = null,Object? net = null,Object? balance = null,Object? transactionCount = null,}) {
  return _then(_BalancePoint(
date: null == date ? _self.date : date
as String,income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,balance: null == balance ? _self.balance : balance
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,
  ));
}

}

mixin _$MonthlyComparison {

 List<MonthSummary> get months; Averages get averages;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyComparisonCopyWith<MonthlyComparison> get copyWith => _$MonthlyComparisonCopyWithImpl<MonthlyComparison>(this as MonthlyComparison, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyComparison&&const DeepCollectionEquality().equals(other.months, months)&&(identical(other.averages, averages) || other.averages == averages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(months),averages);

@override
String toString() {
  return 'MonthlyComparison(months: $months, averages: $averages)';
}

}

abstract mixin class $MonthlyComparisonCopyWith<$Res>  {
  factory $MonthlyComparisonCopyWith(MonthlyComparison value, $Res Function(MonthlyComparison) _then) = _$MonthlyComparisonCopyWithImpl;
@useResult
$Res call({
 List<MonthSummary> months, Averages averages
});

$AveragesCopyWith<$Res> get averages;

}

class _$MonthlyComparisonCopyWithImpl<$Res>
    implements $MonthlyComparisonCopyWith<$Res> {
  _$MonthlyComparisonCopyWithImpl(this._self, this._then);

  final MonthlyComparison _self;
  final $Res Function(MonthlyComparison) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? months = null,Object? averages = null,}) {
  return _then(_self.copyWith(
months: null == months ? _self.months : months
as List<MonthSummary>,averages: null == averages ? _self.averages : averages
as Averages,
  ));
}

@override
@pragma('vm:prefer-inline')
$AveragesCopyWith<$Res> get averages {

  return $AveragesCopyWith<$Res>(_self.averages, (value) {
    return _then(_self.copyWith(averages: value));
  });
}
}

extension MonthlyComparisonPatterns on MonthlyComparison {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyComparison value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyComparison() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyComparison value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyComparison():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyComparison value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyComparison() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MonthSummary> months,  Averages averages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyComparison() when $default != null:
return $default(_that.months,_that.averages);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MonthSummary> months,  Averages averages)  $default,) {final _that = this;
switch (_that) {
case _MonthlyComparison():
return $default(_that.months,_that.averages);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MonthSummary> months,  Averages averages)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyComparison() when $default != null:
return $default(_that.months,_that.averages);case _:
  return null;

}
}

}

@JsonSerializable()

class _MonthlyComparison implements MonthlyComparison {
  const _MonthlyComparison({final  List<MonthSummary> months = const <MonthSummary>[], required this.averages}): _months = months;
  factory _MonthlyComparison.fromJson(Map<String, dynamic> json) => _$MonthlyComparisonFromJson(json);

 final  List<MonthSummary> _months;
@override@JsonKey() List<MonthSummary> get months {
  if (_months is EqualUnmodifiableListView) return _months;

  return EqualUnmodifiableListView(_months);
}

@override final  Averages averages;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyComparisonCopyWith<_MonthlyComparison> get copyWith => __$MonthlyComparisonCopyWithImpl<_MonthlyComparison>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlyComparisonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyComparison&&const DeepCollectionEquality().equals(other._months, _months)&&(identical(other.averages, averages) || other.averages == averages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_months),averages);

@override
String toString() {
  return 'MonthlyComparison(months: $months, averages: $averages)';
}

}

abstract mixin class _$MonthlyComparisonCopyWith<$Res> implements $MonthlyComparisonCopyWith<$Res> {
  factory _$MonthlyComparisonCopyWith(_MonthlyComparison value, $Res Function(_MonthlyComparison) _then) = __$MonthlyComparisonCopyWithImpl;
@override @useResult
$Res call({
 List<MonthSummary> months, Averages averages
});

@override $AveragesCopyWith<$Res> get averages;

}

class __$MonthlyComparisonCopyWithImpl<$Res>
    implements _$MonthlyComparisonCopyWith<$Res> {
  __$MonthlyComparisonCopyWithImpl(this._self, this._then);

  final _MonthlyComparison _self;
  final $Res Function(_MonthlyComparison) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? months = null,Object? averages = null,}) {
  return _then(_MonthlyComparison(
months: null == months ? _self._months : months
as List<MonthSummary>,averages: null == averages ? _self.averages : averages
as Averages,
  ));
}

@override
@pragma('vm:prefer-inline')
$AveragesCopyWith<$Res> get averages {

  return $AveragesCopyWith<$Res>(_self.averages, (value) {
    return _then(_self.copyWith(averages: value));
  });
}
}

mixin _$MonthSummary {

 int get year; int get month;
 String get label; double get income; double get expense; double get net; int get transactionCount;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthSummaryCopyWith<MonthSummary> get copyWith => _$MonthSummaryCopyWithImpl<MonthSummary>(this as MonthSummary, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthSummary&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.label, label) || other.label == label)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,month,label,income,expense,net,transactionCount);

@override
String toString() {
  return 'MonthSummary(year: $year, month: $month, label: $label, income: $income, expense: $expense, net: $net, transactionCount: $transactionCount)';
}

}

abstract mixin class $MonthSummaryCopyWith<$Res>  {
  factory $MonthSummaryCopyWith(MonthSummary value, $Res Function(MonthSummary) _then) = _$MonthSummaryCopyWithImpl;
@useResult
$Res call({
 int year, int month, String label, double income, double expense, double net, int transactionCount
});

}

class _$MonthSummaryCopyWithImpl<$Res>
    implements $MonthSummaryCopyWith<$Res> {
  _$MonthSummaryCopyWithImpl(this._self, this._then);

  final MonthSummary _self;
  final $Res Function(MonthSummary) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? label = null,Object? income = null,Object? expense = null,Object? net = null,Object? transactionCount = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,label: null == label ? _self.label : label
as String,income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,
  ));
}

}

extension MonthSummaryPatterns on MonthSummary {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthSummary value)  $default,){
final _that = this;
switch (_that) {
case _MonthSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthSummary value)?  $default,){
final _that = this;
switch (_that) {
case _MonthSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month,  String label,  double income,  double expense,  double net,  int transactionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthSummary() when $default != null:
return $default(_that.year,_that.month,_that.label,_that.income,_that.expense,_that.net,_that.transactionCount);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month,  String label,  double income,  double expense,  double net,  int transactionCount)  $default,) {final _that = this;
switch (_that) {
case _MonthSummary():
return $default(_that.year,_that.month,_that.label,_that.income,_that.expense,_that.net,_that.transactionCount);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month,  String label,  double income,  double expense,  double net,  int transactionCount)?  $default,) {final _that = this;
switch (_that) {
case _MonthSummary() when $default != null:
return $default(_that.year,_that.month,_that.label,_that.income,_that.expense,_that.net,_that.transactionCount);case _:
  return null;

}
}

}

@JsonSerializable()

class _MonthSummary implements MonthSummary {
  const _MonthSummary({required this.year, required this.month, required this.label, required this.income, required this.expense, required this.net, required this.transactionCount});
  factory _MonthSummary.fromJson(Map<String, dynamic> json) => _$MonthSummaryFromJson(json);

@override final  int year;
@override final  int month;

@override final  String label;
@override final  double income;
@override final  double expense;
@override final  double net;
@override final  int transactionCount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthSummaryCopyWith<_MonthSummary> get copyWith => __$MonthSummaryCopyWithImpl<_MonthSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthSummary&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.label, label) || other.label == label)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,month,label,income,expense,net,transactionCount);

@override
String toString() {
  return 'MonthSummary(year: $year, month: $month, label: $label, income: $income, expense: $expense, net: $net, transactionCount: $transactionCount)';
}

}

abstract mixin class _$MonthSummaryCopyWith<$Res> implements $MonthSummaryCopyWith<$Res> {
  factory _$MonthSummaryCopyWith(_MonthSummary value, $Res Function(_MonthSummary) _then) = __$MonthSummaryCopyWithImpl;
@override @useResult
$Res call({
 int year, int month, String label, double income, double expense, double net, int transactionCount
});

}

class __$MonthSummaryCopyWithImpl<$Res>
    implements _$MonthSummaryCopyWith<$Res> {
  __$MonthSummaryCopyWithImpl(this._self, this._then);

  final _MonthSummary _self;
  final $Res Function(_MonthSummary) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? label = null,Object? income = null,Object? expense = null,Object? net = null,Object? transactionCount = null,}) {
  return _then(_MonthSummary(
year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,label: null == label ? _self.label : label
as String,income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,
  ));
}

}

mixin _$Averages {

 double get income; double get expense; double get net;

 double? get savingsRate;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AveragesCopyWith<Averages> get copyWith => _$AveragesCopyWithImpl<Averages>(this as Averages, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Averages&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.savingsRate, savingsRate) || other.savingsRate == savingsRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,income,expense,net,savingsRate);

@override
String toString() {
  return 'Averages(income: $income, expense: $expense, net: $net, savingsRate: $savingsRate)';
}

}

abstract mixin class $AveragesCopyWith<$Res>  {
  factory $AveragesCopyWith(Averages value, $Res Function(Averages) _then) = _$AveragesCopyWithImpl;
@useResult
$Res call({
 double income, double expense, double net, double? savingsRate
});

}

class _$AveragesCopyWithImpl<$Res>
    implements $AveragesCopyWith<$Res> {
  _$AveragesCopyWithImpl(this._self, this._then);

  final Averages _self;
  final $Res Function(Averages) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? income = null,Object? expense = null,Object? net = null,Object? savingsRate = freezed,}) {
  return _then(_self.copyWith(
income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,savingsRate: freezed == savingsRate ? _self.savingsRate : savingsRate
as double?,
  ));
}

}

extension AveragesPatterns on Averages {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Averages value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Averages() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Averages value)  $default,){
final _that = this;
switch (_that) {
case _Averages():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Averages value)?  $default,){
final _that = this;
switch (_that) {
case _Averages() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double income,  double expense,  double net,  double? savingsRate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Averages() when $default != null:
return $default(_that.income,_that.expense,_that.net,_that.savingsRate);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double income,  double expense,  double net,  double? savingsRate)  $default,) {final _that = this;
switch (_that) {
case _Averages():
return $default(_that.income,_that.expense,_that.net,_that.savingsRate);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double income,  double expense,  double net,  double? savingsRate)?  $default,) {final _that = this;
switch (_that) {
case _Averages() when $default != null:
return $default(_that.income,_that.expense,_that.net,_that.savingsRate);case _:
  return null;

}
}

}

@JsonSerializable()

class _Averages implements Averages {
  const _Averages({required this.income, required this.expense, required this.net, this.savingsRate});
  factory _Averages.fromJson(Map<String, dynamic> json) => _$AveragesFromJson(json);

@override final  double income;
@override final  double expense;
@override final  double net;

@override final  double? savingsRate;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AveragesCopyWith<_Averages> get copyWith => __$AveragesCopyWithImpl<_Averages>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AveragesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Averages&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.savingsRate, savingsRate) || other.savingsRate == savingsRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,income,expense,net,savingsRate);

@override
String toString() {
  return 'Averages(income: $income, expense: $expense, net: $net, savingsRate: $savingsRate)';
}

}

abstract mixin class _$AveragesCopyWith<$Res> implements $AveragesCopyWith<$Res> {
  factory _$AveragesCopyWith(_Averages value, $Res Function(_Averages) _then) = __$AveragesCopyWithImpl;
@override @useResult
$Res call({
 double income, double expense, double net, double? savingsRate
});

}

class __$AveragesCopyWithImpl<$Res>
    implements _$AveragesCopyWith<$Res> {
  __$AveragesCopyWithImpl(this._self, this._then);

  final _Averages _self;
  final $Res Function(_Averages) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? income = null,Object? expense = null,Object? net = null,Object? savingsRate = freezed,}) {
  return _then(_Averages(
income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,savingsRate: freezed == savingsRate ? _self.savingsRate : savingsRate
as double?,
  ));
}

}

mixin _$Trend {

 TransactionType get type; Granularity get granularity; List<TrendPoint> get points; double get average; String get direction; double? get changePercent;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrendCopyWith<Trend> get copyWith => _$TrendCopyWithImpl<Trend>(this as Trend, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Trend&&(identical(other.type, type) || other.type == type)&&(identical(other.granularity, granularity) || other.granularity == granularity)&&const DeepCollectionEquality().equals(other.points, points)&&(identical(other.average, average) || other.average == average)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.changePercent, changePercent) || other.changePercent == changePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,granularity,const DeepCollectionEquality().hash(points),average,direction,changePercent);

@override
String toString() {
  return 'Trend(type: $type, granularity: $granularity, points: $points, average: $average, direction: $direction, changePercent: $changePercent)';
}

}

abstract mixin class $TrendCopyWith<$Res>  {
  factory $TrendCopyWith(Trend value, $Res Function(Trend) _then) = _$TrendCopyWithImpl;
@useResult
$Res call({
 TransactionType type, Granularity granularity, List<TrendPoint> points, double average, String direction, double? changePercent
});

}

class _$TrendCopyWithImpl<$Res>
    implements $TrendCopyWith<$Res> {
  _$TrendCopyWithImpl(this._self, this._then);

  final Trend _self;
  final $Res Function(Trend) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? granularity = null,Object? points = null,Object? average = null,Object? direction = null,Object? changePercent = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type
as TransactionType,granularity: null == granularity ? _self.granularity : granularity
as Granularity,points: null == points ? _self.points : points
as List<TrendPoint>,average: null == average ? _self.average : average
as double,direction: null == direction ? _self.direction : direction
as String,changePercent: freezed == changePercent ? _self.changePercent : changePercent
as double?,
  ));
}

}

extension TrendPatterns on Trend {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Trend value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Trend() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Trend value)  $default,){
final _that = this;
switch (_that) {
case _Trend():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Trend value)?  $default,){
final _that = this;
switch (_that) {
case _Trend() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionType type,  Granularity granularity,  List<TrendPoint> points,  double average,  String direction,  double? changePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Trend() when $default != null:
return $default(_that.type,_that.granularity,_that.points,_that.average,_that.direction,_that.changePercent);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionType type,  Granularity granularity,  List<TrendPoint> points,  double average,  String direction,  double? changePercent)  $default,) {final _that = this;
switch (_that) {
case _Trend():
return $default(_that.type,_that.granularity,_that.points,_that.average,_that.direction,_that.changePercent);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionType type,  Granularity granularity,  List<TrendPoint> points,  double average,  String direction,  double? changePercent)?  $default,) {final _that = this;
switch (_that) {
case _Trend() when $default != null:
return $default(_that.type,_that.granularity,_that.points,_that.average,_that.direction,_that.changePercent);case _:
  return null;

}
}

}

@JsonSerializable()

class _Trend extends Trend {
  const _Trend({required this.type, required this.granularity, final  List<TrendPoint> points = const <TrendPoint>[], required this.average, required this.direction, this.changePercent}): _points = points,super._();
  factory _Trend.fromJson(Map<String, dynamic> json) => _$TrendFromJson(json);

@override final  TransactionType type;
@override final  Granularity granularity;
 final  List<TrendPoint> _points;
@override@JsonKey() List<TrendPoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;

  return EqualUnmodifiableListView(_points);
}

@override final  double average;
@override final  String direction;
@override final  double? changePercent;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrendCopyWith<_Trend> get copyWith => __$TrendCopyWithImpl<_Trend>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrendToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Trend&&(identical(other.type, type) || other.type == type)&&(identical(other.granularity, granularity) || other.granularity == granularity)&&const DeepCollectionEquality().equals(other._points, _points)&&(identical(other.average, average) || other.average == average)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.changePercent, changePercent) || other.changePercent == changePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,granularity,const DeepCollectionEquality().hash(_points),average,direction,changePercent);

@override
String toString() {
  return 'Trend(type: $type, granularity: $granularity, points: $points, average: $average, direction: $direction, changePercent: $changePercent)';
}

}

abstract mixin class _$TrendCopyWith<$Res> implements $TrendCopyWith<$Res> {
  factory _$TrendCopyWith(_Trend value, $Res Function(_Trend) _then) = __$TrendCopyWithImpl;
@override @useResult
$Res call({
 TransactionType type, Granularity granularity, List<TrendPoint> points, double average, String direction, double? changePercent
});

}

class __$TrendCopyWithImpl<$Res>
    implements _$TrendCopyWith<$Res> {
  __$TrendCopyWithImpl(this._self, this._then);

  final _Trend _self;
  final $Res Function(_Trend) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? granularity = null,Object? points = null,Object? average = null,Object? direction = null,Object? changePercent = freezed,}) {
  return _then(_Trend(
type: null == type ? _self.type : type
as TransactionType,granularity: null == granularity ? _self.granularity : granularity
as Granularity,points: null == points ? _self._points : points
as List<TrendPoint>,average: null == average ? _self.average : average
as double,direction: null == direction ? _self.direction : direction
as String,changePercent: freezed == changePercent ? _self.changePercent : changePercent
as double?,
  ));
}

}

mixin _$TrendPoint {

 String get date; String get label; double get amount;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrendPointCopyWith<TrendPoint> get copyWith => _$TrendPointCopyWithImpl<TrendPoint>(this as TrendPoint, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrendPoint&&(identical(other.date, date) || other.date == date)&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,label,amount);

@override
String toString() {
  return 'TrendPoint(date: $date, label: $label, amount: $amount)';
}

}

abstract mixin class $TrendPointCopyWith<$Res>  {
  factory $TrendPointCopyWith(TrendPoint value, $Res Function(TrendPoint) _then) = _$TrendPointCopyWithImpl;
@useResult
$Res call({
 String date, String label, double amount
});

}

class _$TrendPointCopyWithImpl<$Res>
    implements $TrendPointCopyWith<$Res> {
  _$TrendPointCopyWithImpl(this._self, this._then);

  final TrendPoint _self;
  final $Res Function(TrendPoint) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? label = null,Object? amount = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date
as String,label: null == label ? _self.label : label
as String,amount: null == amount ? _self.amount : amount
as double,
  ));
}

}

extension TrendPointPatterns on TrendPoint {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrendPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrendPoint value)  $default,){
final _that = this;
switch (_that) {
case _TrendPoint():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrendPoint value)?  $default,){
final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String label,  double amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
return $default(_that.date,_that.label,_that.amount);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String label,  double amount)  $default,) {final _that = this;
switch (_that) {
case _TrendPoint():
return $default(_that.date,_that.label,_that.amount);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String label,  double amount)?  $default,) {final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
return $default(_that.date,_that.label,_that.amount);case _:
  return null;

}
}

}

@JsonSerializable()

class _TrendPoint implements TrendPoint {
  const _TrendPoint({required this.date, required this.label, required this.amount});
  factory _TrendPoint.fromJson(Map<String, dynamic> json) => _$TrendPointFromJson(json);

@override final  String date;
@override final  String label;
@override final  double amount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrendPointCopyWith<_TrendPoint> get copyWith => __$TrendPointCopyWithImpl<_TrendPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrendPointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrendPoint&&(identical(other.date, date) || other.date == date)&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,label,amount);

@override
String toString() {
  return 'TrendPoint(date: $date, label: $label, amount: $amount)';
}

}

abstract mixin class _$TrendPointCopyWith<$Res> implements $TrendPointCopyWith<$Res> {
  factory _$TrendPointCopyWith(_TrendPoint value, $Res Function(_TrendPoint) _then) = __$TrendPointCopyWithImpl;
@override @useResult
$Res call({
 String date, String label, double amount
});

}

class __$TrendPointCopyWithImpl<$Res>
    implements _$TrendPointCopyWith<$Res> {
  __$TrendPointCopyWithImpl(this._self, this._then);

  final _TrendPoint _self;
  final $Res Function(_TrendPoint) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? label = null,Object? amount = null,}) {
  return _then(_TrendPoint(
date: null == date ? _self.date : date
as String,label: null == label ? _self.label : label
as String,amount: null == amount ? _self.amount : amount
as double,
  ));
}

}