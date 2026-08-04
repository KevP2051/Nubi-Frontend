part of 'category.dart';

T _$identity<T>(T value) => value;

mixin _$Category {

 String get id; String get name; String get icon; String get color; TransactionType get type; String? get systemKey;

 int? get sortOrder; String? get archivedAt;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryCopyWith<Category> get copyWith => _$CategoryCopyWithImpl<Category>(this as Category, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Category&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.type, type) || other.type == type)&&(identical(other.systemKey, systemKey) || other.systemKey == systemKey)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.archivedAt, archivedAt) || other.archivedAt == archivedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,icon,color,type,systemKey,sortOrder,archivedAt);

@override
String toString() {
  return 'Category(id: $id, name: $name, icon: $icon, color: $color, type: $type, systemKey: $systemKey, sortOrder: $sortOrder, archivedAt: $archivedAt)';
}

}

abstract mixin class $CategoryCopyWith<$Res>  {
  factory $CategoryCopyWith(Category value, $Res Function(Category) _then) = _$CategoryCopyWithImpl;
@useResult
$Res call({
 String id, String name, String icon, String color, TransactionType type, String? systemKey, int? sortOrder, String? archivedAt
});

}

class _$CategoryCopyWithImpl<$Res>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._self, this._then);

  final Category _self;
  final $Res Function(Category) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? color = null,Object? type = null,Object? systemKey = freezed,Object? sortOrder = freezed,Object? archivedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,name: null == name ? _self.name : name
as String,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,type: null == type ? _self.type : type
as TransactionType,systemKey: freezed == systemKey ? _self.systemKey : systemKey
as String?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder
as int?,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt
as String?,
  ));
}

}

extension CategoryPatterns on Category {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Category value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Category value)  $default,){
final _that = this;
switch (_that) {
case _Category():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Category value)?  $default,){
final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String icon,  String color,  TransactionType type,  String? systemKey,  int? sortOrder,  String? archivedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.color,_that.type,_that.systemKey,_that.sortOrder,_that.archivedAt);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String icon,  String color,  TransactionType type,  String? systemKey,  int? sortOrder,  String? archivedAt)  $default,) {final _that = this;
switch (_that) {
case _Category():
return $default(_that.id,_that.name,_that.icon,_that.color,_that.type,_that.systemKey,_that.sortOrder,_that.archivedAt);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String icon,  String color,  TransactionType type,  String? systemKey,  int? sortOrder,  String? archivedAt)?  $default,) {final _that = this;
switch (_that) {
case _Category() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.color,_that.type,_that.systemKey,_that.sortOrder,_that.archivedAt);case _:
  return null;

}
}

}

@JsonSerializable()

class _Category extends Category {
  const _Category({required this.id, required this.name, required this.icon, required this.color, required this.type, this.systemKey, this.sortOrder, this.archivedAt}): super._();
  factory _Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);

@override final  String id;
@override final  String name;
@override final  String icon;
@override final  String color;
@override final  TransactionType type;
@override final  String? systemKey;

@override final  int? sortOrder;
@override final  String? archivedAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryCopyWith<_Category> get copyWith => __$CategoryCopyWithImpl<_Category>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Category&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.type, type) || other.type == type)&&(identical(other.systemKey, systemKey) || other.systemKey == systemKey)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.archivedAt, archivedAt) || other.archivedAt == archivedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,icon,color,type,systemKey,sortOrder,archivedAt);

@override
String toString() {
  return 'Category(id: $id, name: $name, icon: $icon, color: $color, type: $type, systemKey: $systemKey, sortOrder: $sortOrder, archivedAt: $archivedAt)';
}

}

abstract mixin class _$CategoryCopyWith<$Res> implements $CategoryCopyWith<$Res> {
  factory _$CategoryCopyWith(_Category value, $Res Function(_Category) _then) = __$CategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String icon, String color, TransactionType type, String? systemKey, int? sortOrder, String? archivedAt
});

}

class __$CategoryCopyWithImpl<$Res>
    implements _$CategoryCopyWith<$Res> {
  __$CategoryCopyWithImpl(this._self, this._then);

  final _Category _self;
  final $Res Function(_Category) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? color = null,Object? type = null,Object? systemKey = freezed,Object? sortOrder = freezed,Object? archivedAt = freezed,}) {
  return _then(_Category(
id: null == id ? _self.id : id
as String,name: null == name ? _self.name : name
as String,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,type: null == type ? _self.type : type
as TransactionType,systemKey: freezed == systemKey ? _self.systemKey : systemKey
as String?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder
as int?,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt
as String?,
  ));
}

}