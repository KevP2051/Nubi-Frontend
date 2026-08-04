part of 'sync_changes.dart';

T _$identity<T>(T value) => value;

mixin _$SyncChangesResponse {

 String? get serverTime;
 String? get nextSince; bool get hasMore; bool get fullResyncRequired; SyncChanges get changes; List<SyncDeletion> get deletions;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncChangesResponseCopyWith<SyncChangesResponse> get copyWith => _$SyncChangesResponseCopyWithImpl<SyncChangesResponse>(this as SyncChangesResponse, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncChangesResponse&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.nextSince, nextSince) || other.nextSince == nextSince)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.fullResyncRequired, fullResyncRequired) || other.fullResyncRequired == fullResyncRequired)&&(identical(other.changes, changes) || other.changes == changes)&&const DeepCollectionEquality().equals(other.deletions, deletions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverTime,nextSince,hasMore,fullResyncRequired,changes,const DeepCollectionEquality().hash(deletions));

@override
String toString() {
  return 'SyncChangesResponse(serverTime: $serverTime, nextSince: $nextSince, hasMore: $hasMore, fullResyncRequired: $fullResyncRequired, changes: $changes, deletions: $deletions)';
}

}

abstract mixin class $SyncChangesResponseCopyWith<$Res>  {
  factory $SyncChangesResponseCopyWith(SyncChangesResponse value, $Res Function(SyncChangesResponse) _then) = _$SyncChangesResponseCopyWithImpl;
@useResult
$Res call({
 String? serverTime, String? nextSince, bool hasMore, bool fullResyncRequired, SyncChanges changes, List<SyncDeletion> deletions
});

$SyncChangesCopyWith<$Res> get changes;

}

class _$SyncChangesResponseCopyWithImpl<$Res>
    implements $SyncChangesResponseCopyWith<$Res> {
  _$SyncChangesResponseCopyWithImpl(this._self, this._then);

  final SyncChangesResponse _self;
  final $Res Function(SyncChangesResponse) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = freezed,Object? nextSince = freezed,Object? hasMore = null,Object? fullResyncRequired = null,Object? changes = null,Object? deletions = null,}) {
  return _then(_self.copyWith(
serverTime: freezed == serverTime ? _self.serverTime : serverTime
as String?,nextSince: freezed == nextSince ? _self.nextSince : nextSince
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore
as bool,fullResyncRequired: null == fullResyncRequired ? _self.fullResyncRequired : fullResyncRequired
as bool,changes: null == changes ? _self.changes : changes
as SyncChanges,deletions: null == deletions ? _self.deletions : deletions
as List<SyncDeletion>,
  ));
}

@override
@pragma('vm:prefer-inline')
$SyncChangesCopyWith<$Res> get changes {

  return $SyncChangesCopyWith<$Res>(_self.changes, (value) {
    return _then(_self.copyWith(changes: value));
  });
}
}

extension SyncChangesResponsePatterns on SyncChangesResponse {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncChangesResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncChangesResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncChangesResponse value)  $default,){
final _that = this;
switch (_that) {
case _SyncChangesResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncChangesResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SyncChangesResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? serverTime,  String? nextSince,  bool hasMore,  bool fullResyncRequired,  SyncChanges changes,  List<SyncDeletion> deletions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncChangesResponse() when $default != null:
return $default(_that.serverTime,_that.nextSince,_that.hasMore,_that.fullResyncRequired,_that.changes,_that.deletions);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? serverTime,  String? nextSince,  bool hasMore,  bool fullResyncRequired,  SyncChanges changes,  List<SyncDeletion> deletions)  $default,) {final _that = this;
switch (_that) {
case _SyncChangesResponse():
return $default(_that.serverTime,_that.nextSince,_that.hasMore,_that.fullResyncRequired,_that.changes,_that.deletions);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? serverTime,  String? nextSince,  bool hasMore,  bool fullResyncRequired,  SyncChanges changes,  List<SyncDeletion> deletions)?  $default,) {final _that = this;
switch (_that) {
case _SyncChangesResponse() when $default != null:
return $default(_that.serverTime,_that.nextSince,_that.hasMore,_that.fullResyncRequired,_that.changes,_that.deletions);case _:
  return null;

}
}

}

@JsonSerializable()

class _SyncChangesResponse implements SyncChangesResponse {
  const _SyncChangesResponse({this.serverTime, this.nextSince, this.hasMore = false, this.fullResyncRequired = false, this.changes = const SyncChanges(), final  List<SyncDeletion> deletions = const <SyncDeletion>[]}): _deletions = deletions;
  factory _SyncChangesResponse.fromJson(Map<String, dynamic> json) => _$SyncChangesResponseFromJson(json);

@override final  String? serverTime;

@override final  String? nextSince;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool fullResyncRequired;
@override@JsonKey() final  SyncChanges changes;
 final  List<SyncDeletion> _deletions;
@override@JsonKey() List<SyncDeletion> get deletions {
  if (_deletions is EqualUnmodifiableListView) return _deletions;

  return EqualUnmodifiableListView(_deletions);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncChangesResponseCopyWith<_SyncChangesResponse> get copyWith => __$SyncChangesResponseCopyWithImpl<_SyncChangesResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncChangesResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncChangesResponse&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.nextSince, nextSince) || other.nextSince == nextSince)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.fullResyncRequired, fullResyncRequired) || other.fullResyncRequired == fullResyncRequired)&&(identical(other.changes, changes) || other.changes == changes)&&const DeepCollectionEquality().equals(other._deletions, _deletions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,serverTime,nextSince,hasMore,fullResyncRequired,changes,const DeepCollectionEquality().hash(_deletions));

@override
String toString() {
  return 'SyncChangesResponse(serverTime: $serverTime, nextSince: $nextSince, hasMore: $hasMore, fullResyncRequired: $fullResyncRequired, changes: $changes, deletions: $deletions)';
}

}

abstract mixin class _$SyncChangesResponseCopyWith<$Res> implements $SyncChangesResponseCopyWith<$Res> {
  factory _$SyncChangesResponseCopyWith(_SyncChangesResponse value, $Res Function(_SyncChangesResponse) _then) = __$SyncChangesResponseCopyWithImpl;
@override @useResult
$Res call({
 String? serverTime, String? nextSince, bool hasMore, bool fullResyncRequired, SyncChanges changes, List<SyncDeletion> deletions
});

@override $SyncChangesCopyWith<$Res> get changes;

}

class __$SyncChangesResponseCopyWithImpl<$Res>
    implements _$SyncChangesResponseCopyWith<$Res> {
  __$SyncChangesResponseCopyWithImpl(this._self, this._then);

  final _SyncChangesResponse _self;
  final $Res Function(_SyncChangesResponse) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = freezed,Object? nextSince = freezed,Object? hasMore = null,Object? fullResyncRequired = null,Object? changes = null,Object? deletions = null,}) {
  return _then(_SyncChangesResponse(
serverTime: freezed == serverTime ? _self.serverTime : serverTime
as String?,nextSince: freezed == nextSince ? _self.nextSince : nextSince
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore
as bool,fullResyncRequired: null == fullResyncRequired ? _self.fullResyncRequired : fullResyncRequired
as bool,changes: null == changes ? _self.changes : changes
as SyncChanges,deletions: null == deletions ? _self._deletions : deletions
as List<SyncDeletion>,
  ));
}

@override
@pragma('vm:prefer-inline')
$SyncChangesCopyWith<$Res> get changes {

  return $SyncChangesCopyWith<$Res>(_self.changes, (value) {
    return _then(_self.copyWith(changes: value));
  });
}
}

mixin _$SyncChanges {

 List<Category> get categories; List<TransactionResponse> get transactions; List<Map<String, dynamic>> get monthlyPlans; List<Map<String, dynamic>> get budgets; List<Map<String, dynamic>> get savingsGoals; List<Map<String, dynamic>> get contributions; List<Map<String, dynamic>> get recurring; List<Map<String, dynamic>> get occurrences; List<Map<String, dynamic>> get notifications; Map<String, dynamic>? get preferences;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncChangesCopyWith<SyncChanges> get copyWith => _$SyncChangesCopyWithImpl<SyncChanges>(this as SyncChanges, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncChanges&&const DeepCollectionEquality().equals(other.categories, categories)&&const DeepCollectionEquality().equals(other.transactions, transactions)&&const DeepCollectionEquality().equals(other.monthlyPlans, monthlyPlans)&&const DeepCollectionEquality().equals(other.budgets, budgets)&&const DeepCollectionEquality().equals(other.savingsGoals, savingsGoals)&&const DeepCollectionEquality().equals(other.contributions, contributions)&&const DeepCollectionEquality().equals(other.recurring, recurring)&&const DeepCollectionEquality().equals(other.occurrences, occurrences)&&const DeepCollectionEquality().equals(other.notifications, notifications)&&const DeepCollectionEquality().equals(other.preferences, preferences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(categories),const DeepCollectionEquality().hash(transactions),const DeepCollectionEquality().hash(monthlyPlans),const DeepCollectionEquality().hash(budgets),const DeepCollectionEquality().hash(savingsGoals),const DeepCollectionEquality().hash(contributions),const DeepCollectionEquality().hash(recurring),const DeepCollectionEquality().hash(occurrences),const DeepCollectionEquality().hash(notifications),const DeepCollectionEquality().hash(preferences));

@override
String toString() {
  return 'SyncChanges(categories: $categories, transactions: $transactions, monthlyPlans: $monthlyPlans, budgets: $budgets, savingsGoals: $savingsGoals, contributions: $contributions, recurring: $recurring, occurrences: $occurrences, notifications: $notifications, preferences: $preferences)';
}

}

abstract mixin class $SyncChangesCopyWith<$Res>  {
  factory $SyncChangesCopyWith(SyncChanges value, $Res Function(SyncChanges) _then) = _$SyncChangesCopyWithImpl;
@useResult
$Res call({
 List<Category> categories, List<TransactionResponse> transactions, List<Map<String, dynamic>> monthlyPlans, List<Map<String, dynamic>> budgets, List<Map<String, dynamic>> savingsGoals, List<Map<String, dynamic>> contributions, List<Map<String, dynamic>> recurring, List<Map<String, dynamic>> occurrences, List<Map<String, dynamic>> notifications, Map<String, dynamic>? preferences
});

}

class _$SyncChangesCopyWithImpl<$Res>
    implements $SyncChangesCopyWith<$Res> {
  _$SyncChangesCopyWithImpl(this._self, this._then);

  final SyncChanges _self;
  final $Res Function(SyncChanges) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? categories = null,Object? transactions = null,Object? monthlyPlans = null,Object? budgets = null,Object? savingsGoals = null,Object? contributions = null,Object? recurring = null,Object? occurrences = null,Object? notifications = null,Object? preferences = freezed,}) {
  return _then(_self.copyWith(
categories: null == categories ? _self.categories : categories
as List<Category>,transactions: null == transactions ? _self.transactions : transactions
as List<TransactionResponse>,monthlyPlans: null == monthlyPlans ? _self.monthlyPlans : monthlyPlans
as List<Map<String, dynamic>>,budgets: null == budgets ? _self.budgets : budgets
as List<Map<String, dynamic>>,savingsGoals: null == savingsGoals ? _self.savingsGoals : savingsGoals
as List<Map<String, dynamic>>,contributions: null == contributions ? _self.contributions : contributions
as List<Map<String, dynamic>>,recurring: null == recurring ? _self.recurring : recurring
as List<Map<String, dynamic>>,occurrences: null == occurrences ? _self.occurrences : occurrences
as List<Map<String, dynamic>>,notifications: null == notifications ? _self.notifications : notifications
as List<Map<String, dynamic>>,preferences: freezed == preferences ? _self.preferences : preferences
as Map<String, dynamic>?,
  ));
}

}

extension SyncChangesPatterns on SyncChanges {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncChanges value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncChanges() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncChanges value)  $default,){
final _that = this;
switch (_that) {
case _SyncChanges():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncChanges value)?  $default,){
final _that = this;
switch (_that) {
case _SyncChanges() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Category> categories,  List<TransactionResponse> transactions,  List<Map<String, dynamic>> monthlyPlans,  List<Map<String, dynamic>> budgets,  List<Map<String, dynamic>> savingsGoals,  List<Map<String, dynamic>> contributions,  List<Map<String, dynamic>> recurring,  List<Map<String, dynamic>> occurrences,  List<Map<String, dynamic>> notifications,  Map<String, dynamic>? preferences)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncChanges() when $default != null:
return $default(_that.categories,_that.transactions,_that.monthlyPlans,_that.budgets,_that.savingsGoals,_that.contributions,_that.recurring,_that.occurrences,_that.notifications,_that.preferences);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Category> categories,  List<TransactionResponse> transactions,  List<Map<String, dynamic>> monthlyPlans,  List<Map<String, dynamic>> budgets,  List<Map<String, dynamic>> savingsGoals,  List<Map<String, dynamic>> contributions,  List<Map<String, dynamic>> recurring,  List<Map<String, dynamic>> occurrences,  List<Map<String, dynamic>> notifications,  Map<String, dynamic>? preferences)  $default,) {final _that = this;
switch (_that) {
case _SyncChanges():
return $default(_that.categories,_that.transactions,_that.monthlyPlans,_that.budgets,_that.savingsGoals,_that.contributions,_that.recurring,_that.occurrences,_that.notifications,_that.preferences);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Category> categories,  List<TransactionResponse> transactions,  List<Map<String, dynamic>> monthlyPlans,  List<Map<String, dynamic>> budgets,  List<Map<String, dynamic>> savingsGoals,  List<Map<String, dynamic>> contributions,  List<Map<String, dynamic>> recurring,  List<Map<String, dynamic>> occurrences,  List<Map<String, dynamic>> notifications,  Map<String, dynamic>? preferences)?  $default,) {final _that = this;
switch (_that) {
case _SyncChanges() when $default != null:
return $default(_that.categories,_that.transactions,_that.monthlyPlans,_that.budgets,_that.savingsGoals,_that.contributions,_that.recurring,_that.occurrences,_that.notifications,_that.preferences);case _:
  return null;

}
}

}

@JsonSerializable()

class _SyncChanges implements SyncChanges {
  const _SyncChanges({final  List<Category> categories = const <Category>[], final  List<TransactionResponse> transactions = const <TransactionResponse>[], final  List<Map<String, dynamic>> monthlyPlans = const <Map<String, dynamic>>[], final  List<Map<String, dynamic>> budgets = const <Map<String, dynamic>>[], final  List<Map<String, dynamic>> savingsGoals = const <Map<String, dynamic>>[], final  List<Map<String, dynamic>> contributions = const <Map<String, dynamic>>[], final  List<Map<String, dynamic>> recurring = const <Map<String, dynamic>>[], final  List<Map<String, dynamic>> occurrences = const <Map<String, dynamic>>[], final  List<Map<String, dynamic>> notifications = const <Map<String, dynamic>>[], final  Map<String, dynamic>? preferences}): _categories = categories,_transactions = transactions,_monthlyPlans = monthlyPlans,_budgets = budgets,_savingsGoals = savingsGoals,_contributions = contributions,_recurring = recurring,_occurrences = occurrences,_notifications = notifications,_preferences = preferences;
  factory _SyncChanges.fromJson(Map<String, dynamic> json) => _$SyncChangesFromJson(json);

 final  List<Category> _categories;
@override@JsonKey() List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;

  return EqualUnmodifiableListView(_categories);
}

 final  List<TransactionResponse> _transactions;
@override@JsonKey() List<TransactionResponse> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;

  return EqualUnmodifiableListView(_transactions);
}

 final  List<Map<String, dynamic>> _monthlyPlans;
@override@JsonKey() List<Map<String, dynamic>> get monthlyPlans {
  if (_monthlyPlans is EqualUnmodifiableListView) return _monthlyPlans;

  return EqualUnmodifiableListView(_monthlyPlans);
}

 final  List<Map<String, dynamic>> _budgets;
@override@JsonKey() List<Map<String, dynamic>> get budgets {
  if (_budgets is EqualUnmodifiableListView) return _budgets;

  return EqualUnmodifiableListView(_budgets);
}

 final  List<Map<String, dynamic>> _savingsGoals;
@override@JsonKey() List<Map<String, dynamic>> get savingsGoals {
  if (_savingsGoals is EqualUnmodifiableListView) return _savingsGoals;

  return EqualUnmodifiableListView(_savingsGoals);
}

 final  List<Map<String, dynamic>> _contributions;
@override@JsonKey() List<Map<String, dynamic>> get contributions {
  if (_contributions is EqualUnmodifiableListView) return _contributions;

  return EqualUnmodifiableListView(_contributions);
}

 final  List<Map<String, dynamic>> _recurring;
@override@JsonKey() List<Map<String, dynamic>> get recurring {
  if (_recurring is EqualUnmodifiableListView) return _recurring;

  return EqualUnmodifiableListView(_recurring);
}

 final  List<Map<String, dynamic>> _occurrences;
@override@JsonKey() List<Map<String, dynamic>> get occurrences {
  if (_occurrences is EqualUnmodifiableListView) return _occurrences;

  return EqualUnmodifiableListView(_occurrences);
}

 final  List<Map<String, dynamic>> _notifications;
@override@JsonKey() List<Map<String, dynamic>> get notifications {
  if (_notifications is EqualUnmodifiableListView) return _notifications;

  return EqualUnmodifiableListView(_notifications);
}

 final  Map<String, dynamic>? _preferences;
@override Map<String, dynamic>? get preferences {
  final value = _preferences;
  if (value == null) return null;
  if (_preferences is EqualUnmodifiableMapView) return _preferences;

  return EqualUnmodifiableMapView(value);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncChangesCopyWith<_SyncChanges> get copyWith => __$SyncChangesCopyWithImpl<_SyncChanges>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncChangesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncChanges&&const DeepCollectionEquality().equals(other._categories, _categories)&&const DeepCollectionEquality().equals(other._transactions, _transactions)&&const DeepCollectionEquality().equals(other._monthlyPlans, _monthlyPlans)&&const DeepCollectionEquality().equals(other._budgets, _budgets)&&const DeepCollectionEquality().equals(other._savingsGoals, _savingsGoals)&&const DeepCollectionEquality().equals(other._contributions, _contributions)&&const DeepCollectionEquality().equals(other._recurring, _recurring)&&const DeepCollectionEquality().equals(other._occurrences, _occurrences)&&const DeepCollectionEquality().equals(other._notifications, _notifications)&&const DeepCollectionEquality().equals(other._preferences, _preferences));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_transactions),const DeepCollectionEquality().hash(_monthlyPlans),const DeepCollectionEquality().hash(_budgets),const DeepCollectionEquality().hash(_savingsGoals),const DeepCollectionEquality().hash(_contributions),const DeepCollectionEquality().hash(_recurring),const DeepCollectionEquality().hash(_occurrences),const DeepCollectionEquality().hash(_notifications),const DeepCollectionEquality().hash(_preferences));

@override
String toString() {
  return 'SyncChanges(categories: $categories, transactions: $transactions, monthlyPlans: $monthlyPlans, budgets: $budgets, savingsGoals: $savingsGoals, contributions: $contributions, recurring: $recurring, occurrences: $occurrences, notifications: $notifications, preferences: $preferences)';
}

}

abstract mixin class _$SyncChangesCopyWith<$Res> implements $SyncChangesCopyWith<$Res> {
  factory _$SyncChangesCopyWith(_SyncChanges value, $Res Function(_SyncChanges) _then) = __$SyncChangesCopyWithImpl;
@override @useResult
$Res call({
 List<Category> categories, List<TransactionResponse> transactions, List<Map<String, dynamic>> monthlyPlans, List<Map<String, dynamic>> budgets, List<Map<String, dynamic>> savingsGoals, List<Map<String, dynamic>> contributions, List<Map<String, dynamic>> recurring, List<Map<String, dynamic>> occurrences, List<Map<String, dynamic>> notifications, Map<String, dynamic>? preferences
});

}

class __$SyncChangesCopyWithImpl<$Res>
    implements _$SyncChangesCopyWith<$Res> {
  __$SyncChangesCopyWithImpl(this._self, this._then);

  final _SyncChanges _self;
  final $Res Function(_SyncChanges) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? categories = null,Object? transactions = null,Object? monthlyPlans = null,Object? budgets = null,Object? savingsGoals = null,Object? contributions = null,Object? recurring = null,Object? occurrences = null,Object? notifications = null,Object? preferences = freezed,}) {
  return _then(_SyncChanges(
categories: null == categories ? _self._categories : categories
as List<Category>,transactions: null == transactions ? _self._transactions : transactions
as List<TransactionResponse>,monthlyPlans: null == monthlyPlans ? _self._monthlyPlans : monthlyPlans
as List<Map<String, dynamic>>,budgets: null == budgets ? _self._budgets : budgets
as List<Map<String, dynamic>>,savingsGoals: null == savingsGoals ? _self._savingsGoals : savingsGoals
as List<Map<String, dynamic>>,contributions: null == contributions ? _self._contributions : contributions
as List<Map<String, dynamic>>,recurring: null == recurring ? _self._recurring : recurring
as List<Map<String, dynamic>>,occurrences: null == occurrences ? _self._occurrences : occurrences
as List<Map<String, dynamic>>,notifications: null == notifications ? _self._notifications : notifications
as List<Map<String, dynamic>>,preferences: freezed == preferences ? _self._preferences : preferences
as Map<String, dynamic>?,
  ));
}

}

mixin _$SyncDeletion {

 String get entityType; String get id; String? get deletedAt;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncDeletionCopyWith<SyncDeletion> get copyWith => _$SyncDeletionCopyWithImpl<SyncDeletion>(this as SyncDeletion, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncDeletion&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.id, id) || other.id == id)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,id,deletedAt);

@override
String toString() {
  return 'SyncDeletion(entityType: $entityType, id: $id, deletedAt: $deletedAt)';
}

}

abstract mixin class $SyncDeletionCopyWith<$Res>  {
  factory $SyncDeletionCopyWith(SyncDeletion value, $Res Function(SyncDeletion) _then) = _$SyncDeletionCopyWithImpl;
@useResult
$Res call({
 String entityType, String id, String? deletedAt
});

}

class _$SyncDeletionCopyWithImpl<$Res>
    implements $SyncDeletionCopyWith<$Res> {
  _$SyncDeletionCopyWithImpl(this._self, this._then);

  final SyncDeletion _self;
  final $Res Function(SyncDeletion) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? entityType = null,Object? id = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
entityType: null == entityType ? _self.entityType : entityType
as String,id: null == id ? _self.id : id
as String,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt
as String?,
  ));
}

}

extension SyncDeletionPatterns on SyncDeletion {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncDeletion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncDeletion() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncDeletion value)  $default,){
final _that = this;
switch (_that) {
case _SyncDeletion():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncDeletion value)?  $default,){
final _that = this;
switch (_that) {
case _SyncDeletion() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String entityType,  String id,  String? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncDeletion() when $default != null:
return $default(_that.entityType,_that.id,_that.deletedAt);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String entityType,  String id,  String? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _SyncDeletion():
return $default(_that.entityType,_that.id,_that.deletedAt);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String entityType,  String id,  String? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _SyncDeletion() when $default != null:
return $default(_that.entityType,_that.id,_that.deletedAt);case _:
  return null;

}
}

}

@JsonSerializable()

class _SyncDeletion implements SyncDeletion {
  const _SyncDeletion({required this.entityType, required this.id, this.deletedAt});
  factory _SyncDeletion.fromJson(Map<String, dynamic> json) => _$SyncDeletionFromJson(json);

@override final  String entityType;
@override final  String id;
@override final  String? deletedAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncDeletionCopyWith<_SyncDeletion> get copyWith => __$SyncDeletionCopyWithImpl<_SyncDeletion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncDeletionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncDeletion&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.id, id) || other.id == id)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,id,deletedAt);

@override
String toString() {
  return 'SyncDeletion(entityType: $entityType, id: $id, deletedAt: $deletedAt)';
}

}

abstract mixin class _$SyncDeletionCopyWith<$Res> implements $SyncDeletionCopyWith<$Res> {
  factory _$SyncDeletionCopyWith(_SyncDeletion value, $Res Function(_SyncDeletion) _then) = __$SyncDeletionCopyWithImpl;
@override @useResult
$Res call({
 String entityType, String id, String? deletedAt
});

}

class __$SyncDeletionCopyWithImpl<$Res>
    implements _$SyncDeletionCopyWith<$Res> {
  __$SyncDeletionCopyWithImpl(this._self, this._then);

  final _SyncDeletion _self;
  final $Res Function(_SyncDeletion) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? entityType = null,Object? id = null,Object? deletedAt = freezed,}) {
  return _then(_SyncDeletion(
entityType: null == entityType ? _self.entityType : entityType
as String,id: null == id ? _self.id : id
as String,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt
as String?,
  ));
}

}