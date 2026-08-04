part of 'template.dart';

T _$identity<T>(T value) => value;

mixin _$Template {

 String get id; String get name; String? get description; String? get icon; List<TemplateItem> get items;
 double get fixedTotal;
 int get itemsRequiringAmount;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateCopyWith<Template> get copyWith => _$TemplateCopyWithImpl<Template>(this as Template, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Template&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.fixedTotal, fixedTotal) || other.fixedTotal == fixedTotal)&&(identical(other.itemsRequiringAmount, itemsRequiringAmount) || other.itemsRequiringAmount == itemsRequiringAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,icon,const DeepCollectionEquality().hash(items),fixedTotal,itemsRequiringAmount);

@override
String toString() {
  return 'Template(id: $id, name: $name, description: $description, icon: $icon, items: $items, fixedTotal: $fixedTotal, itemsRequiringAmount: $itemsRequiringAmount)';
}

}

abstract mixin class $TemplateCopyWith<$Res>  {
  factory $TemplateCopyWith(Template value, $Res Function(Template) _then) = _$TemplateCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String? icon, List<TemplateItem> items, double fixedTotal, int itemsRequiringAmount
});

}

class _$TemplateCopyWithImpl<$Res>
    implements $TemplateCopyWith<$Res> {
  _$TemplateCopyWithImpl(this._self, this._then);

  final Template _self;
  final $Res Function(Template) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? icon = freezed,Object? items = null,Object? fixedTotal = null,Object? itemsRequiringAmount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,name: null == name ? _self.name : name
as String,description: freezed == description ? _self.description : description
as String?,icon: freezed == icon ? _self.icon : icon
as String?,items: null == items ? _self.items : items
as List<TemplateItem>,fixedTotal: null == fixedTotal ? _self.fixedTotal : fixedTotal
as double,itemsRequiringAmount: null == itemsRequiringAmount ? _self.itemsRequiringAmount : itemsRequiringAmount
as int,
  ));
}

}

extension TemplatePatterns on Template {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Template value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Template() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Template value)  $default,){
final _that = this;
switch (_that) {
case _Template():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Template value)?  $default,){
final _that = this;
switch (_that) {
case _Template() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? icon,  List<TemplateItem> items,  double fixedTotal,  int itemsRequiringAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Template() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.icon,_that.items,_that.fixedTotal,_that.itemsRequiringAmount);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? icon,  List<TemplateItem> items,  double fixedTotal,  int itemsRequiringAmount)  $default,) {final _that = this;
switch (_that) {
case _Template():
return $default(_that.id,_that.name,_that.description,_that.icon,_that.items,_that.fixedTotal,_that.itemsRequiringAmount);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String? icon,  List<TemplateItem> items,  double fixedTotal,  int itemsRequiringAmount)?  $default,) {final _that = this;
switch (_that) {
case _Template() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.icon,_that.items,_that.fixedTotal,_that.itemsRequiringAmount);case _:
  return null;

}
}

}

@JsonSerializable()

class _Template extends Template {
  const _Template({required this.id, required this.name, this.description, this.icon, final  List<TemplateItem> items = const <TemplateItem>[], this.fixedTotal = 0, this.itemsRequiringAmount = 0}): _items = items,super._();
  factory _Template.fromJson(Map<String, dynamic> json) => _$TemplateFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String? icon;
 final  List<TemplateItem> _items;
@override@JsonKey() List<TemplateItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;

  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  double fixedTotal;

@override@JsonKey() final  int itemsRequiringAmount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateCopyWith<_Template> get copyWith => __$TemplateCopyWithImpl<_Template>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Template&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.fixedTotal, fixedTotal) || other.fixedTotal == fixedTotal)&&(identical(other.itemsRequiringAmount, itemsRequiringAmount) || other.itemsRequiringAmount == itemsRequiringAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,icon,const DeepCollectionEquality().hash(_items),fixedTotal,itemsRequiringAmount);

@override
String toString() {
  return 'Template(id: $id, name: $name, description: $description, icon: $icon, items: $items, fixedTotal: $fixedTotal, itemsRequiringAmount: $itemsRequiringAmount)';
}

}

abstract mixin class _$TemplateCopyWith<$Res> implements $TemplateCopyWith<$Res> {
  factory _$TemplateCopyWith(_Template value, $Res Function(_Template) _then) = __$TemplateCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String? icon, List<TemplateItem> items, double fixedTotal, int itemsRequiringAmount
});

}

class __$TemplateCopyWithImpl<$Res>
    implements _$TemplateCopyWith<$Res> {
  __$TemplateCopyWithImpl(this._self, this._then);

  final _Template _self;
  final $Res Function(_Template) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? icon = freezed,Object? items = null,Object? fixedTotal = null,Object? itemsRequiringAmount = null,}) {
  return _then(_Template(
id: null == id ? _self.id : id
as String,name: null == name ? _self.name : name
as String,description: freezed == description ? _self.description : description
as String?,icon: freezed == icon ? _self.icon : icon
as String?,items: null == items ? _self._items : items
as List<TemplateItem>,fixedTotal: null == fixedTotal ? _self.fixedTotal : fixedTotal
as double,itemsRequiringAmount: null == itemsRequiringAmount ? _self.itemsRequiringAmount : itemsRequiringAmount
as int,
  ));
}

}

mixin _$TemplateItem {

 String get id; String get categoryId; String get categoryName; String get categoryIcon; String get categoryColor; TransactionType get type;
 double? get amount; String get description;

 int? get dayOfMonth; int? get sortOrder;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplateItemCopyWith<TemplateItem> get copyWith => _$TemplateItemCopyWithImpl<TemplateItem>(this as TemplateItem, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateItem&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.dayOfMonth, dayOfMonth) || other.dayOfMonth == dayOfMonth)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,categoryName,categoryIcon,categoryColor,type,amount,description,dayOfMonth,sortOrder);

@override
String toString() {
  return 'TemplateItem(id: $id, categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, type: $type, amount: $amount, description: $description, dayOfMonth: $dayOfMonth, sortOrder: $sortOrder)';
}

}

abstract mixin class $TemplateItemCopyWith<$Res>  {
  factory $TemplateItemCopyWith(TemplateItem value, $Res Function(TemplateItem) _then) = _$TemplateItemCopyWithImpl;
@useResult
$Res call({
 String id, String categoryId, String categoryName, String categoryIcon, String categoryColor, TransactionType type, double? amount, String description, int? dayOfMonth, int? sortOrder
});

}

class _$TemplateItemCopyWithImpl<$Res>
    implements $TemplateItemCopyWith<$Res> {
  _$TemplateItemCopyWithImpl(this._self, this._then);

  final TemplateItem _self;
  final $Res Function(TemplateItem) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? type = null,Object? amount = freezed,Object? description = null,Object? dayOfMonth = freezed,Object? sortOrder = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,type: null == type ? _self.type : type
as TransactionType,amount: freezed == amount ? _self.amount : amount
as double?,description: null == description ? _self.description : description
as String,dayOfMonth: freezed == dayOfMonth ? _self.dayOfMonth : dayOfMonth
as int?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder
as int?,
  ));
}

}

extension TemplateItemPatterns on TemplateItem {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateItem value)  $default,){
final _that = this;
switch (_that) {
case _TemplateItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateItem value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateItem() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  TransactionType type,  double? amount,  String description,  int? dayOfMonth,  int? sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateItem() when $default != null:
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.type,_that.amount,_that.description,_that.dayOfMonth,_that.sortOrder);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  TransactionType type,  double? amount,  String description,  int? dayOfMonth,  int? sortOrder)  $default,) {final _that = this;
switch (_that) {
case _TemplateItem():
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.type,_that.amount,_that.description,_that.dayOfMonth,_that.sortOrder);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String categoryId,  String categoryName,  String categoryIcon,  String categoryColor,  TransactionType type,  double? amount,  String description,  int? dayOfMonth,  int? sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _TemplateItem() when $default != null:
return $default(_that.id,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.type,_that.amount,_that.description,_that.dayOfMonth,_that.sortOrder);case _:
  return null;

}
}

}

@JsonSerializable()

class _TemplateItem extends TemplateItem {
  const _TemplateItem({required this.id, required this.categoryId, required this.categoryName, required this.categoryIcon, required this.categoryColor, required this.type, this.amount, required this.description, this.dayOfMonth, this.sortOrder}): super._();
  factory _TemplateItem.fromJson(Map<String, dynamic> json) => _$TemplateItemFromJson(json);

@override final  String id;
@override final  String categoryId;
@override final  String categoryName;
@override final  String categoryIcon;
@override final  String categoryColor;
@override final  TransactionType type;

@override final  double? amount;
@override final  String description;

@override final  int? dayOfMonth;
@override final  int? sortOrder;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplateItemCopyWith<_TemplateItem> get copyWith => __$TemplateItemCopyWithImpl<_TemplateItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplateItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateItem&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.dayOfMonth, dayOfMonth) || other.dayOfMonth == dayOfMonth)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,categoryId,categoryName,categoryIcon,categoryColor,type,amount,description,dayOfMonth,sortOrder);

@override
String toString() {
  return 'TemplateItem(id: $id, categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, type: $type, amount: $amount, description: $description, dayOfMonth: $dayOfMonth, sortOrder: $sortOrder)';
}

}

abstract mixin class _$TemplateItemCopyWith<$Res> implements $TemplateItemCopyWith<$Res> {
  factory _$TemplateItemCopyWith(_TemplateItem value, $Res Function(_TemplateItem) _then) = __$TemplateItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String categoryId, String categoryName, String categoryIcon, String categoryColor, TransactionType type, double? amount, String description, int? dayOfMonth, int? sortOrder
});

}

class __$TemplateItemCopyWithImpl<$Res>
    implements _$TemplateItemCopyWith<$Res> {
  __$TemplateItemCopyWithImpl(this._self, this._then);

  final _TemplateItem _self;
  final $Res Function(_TemplateItem) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? type = null,Object? amount = freezed,Object? description = null,Object? dayOfMonth = freezed,Object? sortOrder = freezed,}) {
  return _then(_TemplateItem(
id: null == id ? _self.id : id
as String,categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,type: null == type ? _self.type : type
as TransactionType,amount: freezed == amount ? _self.amount : amount
as double?,description: null == description ? _self.description : description
as String,dayOfMonth: freezed == dayOfMonth ? _self.dayOfMonth : dayOfMonth
as int?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder
as int?,
  ));
}

}

mixin _$ApplyResult {

 bool get dryRun; String get target;
 int get year; int get month; List<AppliedItem> get applied; List<SkippedItem> get skipped; double get totalIncome; double get totalExpense;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplyResultCopyWith<ApplyResult> get copyWith => _$ApplyResultCopyWithImpl<ApplyResult>(this as ApplyResult, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplyResult&&(identical(other.dryRun, dryRun) || other.dryRun == dryRun)&&(identical(other.target, target) || other.target == target)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other.applied, applied)&&const DeepCollectionEquality().equals(other.skipped, skipped)&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dryRun,target,year,month,const DeepCollectionEquality().hash(applied),const DeepCollectionEquality().hash(skipped),totalIncome,totalExpense);

@override
String toString() {
  return 'ApplyResult(dryRun: $dryRun, target: $target, year: $year, month: $month, applied: $applied, skipped: $skipped, totalIncome: $totalIncome, totalExpense: $totalExpense)';
}

}

abstract mixin class $ApplyResultCopyWith<$Res>  {
  factory $ApplyResultCopyWith(ApplyResult value, $Res Function(ApplyResult) _then) = _$ApplyResultCopyWithImpl;
@useResult
$Res call({
 bool dryRun, String target, int year, int month, List<AppliedItem> applied, List<SkippedItem> skipped, double totalIncome, double totalExpense
});

}

class _$ApplyResultCopyWithImpl<$Res>
    implements $ApplyResultCopyWith<$Res> {
  _$ApplyResultCopyWithImpl(this._self, this._then);

  final ApplyResult _self;
  final $Res Function(ApplyResult) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? dryRun = null,Object? target = null,Object? year = null,Object? month = null,Object? applied = null,Object? skipped = null,Object? totalIncome = null,Object? totalExpense = null,}) {
  return _then(_self.copyWith(
dryRun: null == dryRun ? _self.dryRun : dryRun
as bool,target: null == target ? _self.target : target
as String,year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,applied: null == applied ? _self.applied : applied
as List<AppliedItem>,skipped: null == skipped ? _self.skipped : skipped
as List<SkippedItem>,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome
as double,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense
as double,
  ));
}

}

extension ApplyResultPatterns on ApplyResult {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplyResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplyResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplyResult value)  $default,){
final _that = this;
switch (_that) {
case _ApplyResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplyResult value)?  $default,){
final _that = this;
switch (_that) {
case _ApplyResult() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool dryRun,  String target,  int year,  int month,  List<AppliedItem> applied,  List<SkippedItem> skipped,  double totalIncome,  double totalExpense)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplyResult() when $default != null:
return $default(_that.dryRun,_that.target,_that.year,_that.month,_that.applied,_that.skipped,_that.totalIncome,_that.totalExpense);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool dryRun,  String target,  int year,  int month,  List<AppliedItem> applied,  List<SkippedItem> skipped,  double totalIncome,  double totalExpense)  $default,) {final _that = this;
switch (_that) {
case _ApplyResult():
return $default(_that.dryRun,_that.target,_that.year,_that.month,_that.applied,_that.skipped,_that.totalIncome,_that.totalExpense);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool dryRun,  String target,  int year,  int month,  List<AppliedItem> applied,  List<SkippedItem> skipped,  double totalIncome,  double totalExpense)?  $default,) {final _that = this;
switch (_that) {
case _ApplyResult() when $default != null:
return $default(_that.dryRun,_that.target,_that.year,_that.month,_that.applied,_that.skipped,_that.totalIncome,_that.totalExpense);case _:
  return null;

}
}

}

@JsonSerializable()

class _ApplyResult implements ApplyResult {
  const _ApplyResult({required this.dryRun, required this.target, required this.year, required this.month, final  List<AppliedItem> applied = const <AppliedItem>[], final  List<SkippedItem> skipped = const <SkippedItem>[], this.totalIncome = 0, this.totalExpense = 0}): _applied = applied,_skipped = skipped;
  factory _ApplyResult.fromJson(Map<String, dynamic> json) => _$ApplyResultFromJson(json);

@override final  bool dryRun;
@override final  String target;

@override final  int year;
@override final  int month;
 final  List<AppliedItem> _applied;
@override@JsonKey() List<AppliedItem> get applied {
  if (_applied is EqualUnmodifiableListView) return _applied;

  return EqualUnmodifiableListView(_applied);
}

 final  List<SkippedItem> _skipped;
@override@JsonKey() List<SkippedItem> get skipped {
  if (_skipped is EqualUnmodifiableListView) return _skipped;

  return EqualUnmodifiableListView(_skipped);
}

@override@JsonKey() final  double totalIncome;
@override@JsonKey() final  double totalExpense;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplyResultCopyWith<_ApplyResult> get copyWith => __$ApplyResultCopyWithImpl<_ApplyResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplyResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplyResult&&(identical(other.dryRun, dryRun) || other.dryRun == dryRun)&&(identical(other.target, target) || other.target == target)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&const DeepCollectionEquality().equals(other._applied, _applied)&&const DeepCollectionEquality().equals(other._skipped, _skipped)&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dryRun,target,year,month,const DeepCollectionEquality().hash(_applied),const DeepCollectionEquality().hash(_skipped),totalIncome,totalExpense);

@override
String toString() {
  return 'ApplyResult(dryRun: $dryRun, target: $target, year: $year, month: $month, applied: $applied, skipped: $skipped, totalIncome: $totalIncome, totalExpense: $totalExpense)';
}

}

abstract mixin class _$ApplyResultCopyWith<$Res> implements $ApplyResultCopyWith<$Res> {
  factory _$ApplyResultCopyWith(_ApplyResult value, $Res Function(_ApplyResult) _then) = __$ApplyResultCopyWithImpl;
@override @useResult
$Res call({
 bool dryRun, String target, int year, int month, List<AppliedItem> applied, List<SkippedItem> skipped, double totalIncome, double totalExpense
});

}

class __$ApplyResultCopyWithImpl<$Res>
    implements _$ApplyResultCopyWith<$Res> {
  __$ApplyResultCopyWithImpl(this._self, this._then);

  final _ApplyResult _self;
  final $Res Function(_ApplyResult) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? dryRun = null,Object? target = null,Object? year = null,Object? month = null,Object? applied = null,Object? skipped = null,Object? totalIncome = null,Object? totalExpense = null,}) {
  return _then(_ApplyResult(
dryRun: null == dryRun ? _self.dryRun : dryRun
as bool,target: null == target ? _self.target : target
as String,year: null == year ? _self.year : year
as int,month: null == month ? _self.month : month
as int,applied: null == applied ? _self._applied : applied
as List<AppliedItem>,skipped: null == skipped ? _self._skipped : skipped
as List<SkippedItem>,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome
as double,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense
as double,
  ));
}

}

mixin _$AppliedItem {

 String get templateItemId;
 String? get createdId; String get categoryId; String get categoryName; TransactionType get type; double get amount; String get description; String get date;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppliedItemCopyWith<AppliedItem> get copyWith => _$AppliedItemCopyWithImpl<AppliedItem>(this as AppliedItem, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppliedItem&&(identical(other.templateItemId, templateItemId) || other.templateItemId == templateItemId)&&(identical(other.createdId, createdId) || other.createdId == createdId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,templateItemId,createdId,categoryId,categoryName,type,amount,description,date);

@override
String toString() {
  return 'AppliedItem(templateItemId: $templateItemId, createdId: $createdId, categoryId: $categoryId, categoryName: $categoryName, type: $type, amount: $amount, description: $description, date: $date)';
}

}

abstract mixin class $AppliedItemCopyWith<$Res>  {
  factory $AppliedItemCopyWith(AppliedItem value, $Res Function(AppliedItem) _then) = _$AppliedItemCopyWithImpl;
@useResult
$Res call({
 String templateItemId, String? createdId, String categoryId, String categoryName, TransactionType type, double amount, String description, String date
});

}

class _$AppliedItemCopyWithImpl<$Res>
    implements $AppliedItemCopyWith<$Res> {
  _$AppliedItemCopyWithImpl(this._self, this._then);

  final AppliedItem _self;
  final $Res Function(AppliedItem) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? templateItemId = null,Object? createdId = freezed,Object? categoryId = null,Object? categoryName = null,Object? type = null,Object? amount = null,Object? description = null,Object? date = null,}) {
  return _then(_self.copyWith(
templateItemId: null == templateItemId ? _self.templateItemId : templateItemId
as String,createdId: freezed == createdId ? _self.createdId : createdId
as String?,categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,type: null == type ? _self.type : type
as TransactionType,amount: null == amount ? _self.amount : amount
as double,description: null == description ? _self.description : description
as String,date: null == date ? _self.date : date
as String,
  ));
}

}

extension AppliedItemPatterns on AppliedItem {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppliedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppliedItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppliedItem value)  $default,){
final _that = this;
switch (_that) {
case _AppliedItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppliedItem value)?  $default,){
final _that = this;
switch (_that) {
case _AppliedItem() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String templateItemId,  String? createdId,  String categoryId,  String categoryName,  TransactionType type,  double amount,  String description,  String date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppliedItem() when $default != null:
return $default(_that.templateItemId,_that.createdId,_that.categoryId,_that.categoryName,_that.type,_that.amount,_that.description,_that.date);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String templateItemId,  String? createdId,  String categoryId,  String categoryName,  TransactionType type,  double amount,  String description,  String date)  $default,) {final _that = this;
switch (_that) {
case _AppliedItem():
return $default(_that.templateItemId,_that.createdId,_that.categoryId,_that.categoryName,_that.type,_that.amount,_that.description,_that.date);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String templateItemId,  String? createdId,  String categoryId,  String categoryName,  TransactionType type,  double amount,  String description,  String date)?  $default,) {final _that = this;
switch (_that) {
case _AppliedItem() when $default != null:
return $default(_that.templateItemId,_that.createdId,_that.categoryId,_that.categoryName,_that.type,_that.amount,_that.description,_that.date);case _:
  return null;

}
}

}

@JsonSerializable()

class _AppliedItem implements AppliedItem {
  const _AppliedItem({required this.templateItemId, this.createdId, required this.categoryId, required this.categoryName, required this.type, required this.amount, required this.description, required this.date});
  factory _AppliedItem.fromJson(Map<String, dynamic> json) => _$AppliedItemFromJson(json);

@override final  String templateItemId;

@override final  String? createdId;
@override final  String categoryId;
@override final  String categoryName;
@override final  TransactionType type;
@override final  double amount;
@override final  String description;
@override final  String date;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppliedItemCopyWith<_AppliedItem> get copyWith => __$AppliedItemCopyWithImpl<_AppliedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppliedItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppliedItem&&(identical(other.templateItemId, templateItemId) || other.templateItemId == templateItemId)&&(identical(other.createdId, createdId) || other.createdId == createdId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.date, date) || other.date == date));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,templateItemId,createdId,categoryId,categoryName,type,amount,description,date);

@override
String toString() {
  return 'AppliedItem(templateItemId: $templateItemId, createdId: $createdId, categoryId: $categoryId, categoryName: $categoryName, type: $type, amount: $amount, description: $description, date: $date)';
}

}

abstract mixin class _$AppliedItemCopyWith<$Res> implements $AppliedItemCopyWith<$Res> {
  factory _$AppliedItemCopyWith(_AppliedItem value, $Res Function(_AppliedItem) _then) = __$AppliedItemCopyWithImpl;
@override @useResult
$Res call({
 String templateItemId, String? createdId, String categoryId, String categoryName, TransactionType type, double amount, String description, String date
});

}

class __$AppliedItemCopyWithImpl<$Res>
    implements _$AppliedItemCopyWith<$Res> {
  __$AppliedItemCopyWithImpl(this._self, this._then);

  final _AppliedItem _self;
  final $Res Function(_AppliedItem) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? templateItemId = null,Object? createdId = freezed,Object? categoryId = null,Object? categoryName = null,Object? type = null,Object? amount = null,Object? description = null,Object? date = null,}) {
  return _then(_AppliedItem(
templateItemId: null == templateItemId ? _self.templateItemId : templateItemId
as String,createdId: freezed == createdId ? _self.createdId : createdId
as String?,categoryId: null == categoryId ? _self.categoryId : categoryId
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,type: null == type ? _self.type : type
as TransactionType,amount: null == amount ? _self.amount : amount
as double,description: null == description ? _self.description : description
as String,date: null == date ? _self.date : date
as String,
  ));
}

}

mixin _$SkippedItem {

 String get templateItemId; String get description; String get reason;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkippedItemCopyWith<SkippedItem> get copyWith => _$SkippedItemCopyWithImpl<SkippedItem>(this as SkippedItem, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkippedItem&&(identical(other.templateItemId, templateItemId) || other.templateItemId == templateItemId)&&(identical(other.description, description) || other.description == description)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,templateItemId,description,reason);

@override
String toString() {
  return 'SkippedItem(templateItemId: $templateItemId, description: $description, reason: $reason)';
}

}

abstract mixin class $SkippedItemCopyWith<$Res>  {
  factory $SkippedItemCopyWith(SkippedItem value, $Res Function(SkippedItem) _then) = _$SkippedItemCopyWithImpl;
@useResult
$Res call({
 String templateItemId, String description, String reason
});

}

class _$SkippedItemCopyWithImpl<$Res>
    implements $SkippedItemCopyWith<$Res> {
  _$SkippedItemCopyWithImpl(this._self, this._then);

  final SkippedItem _self;
  final $Res Function(SkippedItem) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? templateItemId = null,Object? description = null,Object? reason = null,}) {
  return _then(_self.copyWith(
templateItemId: null == templateItemId ? _self.templateItemId : templateItemId
as String,description: null == description ? _self.description : description
as String,reason: null == reason ? _self.reason : reason
as String,
  ));
}

}

extension SkippedItemPatterns on SkippedItem {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkippedItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkippedItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkippedItem value)  $default,){
final _that = this;
switch (_that) {
case _SkippedItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkippedItem value)?  $default,){
final _that = this;
switch (_that) {
case _SkippedItem() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String templateItemId,  String description,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkippedItem() when $default != null:
return $default(_that.templateItemId,_that.description,_that.reason);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String templateItemId,  String description,  String reason)  $default,) {final _that = this;
switch (_that) {
case _SkippedItem():
return $default(_that.templateItemId,_that.description,_that.reason);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String templateItemId,  String description,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _SkippedItem() when $default != null:
return $default(_that.templateItemId,_that.description,_that.reason);case _:
  return null;

}
}

}

@JsonSerializable()

class _SkippedItem implements SkippedItem {
  const _SkippedItem({required this.templateItemId, required this.description, required this.reason});
  factory _SkippedItem.fromJson(Map<String, dynamic> json) => _$SkippedItemFromJson(json);

@override final  String templateItemId;
@override final  String description;
@override final  String reason;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkippedItemCopyWith<_SkippedItem> get copyWith => __$SkippedItemCopyWithImpl<_SkippedItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SkippedItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkippedItem&&(identical(other.templateItemId, templateItemId) || other.templateItemId == templateItemId)&&(identical(other.description, description) || other.description == description)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,templateItemId,description,reason);

@override
String toString() {
  return 'SkippedItem(templateItemId: $templateItemId, description: $description, reason: $reason)';
}

}

abstract mixin class _$SkippedItemCopyWith<$Res> implements $SkippedItemCopyWith<$Res> {
  factory _$SkippedItemCopyWith(_SkippedItem value, $Res Function(_SkippedItem) _then) = __$SkippedItemCopyWithImpl;
@override @useResult
$Res call({
 String templateItemId, String description, String reason
});

}

class __$SkippedItemCopyWithImpl<$Res>
    implements _$SkippedItemCopyWith<$Res> {
  __$SkippedItemCopyWithImpl(this._self, this._then);

  final _SkippedItem _self;
  final $Res Function(_SkippedItem) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? templateItemId = null,Object? description = null,Object? reason = null,}) {
  return _then(_SkippedItem(
templateItemId: null == templateItemId ? _self.templateItemId : templateItemId
as String,description: null == description ? _self.description : description
as String,reason: null == reason ? _self.reason : reason
as String,
  ));
}

}