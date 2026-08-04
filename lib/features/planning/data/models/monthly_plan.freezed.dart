part of 'monthly_plan.dart';

T _$identity<T>(T value) => value;

mixin _$MonthlyPlan {

 String get id; int get year; int get month; double get expectedIncome; double get expectedExpense; double get expectedSavings; double get projectedBalance; String? get notes;

 DateTime? get updatedAt; List<MonthlyPlanItem> get items; List<String> get warnings;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyPlanCopyWith<MonthlyPlan> get copyWith => _$MonthlyPlanCopyWithImpl<MonthlyPlan>(this as MonthlyPlan, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyPlan&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.expectedIncome, expectedIncome) || other.expectedIncome == expectedIncome)&&(identical(other.expectedExpense, expectedExpense) || other.expectedExpense == expectedExpense)&&(identical(other.expectedSavings, expectedSavings) || other.expectedSavings == expectedSavings)&&(identical(other.projectedBalance, projectedBalance) || other.projectedBalance == projectedBalance)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.warnings, warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,year,month,expectedIncome,expectedExpense,expectedSavings,projectedBalance,notes,updatedAt,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(warnings));

@override
String toString() {
  return 'MonthlyPlan(id: $id, year: $year, month: $month, expectedIncome: $expectedIncome, expectedExpense: $expectedExpense, expectedSavings: $expectedSavings, projectedBalance: $projectedBalance, notes: $notes, updatedAt: $updatedAt, items: $items, warnings: $warnings)';
}

}

abstract mixin class $MonthlyPlanCopyWith<$Res>  {
  factory $MonthlyPlanCopyWith(MonthlyPlan value, $Res Function(MonthlyPlan) _then) = _$MonthlyPlanCopyWithImpl;
@useResult
$Res call({
 String id, int year, int month, double expectedIncome, double expectedExpense, double expectedSavings, double projectedBalance, String? notes, DateTime? updatedAt, List<MonthlyPlanItem> items, List<String> warnings
});

}

class _$MonthlyPlanCopyWithImpl<$Res>
    implements $MonthlyPlanCopyWith<$Res> {
  _$MonthlyPlanCopyWithImpl(this._self, this._then);

  final MonthlyPlan _self;
  final $Res Function(MonthlyPlan) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? year = null,Object? month = null,Object? expectedIncome = null,Object? expectedExpense = null,Object? expectedSavings = null,Object? projectedBalance = null,Object? notes = freezed,Object? updatedAt = freezed,Object? items = null,Object? warnings = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,expectedIncome: null == expectedIncome ? _self.expectedIncome : expectedIncome
as double,expectedExpense: null == expectedExpense ? _self.expectedExpense : expectedExpense
as double,expectedSavings: null == expectedSavings ? _self.expectedSavings : expectedSavings
as double,projectedBalance: null == projectedBalance ? _self.projectedBalance : projectedBalance
as double,notes: freezed == notes ? _self.notes : notes
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt
as DateTime?,items: null == items ? _self.items : items
as List<MonthlyPlanItem>,warnings: null == warnings ? _self.warnings : warnings
as List<String>,
  ));
}

}

extension MonthlyPlanPatterns on MonthlyPlan {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyPlan() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyPlan value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyPlan():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyPlan value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyPlan() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int year,  int month,  double expectedIncome,  double expectedExpense,  double expectedSavings,  double projectedBalance,  String? notes,  DateTime? updatedAt,  List<MonthlyPlanItem> items,  List<String> warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyPlan() when $default != null:
return $default(_that.id,_that.year,_that.month,_that.expectedIncome,_that.expectedExpense,_that.expectedSavings,_that.projectedBalance,_that.notes,_that.updatedAt,_that.items,_that.warnings);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int year,  int month,  double expectedIncome,  double expectedExpense,  double expectedSavings,  double projectedBalance,  String? notes,  DateTime? updatedAt,  List<MonthlyPlanItem> items,  List<String> warnings)  $default,) {final _that = this;
switch (_that) {
case _MonthlyPlan():
return $default(_that.id,_that.year,_that.month,_that.expectedIncome,_that.expectedExpense,_that.expectedSavings,_that.projectedBalance,_that.notes,_that.updatedAt,_that.items,_that.warnings);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int year,  int month,  double expectedIncome,  double expectedExpense,  double expectedSavings,  double projectedBalance,  String? notes,  DateTime? updatedAt,  List<MonthlyPlanItem> items,  List<String> warnings)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyPlan() when $default != null:
return $default(_that.id,_that.year,_that.month,_that.expectedIncome,_that.expectedExpense,_that.expectedSavings,_that.projectedBalance,_that.notes,_that.updatedAt,_that.items,_that.warnings);case _:
  return null;

}
}

}

@JsonSerializable()

class _MonthlyPlan extends MonthlyPlan {
  const _MonthlyPlan({required this.id, required this.year, required this.month, required this.expectedIncome, required this.expectedExpense, required this.expectedSavings, required this.projectedBalance, this.notes, this.updatedAt, final  List<MonthlyPlanItem> items = const <MonthlyPlanItem>[], final  List<String> warnings = const <String>[]}): _items = items,_warnings = warnings,super._();
  factory _MonthlyPlan.fromJson(Map<String, dynamic> json) => _$MonthlyPlanFromJson(json);

@override final  String id;
@override final  int year;
@override final  int month;
@override final  double expectedIncome;
@override final  double expectedExpense;
@override final  double expectedSavings;
@override final  double projectedBalance;
@override final  String? notes;

@override final  DateTime? updatedAt;
 final  List<MonthlyPlanItem> _items;
@override@JsonKey() List<MonthlyPlanItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;

  return EqualUnmodifiableListView(_items);
}

 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;

  return EqualUnmodifiableListView(_warnings);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyPlanCopyWith<_MonthlyPlan> get copyWith => __$MonthlyPlanCopyWithImpl<_MonthlyPlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlyPlanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyPlan&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.expectedIncome, expectedIncome) || other.expectedIncome == expectedIncome)&&(identical(other.expectedExpense, expectedExpense) || other.expectedExpense == expectedExpense)&&(identical(other.expectedSavings, expectedSavings) || other.expectedSavings == expectedSavings)&&(identical(other.projectedBalance, projectedBalance) || other.projectedBalance == projectedBalance)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._warnings, _warnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,year,month,expectedIncome,expectedExpense,expectedSavings,projectedBalance,notes,updatedAt,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_warnings));

@override
String toString() {
  return 'MonthlyPlan(id: $id, year: $year, month: $month, expectedIncome: $expectedIncome, expectedExpense: $expectedExpense, expectedSavings: $expectedSavings, projectedBalance: $projectedBalance, notes: $notes, updatedAt: $updatedAt, items: $items, warnings: $warnings)';
}

}

abstract mixin class _$MonthlyPlanCopyWith<$Res> implements $MonthlyPlanCopyWith<$Res> {
  factory _$MonthlyPlanCopyWith(_MonthlyPlan value, $Res Function(_MonthlyPlan) _then) = __$MonthlyPlanCopyWithImpl;
@override @useResult
$Res call({
 String id, int year, int month, double expectedIncome, double expectedExpense, double expectedSavings, double projectedBalance, String? notes, DateTime? updatedAt, List<MonthlyPlanItem> items, List<String> warnings
});

}

class __$MonthlyPlanCopyWithImpl<$Res>
    implements _$MonthlyPlanCopyWith<$Res> {
  __$MonthlyPlanCopyWithImpl(this._self, this._then);

  final _MonthlyPlan _self;
  final $Res Function(_MonthlyPlan) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? year = null,Object? month = null,Object? expectedIncome = null,Object? expectedExpense = null,Object? expectedSavings = null,Object? projectedBalance = null,Object? notes = freezed,Object? updatedAt = freezed,Object? items = null,Object? warnings = null,}) {
  return _then(_MonthlyPlan(
id: null == id ? _self.id : id
as String,year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,expectedIncome: null == expectedIncome ? _self.expectedIncome : expectedIncome
as double,expectedExpense: null == expectedExpense ? _self.expectedExpense : expectedExpense
as double,expectedSavings: null == expectedSavings ? _self.expectedSavings : expectedSavings
as double,projectedBalance: null == projectedBalance ? _self.projectedBalance : projectedBalance
as double,notes: freezed == notes ? _self.notes : notes
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt
as DateTime?,items: null == items ? _self._items : items
as List<MonthlyPlanItem>,warnings: null == warnings ? _self._warnings : warnings
as List<String>,
  ));
}

}

mixin _$MonthlyPlanItem {

 String get id; String get categoryId; String get categoryName; String get categoryIcon; String get categoryColor; TransactionType get type; double get expectedAmount; String? get description;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyPlanItemCopyWith<MonthlyPlanItem> get copyWith => _$MonthlyPlanItemCopyWithImpl<MonthlyPlanItem>(this as MonthlyPlanItem, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyPlanItem&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.type, type) || other.type == type)&&(identical(other.expectedAmount, expectedAmount) || other.expectedAmount == expectedAmount)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,categoryName,categoryIcon,categoryColor,type,expectedAmount,description);

@override
String toString() {
  return 'MonthlyPlanItem(id: $id, categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, type: $type, expectedAmount: $expectedAmount, description: $description)';
}

}

abstract mixin class $MonthlyPlanItemCopyWith<$Res>  {
  factory $MonthlyPlanItemCopyWith(MonthlyPlanItem value, $Res Function(MonthlyPlanItem) _then) = _$MonthlyPlanItemCopyWithImpl;
@useResult
$Res call({
 String id, String categoryId, String categoryName, String categoryIcon, String categoryColor, TransactionType type, double expectedAmount, String? description
});

}

class _$MonthlyPlanItemCopyWithImpl<$Res>
    implements $MonthlyPlanItemCopyWith<$Res> {
  _$MonthlyPlanItemCopyWithImpl(this._self, this._then);

  final MonthlyPlanItem _self;
  final $Res Function(MonthlyPlanItem) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? type = null,Object? expectedAmount = null,Object? description = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,type: null == type ? _self.type : type
as TransactionType,expectedAmount: null == expectedAmount ? _self.expectedAmount : expectedAmount
as double,description: freezed == description ? _self.description : description
as String?,
  ));
}

}

extension MonthlyPlanItemPatterns on MonthlyPlanItem {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyPlanItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyPlanItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyPlanItem value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyPlanItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyPlanItem value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyPlanItem() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  TransactionType type,  double expectedAmount,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyPlanItem() when $default != null:
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.type,_that.expectedAmount,_that.description);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  TransactionType type,  double expectedAmount,  String? description)  $default,) {final _that = this;
switch (_that) {
case _MonthlyPlanItem():
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.type,_that.expectedAmount,_that.description);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  TransactionType type,  double expectedAmount,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyPlanItem() when $default != null:
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.type,_that.expectedAmount,_that.description);case _:
  return null;

}
}

}

@JsonSerializable()

class _MonthlyPlanItem implements MonthlyPlanItem {
  const _MonthlyPlanItem({required this.id, required this.categoryId, required this.categoryName, required this.categoryIcon, required this.categoryColor, required this.type, required this.expectedAmount, this.description});
  factory _MonthlyPlanItem.fromJson(Map<String, dynamic> json) => _$MonthlyPlanItemFromJson(json);

@override final  String id;
@override final  String categoryId;
@override final  String categoryName;
@override final  String categoryIcon;
@override final  String categoryColor;
@override final  TransactionType type;
@override final  double expectedAmount;
@override final  String? description;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyPlanItemCopyWith<_MonthlyPlanItem> get copyWith => __$MonthlyPlanItemCopyWithImpl<_MonthlyPlanItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlyPlanItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyPlanItem&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.type, type) || other.type == type)&&(identical(other.expectedAmount, expectedAmount) || other.expectedAmount == expectedAmount)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,categoryName,categoryIcon,categoryColor,type,expectedAmount,description);

@override
String toString() {
  return 'MonthlyPlanItem(id: $id, categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, type: $type, expectedAmount: $expectedAmount, description: $description)';
}

}

abstract mixin class _$MonthlyPlanItemCopyWith<$Res> implements $MonthlyPlanItemCopyWith<$Res> {
  factory _$MonthlyPlanItemCopyWith(_MonthlyPlanItem value, $Res Function(_MonthlyPlanItem) _then) = __$MonthlyPlanItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String categoryId, String categoryName, String categoryIcon, String categoryColor, TransactionType type, double expectedAmount, String? description
});

}

class __$MonthlyPlanItemCopyWithImpl<$Res>
    implements _$MonthlyPlanItemCopyWith<$Res> {
  __$MonthlyPlanItemCopyWithImpl(this._self, this._then);

  final _MonthlyPlanItem _self;
  final $Res Function(_MonthlyPlanItem) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? type = null,Object? expectedAmount = null,Object? description = freezed,}) {
  return _then(_MonthlyPlanItem(
id: null == id ? _self.id : id
as String,categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,type: null == type ? _self.type : type
as TransactionType,expectedAmount: null == expectedAmount ? _self.expectedAmount : expectedAmount
as double,description: freezed == description ? _self.description : description
as String?,
  ));
}

}

mixin _$PlanExecution {

 int get year; int get month; PlanComparison get income; PlanComparison get expense; PlanComparison get savings; List<CategoryComparison> get byCategory;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanExecutionCopyWith<PlanExecution> get copyWith => _$PlanExecutionCopyWithImpl<PlanExecution>(this as PlanExecution, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanExecution&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.savings, savings) || other.savings == savings)&&const DeepCollectionEquality().equals(other.byCategory, byCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,month,income,expense,savings,const DeepCollectionEquality().hash(byCategory));

@override
String toString() {
  return 'PlanExecution(year: $year, month: $month, income: $income, expense: $expense, savings: $savings, byCategory: $byCategory)';
}

}

abstract mixin class $PlanExecutionCopyWith<$Res>  {
  factory $PlanExecutionCopyWith(PlanExecution value, $Res Function(PlanExecution) _then) = _$PlanExecutionCopyWithImpl;
@useResult
$Res call({
 int year, int month, PlanComparison income, PlanComparison expense, PlanComparison savings, List<CategoryComparison> byCategory
});

$PlanComparisonCopyWith<$Res> get income;$PlanComparisonCopyWith<$Res> get expense;$PlanComparisonCopyWith<$Res> get savings;

}

class _$PlanExecutionCopyWithImpl<$Res>
    implements $PlanExecutionCopyWith<$Res> {
  _$PlanExecutionCopyWithImpl(this._self, this._then);

  final PlanExecution _self;
  final $Res Function(PlanExecution) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,Object? income = null,Object? expense = null,Object? savings = null,Object? byCategory = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,income: null == income ? _self.income : income
as PlanComparison,expense: null == expense ? _self.expense : expense
as PlanComparison,savings: null == savings ? _self.savings : savings
as PlanComparison,byCategory: null == byCategory ? _self.byCategory : byCategory
as List<CategoryComparison>,
  ));
}

@override
@pragma('vm:prefer-inline')
$PlanComparisonCopyWith<$Res> get income {

  return $PlanComparisonCopyWith<$Res>(_self.income, (value) {
    return _then(_self.copyWith(income: value));
  });
}

@override
@pragma('vm:prefer-inline')
$PlanComparisonCopyWith<$Res> get expense {

  return $PlanComparisonCopyWith<$Res>(_self.expense, (value) {
    return _then(_self.copyWith(expense: value));
  });
}

@override
@pragma('vm:prefer-inline')
$PlanComparisonCopyWith<$Res> get savings {

  return $PlanComparisonCopyWith<$Res>(_self.savings, (value) {
    return _then(_self.copyWith(savings: value));
  });
}
}

extension PlanExecutionPatterns on PlanExecution {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanExecution value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanExecution() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanExecution value)  $default,){
final _that = this;
switch (_that) {
case _PlanExecution():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanExecution value)?  $default,){
final _that = this;
switch (_that) {
case _PlanExecution() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month,  PlanComparison income,  PlanComparison expense,  PlanComparison savings,  List<CategoryComparison> byCategory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanExecution() when $default != null:
return $default(_that.year,_that.month,_that.income,_that.expense,_that.savings,_that.byCategory);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month,  PlanComparison income,  PlanComparison expense,  PlanComparison savings,  List<CategoryComparison> byCategory)  $default,) {final _that = this;
switch (_that) {
case _PlanExecution():
return $default(_that.year,_that.month,_that.income,_that.expense,_that.savings,_that.byCategory);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month,  PlanComparison income,  PlanComparison expense,  PlanComparison savings,  List<CategoryComparison> byCategory)?  $default,) {final _that = this;
switch (_that) {
case _PlanExecution() when $default != null:
return $default(_that.year,_that.month,_that.income,_that.expense,_that.savings,_that.byCategory);case _:
  return null;

}
}

}

@JsonSerializable()

class _PlanExecution implements PlanExecution {
  const _PlanExecution({required this.year, required this.month, required this.income, required this.expense, required this.savings, final  List<CategoryComparison> byCategory = const <CategoryComparison>[]}): _byCategory = byCategory;
  factory _PlanExecution.fromJson(Map<String, dynamic> json) => _$PlanExecutionFromJson(json);

@override final  int year;
@override final  int month;
@override final  PlanComparison income;
@override final  PlanComparison expense;
@override final  PlanComparison savings;
 final  List<CategoryComparison> _byCategory;
@override@JsonKey() List<CategoryComparison> get byCategory {
  if (_byCategory is EqualUnmodifiableListView) return _byCategory;

  return EqualUnmodifiableListView(_byCategory);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanExecutionCopyWith<_PlanExecution> get copyWith => __$PlanExecutionCopyWithImpl<_PlanExecution>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanExecutionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanExecution&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.savings, savings) || other.savings == savings)&&const DeepCollectionEquality().equals(other._byCategory, _byCategory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,month,income,expense,savings,const DeepCollectionEquality().hash(_byCategory));

@override
String toString() {
  return 'PlanExecution(year: $year, month: $month, income: $income, expense: $expense, savings: $savings, byCategory: $byCategory)';
}

}

abstract mixin class _$PlanExecutionCopyWith<$Res> implements $PlanExecutionCopyWith<$Res> {
  factory _$PlanExecutionCopyWith(_PlanExecution value, $Res Function(_PlanExecution) _then) = __$PlanExecutionCopyWithImpl;
@override @useResult
$Res call({
 int year, int month, PlanComparison income, PlanComparison expense, PlanComparison savings, List<CategoryComparison> byCategory
});

@override $PlanComparisonCopyWith<$Res> get income;@override $PlanComparisonCopyWith<$Res> get expense;@override $PlanComparisonCopyWith<$Res> get savings;

}

class __$PlanExecutionCopyWithImpl<$Res>
    implements _$PlanExecutionCopyWith<$Res> {
  __$PlanExecutionCopyWithImpl(this._self, this._then);

  final _PlanExecution _self;
  final $Res Function(_PlanExecution) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,Object? income = null,Object? expense = null,Object? savings = null,Object? byCategory = null,}) {
  return _then(_PlanExecution(
year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,income: null == income ? _self.income : income
as PlanComparison,expense: null == expense ? _self.expense : expense
as PlanComparison,savings: null == savings ? _self.savings : savings
as PlanComparison,byCategory: null == byCategory ? _self._byCategory : byCategory
as List<CategoryComparison>,
  ));
}

@override
@pragma('vm:prefer-inline')
$PlanComparisonCopyWith<$Res> get income {

  return $PlanComparisonCopyWith<$Res>(_self.income, (value) {
    return _then(_self.copyWith(income: value));
  });
}

@override
@pragma('vm:prefer-inline')
$PlanComparisonCopyWith<$Res> get expense {

  return $PlanComparisonCopyWith<$Res>(_self.expense, (value) {
    return _then(_self.copyWith(expense: value));
  });
}

@override
@pragma('vm:prefer-inline')
$PlanComparisonCopyWith<$Res> get savings {

  return $PlanComparisonCopyWith<$Res>(_self.savings, (value) {
    return _then(_self.copyWith(savings: value));
  });
}
}

mixin _$PlanComparison {

 double get expected; double get actual; double get deviation;

 double? get achievementPercent;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanComparisonCopyWith<PlanComparison> get copyWith => _$PlanComparisonCopyWithImpl<PlanComparison>(this as PlanComparison, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanComparison&&(identical(other.expected, expected) || other.expected == expected)&&(identical(other.actual, actual) || other.actual == actual)&&(identical(other.deviation, deviation) || other.deviation == deviation)&&(identical(other.achievementPercent, achievementPercent) || other.achievementPercent == achievementPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expected,actual,deviation,achievementPercent);

@override
String toString() {
  return 'PlanComparison(expected: $expected, actual: $actual, deviation: $deviation, achievementPercent: $achievementPercent)';
}

}

abstract mixin class $PlanComparisonCopyWith<$Res>  {
  factory $PlanComparisonCopyWith(PlanComparison value, $Res Function(PlanComparison) _then) = _$PlanComparisonCopyWithImpl;
@useResult
$Res call({
 double expected, double actual, double deviation, double? achievementPercent
});

}

class _$PlanComparisonCopyWithImpl<$Res>
    implements $PlanComparisonCopyWith<$Res> {
  _$PlanComparisonCopyWithImpl(this._self, this._then);

  final PlanComparison _self;
  final $Res Function(PlanComparison) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? expected = null,Object? actual = null,Object? deviation = null,Object? achievementPercent = freezed,}) {
  return _then(_self.copyWith(
expected: null == expected ? _self.expected : expected
as double,actual: null == actual ? _self.actual : actual
as double,deviation: null == deviation ? _self.deviation : deviation
as double,achievementPercent: freezed == achievementPercent ? _self.achievementPercent : achievementPercent
as double?,
  ));
}

}

extension PlanComparisonPatterns on PlanComparison {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanComparison value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanComparison() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanComparison value)  $default,){
final _that = this;
switch (_that) {
case _PlanComparison():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanComparison value)?  $default,){
final _that = this;
switch (_that) {
case _PlanComparison() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double expected,  double actual,  double deviation,  double? achievementPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanComparison() when $default != null:
return $default(_that.expected,_that.actual,_that.deviation,_that.achievementPercent);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double expected,  double actual,  double deviation,  double? achievementPercent)  $default,) {final _that = this;
switch (_that) {
case _PlanComparison():
return $default(_that.expected,_that.actual,_that.deviation,_that.achievementPercent);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double expected,  double actual,  double deviation,  double? achievementPercent)?  $default,) {final _that = this;
switch (_that) {
case _PlanComparison() when $default != null:
return $default(_that.expected,_that.actual,_that.deviation,_that.achievementPercent);case _:
  return null;

}
}

}

@JsonSerializable()

class _PlanComparison implements PlanComparison {
  const _PlanComparison({required this.expected, required this.actual, required this.deviation, this.achievementPercent});
  factory _PlanComparison.fromJson(Map<String, dynamic> json) => _$PlanComparisonFromJson(json);

@override final  double expected;
@override final  double actual;
@override final  double deviation;

@override final  double? achievementPercent;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanComparisonCopyWith<_PlanComparison> get copyWith => __$PlanComparisonCopyWithImpl<_PlanComparison>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanComparisonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanComparison&&(identical(other.expected, expected) || other.expected == expected)&&(identical(other.actual, actual) || other.actual == actual)&&(identical(other.deviation, deviation) || other.deviation == deviation)&&(identical(other.achievementPercent, achievementPercent) || other.achievementPercent == achievementPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,expected,actual,deviation,achievementPercent);

@override
String toString() {
  return 'PlanComparison(expected: $expected, actual: $actual, deviation: $deviation, achievementPercent: $achievementPercent)';
}

}

abstract mixin class _$PlanComparisonCopyWith<$Res> implements $PlanComparisonCopyWith<$Res> {
  factory _$PlanComparisonCopyWith(_PlanComparison value, $Res Function(_PlanComparison) _then) = __$PlanComparisonCopyWithImpl;
@override @useResult
$Res call({
 double expected, double actual, double deviation, double? achievementPercent
});

}

class __$PlanComparisonCopyWithImpl<$Res>
    implements _$PlanComparisonCopyWith<$Res> {
  __$PlanComparisonCopyWithImpl(this._self, this._then);

  final _PlanComparison _self;
  final $Res Function(_PlanComparison) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? expected = null,Object? actual = null,Object? deviation = null,Object? achievementPercent = freezed,}) {
  return _then(_PlanComparison(
expected: null == expected ? _self.expected : expected
as double,actual: null == actual ? _self.actual : actual
as double,deviation: null == deviation ? _self.deviation : deviation
as double,achievementPercent: freezed == achievementPercent ? _self.achievementPercent : achievementPercent
as double?,
  ));
}

}

mixin _$CategoryComparison {

 String get categoryId; String get categoryName; String get categoryIcon; String get categoryColor; double get expected; double get actual; double get deviation; double? get achievementPercent;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryComparisonCopyWith<CategoryComparison> get copyWith => _$CategoryComparisonCopyWithImpl<CategoryComparison>(this as CategoryComparison, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryComparison&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.expected, expected) || other.expected == expected)&&(identical(other.actual, actual) || other.actual == actual)&&(identical(other.deviation, deviation) || other.deviation == deviation)&&(identical(other.achievementPercent, achievementPercent) || other.achievementPercent == achievementPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,categoryName,categoryIcon,categoryColor,expected,actual,deviation,achievementPercent);

@override
String toString() {
  return 'CategoryComparison(categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, expected: $expected, actual: $actual, deviation: $deviation, achievementPercent: $achievementPercent)';
}

}

abstract mixin class $CategoryComparisonCopyWith<$Res>  {
  factory $CategoryComparisonCopyWith(CategoryComparison value, $Res Function(CategoryComparison) _then) = _$CategoryComparisonCopyWithImpl;
@useResult
$Res call({
 String categoryId, String categoryName, String categoryIcon, String categoryColor, double expected, double actual, double deviation, double? achievementPercent
});

}

class _$CategoryComparisonCopyWithImpl<$Res>
    implements $CategoryComparisonCopyWith<$Res> {
  _$CategoryComparisonCopyWithImpl(this._self, this._then);

  final CategoryComparison _self;
  final $Res Function(CategoryComparison) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? expected = null,Object? actual = null,Object? deviation = null,Object? achievementPercent = freezed,}) {
  return _then(_self.copyWith(
categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,expected: null == expected ? _self.expected : expected
as double,actual: null == actual ? _self.actual : actual
as double,deviation: null == deviation ? _self.deviation : deviation
as double,achievementPercent: freezed == achievementPercent ? _self.achievementPercent : achievementPercent
as double?,
  ));
}

}

extension CategoryComparisonPatterns on CategoryComparison {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryComparison value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryComparison() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryComparison value)  $default,){
final _that = this;
switch (_that) {
case _CategoryComparison():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryComparison value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryComparison() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double expected,  double actual,  double deviation,  double? achievementPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryComparison() when $default != null:
return $default(_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.expected,_that.actual,_that.deviation,_that.achievementPercent);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double expected,  double actual,  double deviation,  double? achievementPercent)  $default,) {final _that = this;
switch (_that) {
case _CategoryComparison():
return $default(_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.expected,_that.actual,_that.deviation,_that.achievementPercent);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  double expected,  double actual,  double deviation,  double? achievementPercent)?  $default,) {final _that = this;
switch (_that) {
case _CategoryComparison() when $default != null:
return $default(_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.expected,_that.actual,_that.deviation,_that.achievementPercent);case _:
  return null;

}
}

}

@JsonSerializable()

class _CategoryComparison implements CategoryComparison {
  const _CategoryComparison({required this.categoryId, required this.categoryName, required this.categoryIcon, required this.categoryColor, required this.expected, required this.actual, required this.deviation, this.achievementPercent});
  factory _CategoryComparison.fromJson(Map<String, dynamic> json) => _$CategoryComparisonFromJson(json);

@override final  String categoryId;
@override final  String categoryName;
@override final  String categoryIcon;
@override final  String categoryColor;
@override final  double expected;
@override final  double actual;
@override final  double deviation;
@override final  double? achievementPercent;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryComparisonCopyWith<_CategoryComparison> get copyWith => __$CategoryComparisonCopyWithImpl<_CategoryComparison>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryComparisonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryComparison&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.expected, expected) || other.expected == expected)&&(identical(other.actual, actual) || other.actual == actual)&&(identical(other.deviation, deviation) || other.deviation == deviation)&&(identical(other.achievementPercent, achievementPercent) || other.achievementPercent == achievementPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,categoryName,categoryIcon,categoryColor,expected,actual,deviation,achievementPercent);

@override
String toString() {
  return 'CategoryComparison(categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, expected: $expected, actual: $actual, deviation: $deviation, achievementPercent: $achievementPercent)';
}

}

abstract mixin class _$CategoryComparisonCopyWith<$Res> implements $CategoryComparisonCopyWith<$Res> {
  factory _$CategoryComparisonCopyWith(_CategoryComparison value, $Res Function(_CategoryComparison) _then) = __$CategoryComparisonCopyWithImpl;
@override @useResult
$Res call({
 String categoryId, String categoryName, String categoryIcon, String categoryColor, double expected, double actual, double deviation, double? achievementPercent
});

}

class __$CategoryComparisonCopyWithImpl<$Res>
    implements _$CategoryComparisonCopyWith<$Res> {
  __$CategoryComparisonCopyWithImpl(this._self, this._then);

  final _CategoryComparison _self;
  final $Res Function(_CategoryComparison) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? expected = null,Object? actual = null,Object? deviation = null,Object? achievementPercent = freezed,}) {
  return _then(_CategoryComparison(
categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,expected: null == expected ? _self.expected : expected
as double,actual: null == actual ? _self.actual : actual
as double,deviation: null == deviation ? _self.deviation : deviation
as double,achievementPercent: freezed == achievementPercent ? _self.achievementPercent : achievementPercent
as double?,
  ));
}

}