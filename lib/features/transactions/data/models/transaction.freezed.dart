part of 'transaction.dart';

T _$identity<T>(T value) => value;

mixin _$TransactionResponse {

 String get id; TransactionType get type; double get amount; String get currency; String get transactionDate; String get description; String? get notes; Category get category; TransactionSource get source; String get createdAt;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionResponseCopyWith<TransactionResponse> get copyWith => _$TransactionResponseCopyWithImpl<TransactionResponse>(this as TransactionResponse, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.category, category) || other.category == category)&&(identical(other.source, source) || other.source == source)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,amount,currency,transactionDate,description,notes,category,source,createdAt);

@override
String toString() {
  return 'TransactionResponse(id: $id, type: $type, amount: $amount, currency: $currency, transactionDate: $transactionDate, description: $description, notes: $notes, category: $category, source: $source, createdAt: $createdAt)';
}

}

abstract mixin class $TransactionResponseCopyWith<$Res>  {
  factory $TransactionResponseCopyWith(TransactionResponse value, $Res Function(TransactionResponse) _then) = _$TransactionResponseCopyWithImpl;
@useResult
$Res call({
 String id, TransactionType type, double amount, String currency, String transactionDate, String description, String? notes, Category category, TransactionSource source, String createdAt
});

$CategoryCopyWith<$Res> get category;

}

class _$TransactionResponseCopyWithImpl<$Res>
    implements $TransactionResponseCopyWith<$Res> {
  _$TransactionResponseCopyWithImpl(this._self, this._then);

  final TransactionResponse _self;
  final $Res Function(TransactionResponse) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? currency = null,Object? transactionDate = null,Object? description = null,Object? notes = freezed,Object? category = null,Object? source = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,type: null == type ? _self.type : type
as TransactionType,amount: null == amount ? _self.amount : amount
as double,currency: null == currency ? _self.currency : currency
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate
as String,description: null == description ? _self.description : description
as String,notes: freezed == notes ? _self.notes : notes
as String?,category: null == category ? _self.category : category
as Category,source: null == source ? _self.source : source
as TransactionSource,createdAt: null == createdAt ? _self.createdAt : createdAt
as String,
  ));
}

@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res> get category {

  return $CategoryCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

extension TransactionResponsePatterns on TransactionResponse {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionResponse value)  $default,){
final _that = this;
switch (_that) {
case _TransactionResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  TransactionType type,  double amount,  String currency,  String transactionDate,  String description,  String? notes,  Category category,  TransactionSource source,  String createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionResponse() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.currency,_that.transactionDate,_that.description,_that.notes,_that.category,_that.source,_that.createdAt);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  TransactionType type,  double amount,  String currency,  String transactionDate,  String description,  String? notes,  Category category,  TransactionSource source,  String createdAt)  $default,) {final _that = this;
switch (_that) {
case _TransactionResponse():
return $default(_that.id,_that.type,_that.amount,_that.currency,_that.transactionDate,_that.description,_that.notes,_that.category,_that.source,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  TransactionType type,  double amount,  String currency,  String transactionDate,  String description,  String? notes,  Category category,  TransactionSource source,  String createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TransactionResponse() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.currency,_that.transactionDate,_that.description,_that.notes,_that.category,_that.source,_that.createdAt);case _:
  return null;

}
}

}

@JsonSerializable()

class _TransactionResponse extends TransactionResponse {
  const _TransactionResponse({required this.id, required this.type, required this.amount, required this.currency, required this.transactionDate, required this.description, this.notes, required this.category, required this.source, required this.createdAt}): super._();
  factory _TransactionResponse.fromJson(Map<String, dynamic> json) => _$TransactionResponseFromJson(json);

@override final  String id;
@override final  TransactionType type;
@override final  double amount;
@override final  String currency;
@override final  String transactionDate;
@override final  String description;
@override final  String? notes;
@override final  Category category;
@override final  TransactionSource source;
@override final  String createdAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionResponseCopyWith<_TransactionResponse> get copyWith => __$TransactionResponseCopyWithImpl<_TransactionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.category, category) || other.category == category)&&(identical(other.source, source) || other.source == source)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,amount,currency,transactionDate,description,notes,category,source,createdAt);

@override
String toString() {
  return 'TransactionResponse(id: $id, type: $type, amount: $amount, currency: $currency, transactionDate: $transactionDate, description: $description, notes: $notes, category: $category, source: $source, createdAt: $createdAt)';
}

}

abstract mixin class _$TransactionResponseCopyWith<$Res> implements $TransactionResponseCopyWith<$Res> {
  factory _$TransactionResponseCopyWith(_TransactionResponse value, $Res Function(_TransactionResponse) _then) = __$TransactionResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, TransactionType type, double amount, String currency, String transactionDate, String description, String? notes, Category category, TransactionSource source, String createdAt
});

@override $CategoryCopyWith<$Res> get category;

}

class __$TransactionResponseCopyWithImpl<$Res>
    implements _$TransactionResponseCopyWith<$Res> {
  __$TransactionResponseCopyWithImpl(this._self, this._then);

  final _TransactionResponse _self;
  final $Res Function(_TransactionResponse) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? currency = null,Object? transactionDate = null,Object? description = null,Object? notes = freezed,Object? category = null,Object? source = null,Object? createdAt = null,}) {
  return _then(_TransactionResponse(
id: null == id ? _self.id : id
as String,type: null == type ? _self.type : type
as TransactionType,amount: null == amount ? _self.amount : amount
as double,currency: null == currency ? _self.currency : currency
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate
as String,description: null == description ? _self.description : description
as String,notes: freezed == notes ? _self.notes : notes
as String?,category: null == category ? _self.category : category
as Category,source: null == source ? _self.source : source
as TransactionSource,createdAt: null == createdAt ? _self.createdAt : createdAt
as String,
  ));
}

@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res> get category {

  return $CategoryCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}