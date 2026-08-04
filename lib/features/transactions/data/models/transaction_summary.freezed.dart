part of 'transaction_summary.dart';

T _$identity<T>(T value) => value;

mixin _$TransactionSummary {

 String? get from; String? get to; double get totalIncome; double get totalExpense; double get net; int get transactionCount;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionSummaryCopyWith<TransactionSummary> get copyWith => _$TransactionSummaryCopyWithImpl<TransactionSummary>(this as TransactionSummary, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionSummary&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,totalIncome,totalExpense,net,transactionCount);

@override
String toString() {
  return 'TransactionSummary(from: $from, to: $to, totalIncome: $totalIncome, totalExpense: $totalExpense, net: $net, transactionCount: $transactionCount)';
}

}

abstract mixin class $TransactionSummaryCopyWith<$Res>  {
  factory $TransactionSummaryCopyWith(TransactionSummary value, $Res Function(TransactionSummary) _then) = _$TransactionSummaryCopyWithImpl;
@useResult
$Res call({
 String? from, String? to, double totalIncome, double totalExpense, double net, int transactionCount
});

}

class _$TransactionSummaryCopyWithImpl<$Res>
    implements $TransactionSummaryCopyWith<$Res> {
  _$TransactionSummaryCopyWithImpl(this._self, this._then);

  final TransactionSummary _self;
  final $Res Function(TransactionSummary) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? from = freezed,Object? to = freezed,Object? totalIncome = null,Object? totalExpense = null,Object? net = null,Object? transactionCount = null,}) {
  return _then(_self.copyWith(
from: freezed == from ? _self.from : from
as String?,to: freezed == to ? _self.to : to
as String?,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome
as double,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense
as double,net: null == net ? _self.net : net
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,
  ));
}

}

extension TransactionSummaryPatterns on TransactionSummary {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionSummary value)  $default,){
final _that = this;
switch (_that) {
case _TransactionSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionSummary value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? from,  String? to,  double totalIncome,  double totalExpense,  double net,  int transactionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionSummary() when $default != null:
return $default(_that.from,_that.to,_that.totalIncome,_that.totalExpense,_that.net,_that.transactionCount);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? from,  String? to,  double totalIncome,  double totalExpense,  double net,  int transactionCount)  $default,) {final _that = this;
switch (_that) {
case _TransactionSummary():
return $default(_that.from,_that.to,_that.totalIncome,_that.totalExpense,_that.net,_that.transactionCount);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? from,  String? to,  double totalIncome,  double totalExpense,  double net,  int transactionCount)?  $default,) {final _that = this;
switch (_that) {
case _TransactionSummary() when $default != null:
return $default(_that.from,_that.to,_that.totalIncome,_that.totalExpense,_that.net,_that.transactionCount);case _:
  return null;

}
}

}

@JsonSerializable()

class _TransactionSummary implements TransactionSummary {
  const _TransactionSummary({this.from, this.to, required this.totalIncome, required this.totalExpense, required this.net, required this.transactionCount});
  factory _TransactionSummary.fromJson(Map<String, dynamic> json) => _$TransactionSummaryFromJson(json);

@override final  String? from;
@override final  String? to;
@override final  double totalIncome;
@override final  double totalExpense;
@override final  double net;
@override final  int transactionCount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionSummaryCopyWith<_TransactionSummary> get copyWith => __$TransactionSummaryCopyWithImpl<_TransactionSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionSummary&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.totalIncome, totalIncome) || other.totalIncome == totalIncome)&&(identical(other.totalExpense, totalExpense) || other.totalExpense == totalExpense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,totalIncome,totalExpense,net,transactionCount);

@override
String toString() {
  return 'TransactionSummary(from: $from, to: $to, totalIncome: $totalIncome, totalExpense: $totalExpense, net: $net, transactionCount: $transactionCount)';
}

}

abstract mixin class _$TransactionSummaryCopyWith<$Res> implements $TransactionSummaryCopyWith<$Res> {
  factory _$TransactionSummaryCopyWith(_TransactionSummary value, $Res Function(_TransactionSummary) _then) = __$TransactionSummaryCopyWithImpl;
@override @useResult
$Res call({
 String? from, String? to, double totalIncome, double totalExpense, double net, int transactionCount
});

}

class __$TransactionSummaryCopyWithImpl<$Res>
    implements _$TransactionSummaryCopyWith<$Res> {
  __$TransactionSummaryCopyWithImpl(this._self, this._then);

  final _TransactionSummary _self;
  final $Res Function(_TransactionSummary) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? from = freezed,Object? to = freezed,Object? totalIncome = null,Object? totalExpense = null,Object? net = null,Object? transactionCount = null,}) {
  return _then(_TransactionSummary(
from: freezed == from ? _self.from : from
as String?,to: freezed == to ? _self.to : to
as String?,totalIncome: null == totalIncome ? _self.totalIncome : totalIncome
as double,totalExpense: null == totalExpense ? _self.totalExpense : totalExpense
as double,net: null == net ? _self.net : net
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,
  ));
}

}