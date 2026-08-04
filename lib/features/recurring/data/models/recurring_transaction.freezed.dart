part of 'recurring_transaction.dart';

T _$identity<T>(T value) => value;

mixin _$RecurringTransaction {

 String get id; TransactionType get type; double get amount; String get description; String? get notes; Category get category; Frequency get frequency; int get intervalCount; String get startDate; String? get endDate; int? get maxOccurrences; int get occurrencesCreated; String? get nextOccurrenceDate; String? get lastGeneratedDate;

 bool get autoPost; bool get active;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecurringTransactionCopyWith<RecurringTransaction> get copyWith => _$RecurringTransactionCopyWithImpl<RecurringTransaction>(this as RecurringTransaction, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecurringTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.category, category) || other.category == category)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.intervalCount, intervalCount) || other.intervalCount == intervalCount)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.maxOccurrences, maxOccurrences) || other.maxOccurrences == maxOccurrences)&&(identical(other.occurrencesCreated, occurrencesCreated) || other.occurrencesCreated == occurrencesCreated)&&(identical(other.nextOccurrenceDate, nextOccurrenceDate) || other.nextOccurrenceDate == nextOccurrenceDate)&&(identical(other.lastGeneratedDate, lastGeneratedDate) || other.lastGeneratedDate == lastGeneratedDate)&&(identical(other.autoPost, autoPost) || other.autoPost == autoPost)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,amount,description,notes,category,frequency,intervalCount,startDate,endDate,maxOccurrences,occurrencesCreated,nextOccurrenceDate,lastGeneratedDate,autoPost,active);

@override
String toString() {
  return 'RecurringTransaction(id: $id, type: $type, amount: $amount, description: $description, notes: $notes, category: $category, frequency: $frequency, intervalCount: $intervalCount, startDate: $startDate, endDate: $endDate, maxOccurrences: $maxOccurrences, occurrencesCreated: $occurrencesCreated, nextOccurrenceDate: $nextOccurrenceDate, lastGeneratedDate: $lastGeneratedDate, autoPost: $autoPost, active: $active)';
}

}

abstract mixin class $RecurringTransactionCopyWith<$Res>  {
  factory $RecurringTransactionCopyWith(RecurringTransaction value, $Res Function(RecurringTransaction) _then) = _$RecurringTransactionCopyWithImpl;
@useResult
$Res call({
 String id, TransactionType type, double amount, String description, String? notes, Category category, Frequency frequency, int intervalCount, String startDate, String? endDate, int? maxOccurrences, int occurrencesCreated, String? nextOccurrenceDate, String? lastGeneratedDate, bool autoPost, bool active
});

$CategoryCopyWith<$Res> get category;

}

class _$RecurringTransactionCopyWithImpl<$Res>
    implements $RecurringTransactionCopyWith<$Res> {
  _$RecurringTransactionCopyWithImpl(this._self, this._then);

  final RecurringTransaction _self;
  final $Res Function(RecurringTransaction) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? description = null,Object? notes = freezed,Object? category = null,Object? frequency = null,Object? intervalCount = null,Object? startDate = null,Object? endDate = freezed,Object? maxOccurrences = freezed,Object? occurrencesCreated = null,Object? nextOccurrenceDate = freezed,Object? lastGeneratedDate = freezed,Object? autoPost = null,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,type: null == type ? _self.type : type
as TransactionType,amount: null == amount ? _self.amount : amount
as double,description: null == description ? _self.description : description
as String,notes: freezed == notes ? _self.notes : notes
as String?,category: null == category ? _self.category : category
as Category,frequency: null == frequency ? _self.frequency : frequency
as Frequency,intervalCount: null == intervalCount ? _self.intervalCount : intervalCount
as int,startDate: null == startDate ? _self.startDate : startDate
as String,endDate: freezed == endDate ? _self.endDate : endDate
as String?,maxOccurrences: freezed == maxOccurrences ? _self.maxOccurrences : maxOccurrences
as int?,occurrencesCreated: null == occurrencesCreated ? _self.occurrencesCreated : occurrencesCreated
as int,nextOccurrenceDate: freezed == nextOccurrenceDate ? _self.nextOccurrenceDate : nextOccurrenceDate
as String?,lastGeneratedDate: freezed == lastGeneratedDate ? _self.lastGeneratedDate : lastGeneratedDate
as String?,autoPost: null == autoPost ? _self.autoPost : autoPost
as bool,active: null == active ? _self.active : active
as bool,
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

extension RecurringTransactionPatterns on RecurringTransaction {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecurringTransaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecurringTransaction() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecurringTransaction value)  $default,){
final _that = this;
switch (_that) {
case _RecurringTransaction():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecurringTransaction value)?  $default,){
final _that = this;
switch (_that) {
case _RecurringTransaction() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  TransactionType type,  double amount,  String description,  String? notes,  Category category,  Frequency frequency,  int intervalCount,  String startDate,  String? endDate,  int? maxOccurrences,  int occurrencesCreated,  String? nextOccurrenceDate,  String? lastGeneratedDate,  bool autoPost,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecurringTransaction() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.description,_that.notes,_that.category,_that.frequency,_that.intervalCount,_that.startDate,_that.endDate,_that.maxOccurrences,_that.occurrencesCreated,_that.nextOccurrenceDate,_that.lastGeneratedDate,_that.autoPost,_that.active);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  TransactionType type,  double amount,  String description,  String? notes,  Category category,  Frequency frequency,  int intervalCount,  String startDate,  String? endDate,  int? maxOccurrences,  int occurrencesCreated,  String? nextOccurrenceDate,  String? lastGeneratedDate,  bool autoPost,  bool active)  $default,) {final _that = this;
switch (_that) {
case _RecurringTransaction():
return $default(_that.id,_that.type,_that.amount,_that.description,_that.notes,_that.category,_that.frequency,_that.intervalCount,_that.startDate,_that.endDate,_that.maxOccurrences,_that.occurrencesCreated,_that.nextOccurrenceDate,_that.lastGeneratedDate,_that.autoPost,_that.active);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  TransactionType type,  double amount,  String description,  String? notes,  Category category,  Frequency frequency,  int intervalCount,  String startDate,  String? endDate,  int? maxOccurrences,  int occurrencesCreated,  String? nextOccurrenceDate,  String? lastGeneratedDate,  bool autoPost,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _RecurringTransaction() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.description,_that.notes,_that.category,_that.frequency,_that.intervalCount,_that.startDate,_that.endDate,_that.maxOccurrences,_that.occurrencesCreated,_that.nextOccurrenceDate,_that.lastGeneratedDate,_that.autoPost,_that.active);case _:
  return null;

}
}

}

@JsonSerializable()

class _RecurringTransaction extends RecurringTransaction {
  const _RecurringTransaction({required this.id, required this.type, required this.amount, required this.description, this.notes, required this.category, required this.frequency, this.intervalCount = 1, required this.startDate, this.endDate, this.maxOccurrences, this.occurrencesCreated = 0, this.nextOccurrenceDate, this.lastGeneratedDate, required this.autoPost, required this.active}): super._();
  factory _RecurringTransaction.fromJson(Map<String, dynamic> json) => _$RecurringTransactionFromJson(json);

@override final  String id;
@override final  TransactionType type;
@override final  double amount;
@override final  String description;
@override final  String? notes;
@override final  Category category;
@override final  Frequency frequency;
@override@JsonKey() final  int intervalCount;
@override final  String startDate;
@override final  String? endDate;
@override final  int? maxOccurrences;
@override@JsonKey() final  int occurrencesCreated;
@override final  String? nextOccurrenceDate;
@override final  String? lastGeneratedDate;

@override final  bool autoPost;
@override final  bool active;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecurringTransactionCopyWith<_RecurringTransaction> get copyWith => __$RecurringTransactionCopyWithImpl<_RecurringTransaction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecurringTransactionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecurringTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.category, category) || other.category == category)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.intervalCount, intervalCount) || other.intervalCount == intervalCount)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.maxOccurrences, maxOccurrences) || other.maxOccurrences == maxOccurrences)&&(identical(other.occurrencesCreated, occurrencesCreated) || other.occurrencesCreated == occurrencesCreated)&&(identical(other.nextOccurrenceDate, nextOccurrenceDate) || other.nextOccurrenceDate == nextOccurrenceDate)&&(identical(other.lastGeneratedDate, lastGeneratedDate) || other.lastGeneratedDate == lastGeneratedDate)&&(identical(other.autoPost, autoPost) || other.autoPost == autoPost)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,amount,description,notes,category,frequency,intervalCount,startDate,endDate,maxOccurrences,occurrencesCreated,nextOccurrenceDate,lastGeneratedDate,autoPost,active);

@override
String toString() {
  return 'RecurringTransaction(id: $id, type: $type, amount: $amount, description: $description, notes: $notes, category: $category, frequency: $frequency, intervalCount: $intervalCount, startDate: $startDate, endDate: $endDate, maxOccurrences: $maxOccurrences, occurrencesCreated: $occurrencesCreated, nextOccurrenceDate: $nextOccurrenceDate, lastGeneratedDate: $lastGeneratedDate, autoPost: $autoPost, active: $active)';
}

}

abstract mixin class _$RecurringTransactionCopyWith<$Res> implements $RecurringTransactionCopyWith<$Res> {
  factory _$RecurringTransactionCopyWith(_RecurringTransaction value, $Res Function(_RecurringTransaction) _then) = __$RecurringTransactionCopyWithImpl;
@override @useResult
$Res call({
 String id, TransactionType type, double amount, String description, String? notes, Category category, Frequency frequency, int intervalCount, String startDate, String? endDate, int? maxOccurrences, int occurrencesCreated, String? nextOccurrenceDate, String? lastGeneratedDate, bool autoPost, bool active
});

@override $CategoryCopyWith<$Res> get category;

}

class __$RecurringTransactionCopyWithImpl<$Res>
    implements _$RecurringTransactionCopyWith<$Res> {
  __$RecurringTransactionCopyWithImpl(this._self, this._then);

  final _RecurringTransaction _self;
  final $Res Function(_RecurringTransaction) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? description = null,Object? notes = freezed,Object? category = null,Object? frequency = null,Object? intervalCount = null,Object? startDate = null,Object? endDate = freezed,Object? maxOccurrences = freezed,Object? occurrencesCreated = null,Object? nextOccurrenceDate = freezed,Object? lastGeneratedDate = freezed,Object? autoPost = null,Object? active = null,}) {
  return _then(_RecurringTransaction(
id: null == id ? _self.id : id
as String,type: null == type ? _self.type : type
as TransactionType,amount: null == amount ? _self.amount : amount
as double,description: null == description ? _self.description : description
as String,notes: freezed == notes ? _self.notes : notes
as String?,category: null == category ? _self.category : category
as Category,frequency: null == frequency ? _self.frequency : frequency
as Frequency,intervalCount: null == intervalCount ? _self.intervalCount : intervalCount
as int,startDate: null == startDate ? _self.startDate : startDate
as String,endDate: freezed == endDate ? _self.endDate : endDate
as String?,maxOccurrences: freezed == maxOccurrences ? _self.maxOccurrences : maxOccurrences
as int?,occurrencesCreated: null == occurrencesCreated ? _self.occurrencesCreated : occurrencesCreated
as int,nextOccurrenceDate: freezed == nextOccurrenceDate ? _self.nextOccurrenceDate : nextOccurrenceDate
as String?,lastGeneratedDate: freezed == lastGeneratedDate ? _self.lastGeneratedDate : lastGeneratedDate
as String?,autoPost: null == autoPost ? _self.autoPost : autoPost
as bool,active: null == active ? _self.active : active
as bool,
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

mixin _$Occurrence {

 String get id; String get recurringTransactionId; String get scheduledDate; String get status;

 String? get transactionId; String get description; double get amount;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OccurrenceCopyWith<Occurrence> get copyWith => _$OccurrenceCopyWithImpl<Occurrence>(this as Occurrence, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Occurrence&&(identical(other.id, id) || other.id == id)&&(identical(other.recurringTransactionId, recurringTransactionId) || other.recurringTransactionId == recurringTransactionId)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,recurringTransactionId,scheduledDate,status,transactionId,description,amount);

@override
String toString() {
  return 'Occurrence(id: $id, recurringTransactionId: $recurringTransactionId, scheduledDate: $scheduledDate, status: $status, transactionId: $transactionId, description: $description, amount: $amount)';
}

}

abstract mixin class $OccurrenceCopyWith<$Res>  {
  factory $OccurrenceCopyWith(Occurrence value, $Res Function(Occurrence) _then) = _$OccurrenceCopyWithImpl;
@useResult
$Res call({
 String id, String recurringTransactionId, String scheduledDate, String status, String? transactionId, String description, double amount
});

}

class _$OccurrenceCopyWithImpl<$Res>
    implements $OccurrenceCopyWith<$Res> {
  _$OccurrenceCopyWithImpl(this._self, this._then);

  final Occurrence _self;
  final $Res Function(Occurrence) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? recurringTransactionId = null,Object? scheduledDate = null,Object? status = null,Object? transactionId = freezed,Object? description = null,Object? amount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,recurringTransactionId: null == recurringTransactionId ? _self.recurringTransactionId : recurringTransactionId
as String,scheduledDate: null == scheduledDate ? _self.scheduledDate : scheduledDate
as String,status: null == status ? _self.status : status
as String,transactionId: freezed == transactionId ? _self.transactionId : transactionId
as String?,description: null == description ? _self.description : description
as String,amount: null == amount ? _self.amount : amount
as double,
  ));
}

}

extension OccurrencePatterns on Occurrence {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Occurrence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Occurrence() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Occurrence value)  $default,){
final _that = this;
switch (_that) {
case _Occurrence():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Occurrence value)?  $default,){
final _that = this;
switch (_that) {
case _Occurrence() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String recurringTransactionId,  String scheduledDate,  String status,  String? transactionId,  String description,  double amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Occurrence() when $default != null:
return $default(_that.id,_that.recurringTransactionId,_that.scheduledDate,_that.status,_that.transactionId,_that.description,_that.amount);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String recurringTransactionId,  String scheduledDate,  String status,  String? transactionId,  String description,  double amount)  $default,) {final _that = this;
switch (_that) {
case _Occurrence():
return $default(_that.id,_that.recurringTransactionId,_that.scheduledDate,_that.status,_that.transactionId,_that.description,_that.amount);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String recurringTransactionId,  String scheduledDate,  String status,  String? transactionId,  String description,  double amount)?  $default,) {final _that = this;
switch (_that) {
case _Occurrence() when $default != null:
return $default(_that.id,_that.recurringTransactionId,_that.scheduledDate,_that.status,_that.transactionId,_that.description,_that.amount);case _:
  return null;

}
}

}

@JsonSerializable()

class _Occurrence extends Occurrence {
  const _Occurrence({required this.id, required this.recurringTransactionId, required this.scheduledDate, required this.status, this.transactionId, required this.description, required this.amount}): super._();
  factory _Occurrence.fromJson(Map<String, dynamic> json) => _$OccurrenceFromJson(json);

@override final  String id;
@override final  String recurringTransactionId;
@override final  String scheduledDate;
@override final  String status;

@override final  String? transactionId;
@override final  String description;
@override final  double amount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OccurrenceCopyWith<_Occurrence> get copyWith => __$OccurrenceCopyWithImpl<_Occurrence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OccurrenceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Occurrence&&(identical(other.id, id) || other.id == id)&&(identical(other.recurringTransactionId, recurringTransactionId) || other.recurringTransactionId == recurringTransactionId)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,recurringTransactionId,scheduledDate,status,transactionId,description,amount);

@override
String toString() {
  return 'Occurrence(id: $id, recurringTransactionId: $recurringTransactionId, scheduledDate: $scheduledDate, status: $status, transactionId: $transactionId, description: $description, amount: $amount)';
}

}

abstract mixin class _$OccurrenceCopyWith<$Res> implements $OccurrenceCopyWith<$Res> {
  factory _$OccurrenceCopyWith(_Occurrence value, $Res Function(_Occurrence) _then) = __$OccurrenceCopyWithImpl;
@override @useResult
$Res call({
 String id, String recurringTransactionId, String scheduledDate, String status, String? transactionId, String description, double amount
});

}

class __$OccurrenceCopyWithImpl<$Res>
    implements _$OccurrenceCopyWith<$Res> {
  __$OccurrenceCopyWithImpl(this._self, this._then);

  final _Occurrence _self;
  final $Res Function(_Occurrence) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? recurringTransactionId = null,Object? scheduledDate = null,Object? status = null,Object? transactionId = freezed,Object? description = null,Object? amount = null,}) {
  return _then(_Occurrence(
id: null == id ? _self.id : id
as String,recurringTransactionId: null == recurringTransactionId ? _self.recurringTransactionId : recurringTransactionId
as String,scheduledDate: null == scheduledDate ? _self.scheduledDate : scheduledDate
as String,status: null == status ? _self.status : status
as String,transactionId: freezed == transactionId ? _self.transactionId : transactionId
as String?,description: null == description ? _self.description : description
as String,amount: null == amount ? _self.amount : amount
as double,
  ));
}

}