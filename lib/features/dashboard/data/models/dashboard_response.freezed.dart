part of 'dashboard_response.dart';

T _$identity<T>(T value) => value;

mixin _$DashboardResponse {

 String get today; String get currency; BalanceSummary get balance; PeriodSummary get month; WeeklySummary get week; List<CategorySpendingItem> get topExpenseCategories; BudgetProgress? get budget; List<GoalProgress> get savingsGoals; List<UpcomingItem> get upcoming; int get pendingOccurrences; List<RecentTransaction> get recentActivity; int get unreadNotifications;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardResponseCopyWith<DashboardResponse> get copyWith => _$DashboardResponseCopyWithImpl<DashboardResponse>(this as DashboardResponse, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardResponse&&(identical(other.today, today) || other.today == today)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.month, month) || other.month == month)&&(identical(other.week, week) || other.week == week)&&const DeepCollectionEquality().equals(other.topExpenseCategories, topExpenseCategories)&&(identical(other.budget, budget) || other.budget == budget)&&const DeepCollectionEquality().equals(other.savingsGoals, savingsGoals)&&const DeepCollectionEquality().equals(other.upcoming, upcoming)&&(identical(other.pendingOccurrences, pendingOccurrences) || other.pendingOccurrences == pendingOccurrences)&&const DeepCollectionEquality().equals(other.recentActivity, recentActivity)&&(identical(other.unreadNotifications, unreadNotifications) || other.unreadNotifications == unreadNotifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,today,currency,balance,month,week,const DeepCollectionEquality().hash(topExpenseCategories),budget,const DeepCollectionEquality().hash(savingsGoals),const DeepCollectionEquality().hash(upcoming),pendingOccurrences,const DeepCollectionEquality().hash(recentActivity),unreadNotifications);

@override
String toString() {
  return 'DashboardResponse(today: $today, currency: $currency, balance: $balance, month: $month, week: $week, topExpenseCategories: $topExpenseCategories, budget: $budget, savingsGoals: $savingsGoals, upcoming: $upcoming, pendingOccurrences: $pendingOccurrences, recentActivity: $recentActivity, unreadNotifications: $unreadNotifications)';
}

}

abstract mixin class $DashboardResponseCopyWith<$Res>  {
  factory $DashboardResponseCopyWith(DashboardResponse value, $Res Function(DashboardResponse) _then) = _$DashboardResponseCopyWithImpl;
@useResult
$Res call({
 String today, String currency, BalanceSummary balance, PeriodSummary month, WeeklySummary week, List<CategorySpendingItem> topExpenseCategories, BudgetProgress? budget, List<GoalProgress> savingsGoals, List<UpcomingItem> upcoming, int pendingOccurrences, List<RecentTransaction> recentActivity, int unreadNotifications
});

$BalanceSummaryCopyWith<$Res> get balance;$PeriodSummaryCopyWith<$Res> get month;$WeeklySummaryCopyWith<$Res> get week;$BudgetProgressCopyWith<$Res>? get budget;

}

class _$DashboardResponseCopyWithImpl<$Res>
    implements $DashboardResponseCopyWith<$Res> {
  _$DashboardResponseCopyWithImpl(this._self, this._then);

  final DashboardResponse _self;
  final $Res Function(DashboardResponse) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? today = null,Object? currency = null,Object? balance = null,Object? month = null,Object? week = null,Object? topExpenseCategories = null,Object? budget = freezed,Object? savingsGoals = null,Object? upcoming = null,Object? pendingOccurrences = null,Object? recentActivity = null,Object? unreadNotifications = null,}) {
  return _then(_self.copyWith(
today: null == today ? _self.today : today
as String,currency: null == currency ? _self.currency : currency
as String,balance: null == balance ? _self.balance : balance
as BalanceSummary,month: null == month ? _self.month : month
as PeriodSummary,week: null == week ? _self.week : week
as WeeklySummary,topExpenseCategories: null == topExpenseCategories ? _self.topExpenseCategories : topExpenseCategories
as List<CategorySpendingItem>,budget: freezed == budget ? _self.budget : budget
as BudgetProgress?,savingsGoals: null == savingsGoals ? _self.savingsGoals : savingsGoals
as List<GoalProgress>,upcoming: null == upcoming ? _self.upcoming : upcoming
as List<UpcomingItem>,pendingOccurrences: null == pendingOccurrences ? _self.pendingOccurrences : pendingOccurrences
as int,recentActivity: null == recentActivity ? _self.recentActivity : recentActivity
as List<RecentTransaction>,unreadNotifications: null == unreadNotifications ? _self.unreadNotifications : unreadNotifications
as int,
  ));
}

@override
@pragma('vm:prefer-inline')
$BalanceSummaryCopyWith<$Res> get balance {

  return $BalanceSummaryCopyWith<$Res>(_self.balance, (value) {
    return _then(_self.copyWith(balance: value));
  });
}

@override
@pragma('vm:prefer-inline')
$PeriodSummaryCopyWith<$Res> get month {

  return $PeriodSummaryCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}

@override
@pragma('vm:prefer-inline')
$WeeklySummaryCopyWith<$Res> get week {

  return $WeeklySummaryCopyWith<$Res>(_self.week, (value) {
    return _then(_self.copyWith(week: value));
  });
}

@override
@pragma('vm:prefer-inline')
$BudgetProgressCopyWith<$Res>? get budget {
    if (_self.budget == null) {
    return null;
  }

  return $BudgetProgressCopyWith<$Res>(_self.budget!, (value) {
    return _then(_self.copyWith(budget: value));
  });
}
}

extension DashboardResponsePatterns on DashboardResponse {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardResponse value)  $default,){
final _that = this;
switch (_that) {
case _DashboardResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String today,  String currency,  BalanceSummary balance,  PeriodSummary month,  WeeklySummary week,  List<CategorySpendingItem> topExpenseCategories,  BudgetProgress? budget,  List<GoalProgress> savingsGoals,  List<UpcomingItem> upcoming,  int pendingOccurrences,  List<RecentTransaction> recentActivity,  int unreadNotifications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardResponse() when $default != null:
return $default(_that.today,_that.currency,_that.balance,_that.month,_that.week,_that.topExpenseCategories,_that.budget,_that.savingsGoals,_that.upcoming,_that.pendingOccurrences,_that.recentActivity,_that.unreadNotifications);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String today,  String currency,  BalanceSummary balance,  PeriodSummary month,  WeeklySummary week,  List<CategorySpendingItem> topExpenseCategories,  BudgetProgress? budget,  List<GoalProgress> savingsGoals,  List<UpcomingItem> upcoming,  int pendingOccurrences,  List<RecentTransaction> recentActivity,  int unreadNotifications)  $default,) {final _that = this;
switch (_that) {
case _DashboardResponse():
return $default(_that.today,_that.currency,_that.balance,_that.month,_that.week,_that.topExpenseCategories,_that.budget,_that.savingsGoals,_that.upcoming,_that.pendingOccurrences,_that.recentActivity,_that.unreadNotifications);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String today,  String currency,  BalanceSummary balance,  PeriodSummary month,  WeeklySummary week,  List<CategorySpendingItem> topExpenseCategories,  BudgetProgress? budget,  List<GoalProgress> savingsGoals,  List<UpcomingItem> upcoming,  int pendingOccurrences,  List<RecentTransaction> recentActivity,  int unreadNotifications)?  $default,) {final _that = this;
switch (_that) {
case _DashboardResponse() when $default != null:
return $default(_that.today,_that.currency,_that.balance,_that.month,_that.week,_that.topExpenseCategories,_that.budget,_that.savingsGoals,_that.upcoming,_that.pendingOccurrences,_that.recentActivity,_that.unreadNotifications);case _:
  return null;

}
}

}

@JsonSerializable()

class _DashboardResponse implements DashboardResponse {
  const _DashboardResponse({required this.today, required this.currency, required this.balance, required this.month, required this.week, required final  List<CategorySpendingItem> topExpenseCategories, this.budget, required final  List<GoalProgress> savingsGoals, required final  List<UpcomingItem> upcoming, required this.pendingOccurrences, required final  List<RecentTransaction> recentActivity, required this.unreadNotifications}): _topExpenseCategories = topExpenseCategories,_savingsGoals = savingsGoals,_upcoming = upcoming,_recentActivity = recentActivity;
  factory _DashboardResponse.fromJson(Map<String, dynamic> json) => _$DashboardResponseFromJson(json);

@override final  String today;
@override final  String currency;
@override final  BalanceSummary balance;
@override final  PeriodSummary month;
@override final  WeeklySummary week;
 final  List<CategorySpendingItem> _topExpenseCategories;
@override List<CategorySpendingItem> get topExpenseCategories {
  if (_topExpenseCategories is EqualUnmodifiableListView) return _topExpenseCategories;

  return EqualUnmodifiableListView(_topExpenseCategories);
}

@override final  BudgetProgress? budget;
 final  List<GoalProgress> _savingsGoals;
@override List<GoalProgress> get savingsGoals {
  if (_savingsGoals is EqualUnmodifiableListView) return _savingsGoals;

  return EqualUnmodifiableListView(_savingsGoals);
}

 final  List<UpcomingItem> _upcoming;
@override List<UpcomingItem> get upcoming {
  if (_upcoming is EqualUnmodifiableListView) return _upcoming;

  return EqualUnmodifiableListView(_upcoming);
}

@override final  int pendingOccurrences;
 final  List<RecentTransaction> _recentActivity;
@override List<RecentTransaction> get recentActivity {
  if (_recentActivity is EqualUnmodifiableListView) return _recentActivity;

  return EqualUnmodifiableListView(_recentActivity);
}

@override final  int unreadNotifications;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardResponseCopyWith<_DashboardResponse> get copyWith => __$DashboardResponseCopyWithImpl<_DashboardResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardResponse&&(identical(other.today, today) || other.today == today)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.month, month) || other.month == month)&&(identical(other.week, week) || other.week == week)&&const DeepCollectionEquality().equals(other._topExpenseCategories, _topExpenseCategories)&&(identical(other.budget, budget) || other.budget == budget)&&const DeepCollectionEquality().equals(other._savingsGoals, _savingsGoals)&&const DeepCollectionEquality().equals(other._upcoming, _upcoming)&&(identical(other.pendingOccurrences, pendingOccurrences) || other.pendingOccurrences == pendingOccurrences)&&const DeepCollectionEquality().equals(other._recentActivity, _recentActivity)&&(identical(other.unreadNotifications, unreadNotifications) || other.unreadNotifications == unreadNotifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,today,currency,balance,month,week,const DeepCollectionEquality().hash(_topExpenseCategories),budget,const DeepCollectionEquality().hash(_savingsGoals),const DeepCollectionEquality().hash(_upcoming),pendingOccurrences,const DeepCollectionEquality().hash(_recentActivity),unreadNotifications);

@override
String toString() {
  return 'DashboardResponse(today: $today, currency: $currency, balance: $balance, month: $month, week: $week, topExpenseCategories: $topExpenseCategories, budget: $budget, savingsGoals: $savingsGoals, upcoming: $upcoming, pendingOccurrences: $pendingOccurrences, recentActivity: $recentActivity, unreadNotifications: $unreadNotifications)';
}

}

abstract mixin class _$DashboardResponseCopyWith<$Res> implements $DashboardResponseCopyWith<$Res> {
  factory _$DashboardResponseCopyWith(_DashboardResponse value, $Res Function(_DashboardResponse) _then) = __$DashboardResponseCopyWithImpl;
@override @useResult
$Res call({
 String today, String currency, BalanceSummary balance, PeriodSummary month, WeeklySummary week, List<CategorySpendingItem> topExpenseCategories, BudgetProgress? budget, List<GoalProgress> savingsGoals, List<UpcomingItem> upcoming, int pendingOccurrences, List<RecentTransaction> recentActivity, int unreadNotifications
});

@override $BalanceSummaryCopyWith<$Res> get balance;@override $PeriodSummaryCopyWith<$Res> get month;@override $WeeklySummaryCopyWith<$Res> get week;@override $BudgetProgressCopyWith<$Res>? get budget;

}

class __$DashboardResponseCopyWithImpl<$Res>
    implements _$DashboardResponseCopyWith<$Res> {
  __$DashboardResponseCopyWithImpl(this._self, this._then);

  final _DashboardResponse _self;
  final $Res Function(_DashboardResponse) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? today = null,Object? currency = null,Object? balance = null,Object? month = null,Object? week = null,Object? topExpenseCategories = null,Object? budget = freezed,Object? savingsGoals = null,Object? upcoming = null,Object? pendingOccurrences = null,Object? recentActivity = null,Object? unreadNotifications = null,}) {
  return _then(_DashboardResponse(
today: null == today ? _self.today : today
as String,currency: null == currency ? _self.currency : currency
as String,balance: null == balance ? _self.balance : balance
as BalanceSummary,month: null == month ? _self.month : month
as PeriodSummary,week: null == week ? _self.week : week
as WeeklySummary,topExpenseCategories: null == topExpenseCategories ? _self._topExpenseCategories : topExpenseCategories
as List<CategorySpendingItem>,budget: freezed == budget ? _self.budget : budget
as BudgetProgress?,savingsGoals: null == savingsGoals ? _self._savingsGoals : savingsGoals
as List<GoalProgress>,upcoming: null == upcoming ? _self._upcoming : upcoming
as List<UpcomingItem>,pendingOccurrences: null == pendingOccurrences ? _self.pendingOccurrences : pendingOccurrences
as int,recentActivity: null == recentActivity ? _self._recentActivity : recentActivity
as List<RecentTransaction>,unreadNotifications: null == unreadNotifications ? _self.unreadNotifications : unreadNotifications
as int,
  ));
}

@override
@pragma('vm:prefer-inline')
$BalanceSummaryCopyWith<$Res> get balance {

  return $BalanceSummaryCopyWith<$Res>(_self.balance, (value) {
    return _then(_self.copyWith(balance: value));
  });
}

@override
@pragma('vm:prefer-inline')
$PeriodSummaryCopyWith<$Res> get month {

  return $PeriodSummaryCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}

@override
@pragma('vm:prefer-inline')
$WeeklySummaryCopyWith<$Res> get week {

  return $WeeklySummaryCopyWith<$Res>(_self.week, (value) {
    return _then(_self.copyWith(week: value));
  });
}

@override
@pragma('vm:prefer-inline')
$BudgetProgressCopyWith<$Res>? get budget {
    if (_self.budget == null) {
    return null;
  }

  return $BudgetProgressCopyWith<$Res>(_self.budget!, (value) {
    return _then(_self.copyWith(budget: value));
  });
}
}

mixin _$BalanceSummary {

 double get current; double get scheduledFuture; double get projected;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BalanceSummaryCopyWith<BalanceSummary> get copyWith => _$BalanceSummaryCopyWithImpl<BalanceSummary>(this as BalanceSummary, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BalanceSummary&&(identical(other.current, current) || other.current == current)&&(identical(other.scheduledFuture, scheduledFuture) || other.scheduledFuture == scheduledFuture)&&(identical(other.projected, projected) || other.projected == projected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,scheduledFuture,projected);

@override
String toString() {
  return 'BalanceSummary(current: $current, scheduledFuture: $scheduledFuture, projected: $projected)';
}

}

abstract mixin class $BalanceSummaryCopyWith<$Res>  {
  factory $BalanceSummaryCopyWith(BalanceSummary value, $Res Function(BalanceSummary) _then) = _$BalanceSummaryCopyWithImpl;
@useResult
$Res call({
 double current, double scheduledFuture, double projected
});

}

class _$BalanceSummaryCopyWithImpl<$Res>
    implements $BalanceSummaryCopyWith<$Res> {
  _$BalanceSummaryCopyWithImpl(this._self, this._then);

  final BalanceSummary _self;
  final $Res Function(BalanceSummary) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? current = null,Object? scheduledFuture = null,Object? projected = null,}) {
  return _then(_self.copyWith(
current: null == current ? _self.current : current
as double,scheduledFuture: null == scheduledFuture ? _self.scheduledFuture : scheduledFuture
as double,projected: null == projected ? _self.projected : projected
as double,
  ));
}

}

extension BalanceSummaryPatterns on BalanceSummary {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BalanceSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BalanceSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BalanceSummary value)  $default,){
final _that = this;
switch (_that) {
case _BalanceSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BalanceSummary value)?  $default,){
final _that = this;
switch (_that) {
case _BalanceSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double current,  double scheduledFuture,  double projected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BalanceSummary() when $default != null:
return $default(_that.current,_that.scheduledFuture,_that.projected);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double current,  double scheduledFuture,  double projected)  $default,) {final _that = this;
switch (_that) {
case _BalanceSummary():
return $default(_that.current,_that.scheduledFuture,_that.projected);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double current,  double scheduledFuture,  double projected)?  $default,) {final _that = this;
switch (_that) {
case _BalanceSummary() when $default != null:
return $default(_that.current,_that.scheduledFuture,_that.projected);case _:
  return null;

}
}

}

@JsonSerializable()

class _BalanceSummary implements BalanceSummary {
  const _BalanceSummary({required this.current, required this.scheduledFuture, required this.projected});
  factory _BalanceSummary.fromJson(Map<String, dynamic> json) => _$BalanceSummaryFromJson(json);

@override final  double current;
@override final  double scheduledFuture;
@override final  double projected;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BalanceSummaryCopyWith<_BalanceSummary> get copyWith => __$BalanceSummaryCopyWithImpl<_BalanceSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BalanceSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BalanceSummary&&(identical(other.current, current) || other.current == current)&&(identical(other.scheduledFuture, scheduledFuture) || other.scheduledFuture == scheduledFuture)&&(identical(other.projected, projected) || other.projected == projected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,scheduledFuture,projected);

@override
String toString() {
  return 'BalanceSummary(current: $current, scheduledFuture: $scheduledFuture, projected: $projected)';
}

}

abstract mixin class _$BalanceSummaryCopyWith<$Res> implements $BalanceSummaryCopyWith<$Res> {
  factory _$BalanceSummaryCopyWith(_BalanceSummary value, $Res Function(_BalanceSummary) _then) = __$BalanceSummaryCopyWithImpl;
@override @useResult
$Res call({
 double current, double scheduledFuture, double projected
});

}

class __$BalanceSummaryCopyWithImpl<$Res>
    implements _$BalanceSummaryCopyWith<$Res> {
  __$BalanceSummaryCopyWithImpl(this._self, this._then);

  final _BalanceSummary _self;
  final $Res Function(_BalanceSummary) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? current = null,Object? scheduledFuture = null,Object? projected = null,}) {
  return _then(_BalanceSummary(
current: null == current ? _self.current : current
as double,scheduledFuture: null == scheduledFuture ? _self.scheduledFuture : scheduledFuture
as double,projected: null == projected ? _self.projected : projected
as double,
  ));
}

}

mixin _$Comparison {

 double get previousIncome; double get previousExpense; double? get incomeChangePercent; double? get expenseChangePercent;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComparisonCopyWith<Comparison> get copyWith => _$ComparisonCopyWithImpl<Comparison>(this as Comparison, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Comparison&&(identical(other.previousIncome, previousIncome) || other.previousIncome == previousIncome)&&(identical(other.previousExpense, previousExpense) || other.previousExpense == previousExpense)&&(identical(other.incomeChangePercent, incomeChangePercent) || other.incomeChangePercent == incomeChangePercent)&&(identical(other.expenseChangePercent, expenseChangePercent) || other.expenseChangePercent == expenseChangePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,previousIncome,previousExpense,incomeChangePercent,expenseChangePercent);

@override
String toString() {
  return 'Comparison(previousIncome: $previousIncome, previousExpense: $previousExpense, incomeChangePercent: $incomeChangePercent, expenseChangePercent: $expenseChangePercent)';
}

}

abstract mixin class $ComparisonCopyWith<$Res>  {
  factory $ComparisonCopyWith(Comparison value, $Res Function(Comparison) _then) = _$ComparisonCopyWithImpl;
@useResult
$Res call({
 double previousIncome, double previousExpense, double? incomeChangePercent, double? expenseChangePercent
});

}

class _$ComparisonCopyWithImpl<$Res>
    implements $ComparisonCopyWith<$Res> {
  _$ComparisonCopyWithImpl(this._self, this._then);

  final Comparison _self;
  final $Res Function(Comparison) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? previousIncome = null,Object? previousExpense = null,Object? incomeChangePercent = freezed,Object? expenseChangePercent = freezed,}) {
  return _then(_self.copyWith(
previousIncome: null == previousIncome ? _self.previousIncome : previousIncome
as double,previousExpense: null == previousExpense ? _self.previousExpense : previousExpense
as double,incomeChangePercent: freezed == incomeChangePercent ? _self.incomeChangePercent : incomeChangePercent
as double?,expenseChangePercent: freezed == expenseChangePercent ? _self.expenseChangePercent : expenseChangePercent
as double?,
  ));
}

}

extension ComparisonPatterns on Comparison {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Comparison value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Comparison() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Comparison value)  $default,){
final _that = this;
switch (_that) {
case _Comparison():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Comparison value)?  $default,){
final _that = this;
switch (_that) {
case _Comparison() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double previousIncome,  double previousExpense,  double? incomeChangePercent,  double? expenseChangePercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Comparison() when $default != null:
return $default(_that.previousIncome,_that.previousExpense,_that.incomeChangePercent,_that.expenseChangePercent);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double previousIncome,  double previousExpense,  double? incomeChangePercent,  double? expenseChangePercent)  $default,) {final _that = this;
switch (_that) {
case _Comparison():
return $default(_that.previousIncome,_that.previousExpense,_that.incomeChangePercent,_that.expenseChangePercent);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double previousIncome,  double previousExpense,  double? incomeChangePercent,  double? expenseChangePercent)?  $default,) {final _that = this;
switch (_that) {
case _Comparison() when $default != null:
return $default(_that.previousIncome,_that.previousExpense,_that.incomeChangePercent,_that.expenseChangePercent);case _:
  return null;

}
}

}

@JsonSerializable()

class _Comparison implements Comparison {
  const _Comparison({required this.previousIncome, required this.previousExpense, this.incomeChangePercent, this.expenseChangePercent});
  factory _Comparison.fromJson(Map<String, dynamic> json) => _$ComparisonFromJson(json);

@override final  double previousIncome;
@override final  double previousExpense;
@override final  double? incomeChangePercent;
@override final  double? expenseChangePercent;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComparisonCopyWith<_Comparison> get copyWith => __$ComparisonCopyWithImpl<_Comparison>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComparisonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Comparison&&(identical(other.previousIncome, previousIncome) || other.previousIncome == previousIncome)&&(identical(other.previousExpense, previousExpense) || other.previousExpense == previousExpense)&&(identical(other.incomeChangePercent, incomeChangePercent) || other.incomeChangePercent == incomeChangePercent)&&(identical(other.expenseChangePercent, expenseChangePercent) || other.expenseChangePercent == expenseChangePercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,previousIncome,previousExpense,incomeChangePercent,expenseChangePercent);

@override
String toString() {
  return 'Comparison(previousIncome: $previousIncome, previousExpense: $previousExpense, incomeChangePercent: $incomeChangePercent, expenseChangePercent: $expenseChangePercent)';
}

}

abstract mixin class _$ComparisonCopyWith<$Res> implements $ComparisonCopyWith<$Res> {
  factory _$ComparisonCopyWith(_Comparison value, $Res Function(_Comparison) _then) = __$ComparisonCopyWithImpl;
@override @useResult
$Res call({
 double previousIncome, double previousExpense, double? incomeChangePercent, double? expenseChangePercent
});

}

class __$ComparisonCopyWithImpl<$Res>
    implements _$ComparisonCopyWith<$Res> {
  __$ComparisonCopyWithImpl(this._self, this._then);

  final _Comparison _self;
  final $Res Function(_Comparison) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? previousIncome = null,Object? previousExpense = null,Object? incomeChangePercent = freezed,Object? expenseChangePercent = freezed,}) {
  return _then(_Comparison(
previousIncome: null == previousIncome ? _self.previousIncome : previousIncome
as double,previousExpense: null == previousExpense ? _self.previousExpense : previousExpense
as double,incomeChangePercent: freezed == incomeChangePercent ? _self.incomeChangePercent : incomeChangePercent
as double?,expenseChangePercent: freezed == expenseChangePercent ? _self.expenseChangePercent : expenseChangePercent
as double?,
  ));
}

}

mixin _$PeriodSummary {

 String get from; String get to; double get income; double get expense; double get net; int get transactionCount; Comparison? get vsPrevious;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeriodSummaryCopyWith<PeriodSummary> get copyWith => _$PeriodSummaryCopyWithImpl<PeriodSummary>(this as PeriodSummary, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeriodSummary&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.vsPrevious, vsPrevious) || other.vsPrevious == vsPrevious));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,income,expense,net,transactionCount,vsPrevious);

@override
String toString() {
  return 'PeriodSummary(from: $from, to: $to, income: $income, expense: $expense, net: $net, transactionCount: $transactionCount, vsPrevious: $vsPrevious)';
}

}

abstract mixin class $PeriodSummaryCopyWith<$Res>  {
  factory $PeriodSummaryCopyWith(PeriodSummary value, $Res Function(PeriodSummary) _then) = _$PeriodSummaryCopyWithImpl;
@useResult
$Res call({
 String from, String to, double income, double expense, double net, int transactionCount, Comparison? vsPrevious
});

$ComparisonCopyWith<$Res>? get vsPrevious;

}

class _$PeriodSummaryCopyWithImpl<$Res>
    implements $PeriodSummaryCopyWith<$Res> {
  _$PeriodSummaryCopyWithImpl(this._self, this._then);

  final PeriodSummary _self;
  final $Res Function(PeriodSummary) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? income = null,Object? expense = null,Object? net = null,Object? transactionCount = null,Object? vsPrevious = freezed,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from
as String,to: null == to ? _self.to : to
as String,income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,vsPrevious: freezed == vsPrevious ? _self.vsPrevious : vsPrevious
as Comparison?,
  ));
}

@override
@pragma('vm:prefer-inline')
$ComparisonCopyWith<$Res>? get vsPrevious {
    if (_self.vsPrevious == null) {
    return null;
  }

  return $ComparisonCopyWith<$Res>(_self.vsPrevious!, (value) {
    return _then(_self.copyWith(vsPrevious: value));
  });
}
}

extension PeriodSummaryPatterns on PeriodSummary {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeriodSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeriodSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeriodSummary value)  $default,){
final _that = this;
switch (_that) {
case _PeriodSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeriodSummary value)?  $default,){
final _that = this;
switch (_that) {
case _PeriodSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  double income,  double expense,  double net,  int transactionCount,  Comparison? vsPrevious)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeriodSummary() when $default != null:
return $default(_that.from,_that.to,_that.income,_that.expense,_that.net,_that.transactionCount,_that.vsPrevious);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  double income,  double expense,  double net,  int transactionCount,  Comparison? vsPrevious)  $default,) {final _that = this;
switch (_that) {
case _PeriodSummary():
return $default(_that.from,_that.to,_that.income,_that.expense,_that.net,_that.transactionCount,_that.vsPrevious);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  double income,  double expense,  double net,  int transactionCount,  Comparison? vsPrevious)?  $default,) {final _that = this;
switch (_that) {
case _PeriodSummary() when $default != null:
return $default(_that.from,_that.to,_that.income,_that.expense,_that.net,_that.transactionCount,_that.vsPrevious);case _:
  return null;

}
}

}

@JsonSerializable()

class _PeriodSummary implements PeriodSummary {
  const _PeriodSummary({required this.from, required this.to, required this.income, required this.expense, required this.net, required this.transactionCount, this.vsPrevious});
  factory _PeriodSummary.fromJson(Map<String, dynamic> json) => _$PeriodSummaryFromJson(json);

@override final  String from;
@override final  String to;
@override final  double income;
@override final  double expense;
@override final  double net;
@override final  int transactionCount;
@override final  Comparison? vsPrevious;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeriodSummaryCopyWith<_PeriodSummary> get copyWith => __$PeriodSummaryCopyWithImpl<_PeriodSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PeriodSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeriodSummary&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.vsPrevious, vsPrevious) || other.vsPrevious == vsPrevious));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,income,expense,net,transactionCount,vsPrevious);

@override
String toString() {
  return 'PeriodSummary(from: $from, to: $to, income: $income, expense: $expense, net: $net, transactionCount: $transactionCount, vsPrevious: $vsPrevious)';
}

}

abstract mixin class _$PeriodSummaryCopyWith<$Res> implements $PeriodSummaryCopyWith<$Res> {
  factory _$PeriodSummaryCopyWith(_PeriodSummary value, $Res Function(_PeriodSummary) _then) = __$PeriodSummaryCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, double income, double expense, double net, int transactionCount, Comparison? vsPrevious
});

@override $ComparisonCopyWith<$Res>? get vsPrevious;

}

class __$PeriodSummaryCopyWithImpl<$Res>
    implements _$PeriodSummaryCopyWith<$Res> {
  __$PeriodSummaryCopyWithImpl(this._self, this._then);

  final _PeriodSummary _self;
  final $Res Function(_PeriodSummary) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? income = null,Object? expense = null,Object? net = null,Object? transactionCount = null,Object? vsPrevious = freezed,}) {
  return _then(_PeriodSummary(
from: null == from ? _self.from : from
as String,to: null == to ? _self.to : to
as String,income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,vsPrevious: freezed == vsPrevious ? _self.vsPrevious : vsPrevious
as Comparison?,
  ));
}

@override
@pragma('vm:prefer-inline')
$ComparisonCopyWith<$Res>? get vsPrevious {
    if (_self.vsPrevious == null) {
    return null;
  }

  return $ComparisonCopyWith<$Res>(_self.vsPrevious!, (value) {
    return _then(_self.copyWith(vsPrevious: value));
  });
}
}

mixin _$WeeklySummary {

 String get from; String get to; double get income; double get expense; double get net; int get transactionCount; Comparison? get vsPrevious;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklySummaryCopyWith<WeeklySummary> get copyWith => _$WeeklySummaryCopyWithImpl<WeeklySummary>(this as WeeklySummary, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklySummary&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.vsPrevious, vsPrevious) || other.vsPrevious == vsPrevious));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,income,expense,net,transactionCount,vsPrevious);

@override
String toString() {
  return 'WeeklySummary(from: $from, to: $to, income: $income, expense: $expense, net: $net, transactionCount: $transactionCount, vsPrevious: $vsPrevious)';
}

}

abstract mixin class $WeeklySummaryCopyWith<$Res>  {
  factory $WeeklySummaryCopyWith(WeeklySummary value, $Res Function(WeeklySummary) _then) = _$WeeklySummaryCopyWithImpl;
@useResult
$Res call({
 String from, String to, double income, double expense, double net, int transactionCount, Comparison? vsPrevious
});

$ComparisonCopyWith<$Res>? get vsPrevious;

}

class _$WeeklySummaryCopyWithImpl<$Res>
    implements $WeeklySummaryCopyWith<$Res> {
  _$WeeklySummaryCopyWithImpl(this._self, this._then);

  final WeeklySummary _self;
  final $Res Function(WeeklySummary) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? income = null,Object? expense = null,Object? net = null,Object? transactionCount = null,Object? vsPrevious = freezed,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from
as String,to: null == to ? _self.to : to
as String,income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,vsPrevious: freezed == vsPrevious ? _self.vsPrevious : vsPrevious
as Comparison?,
  ));
}

@override
@pragma('vm:prefer-inline')
$ComparisonCopyWith<$Res>? get vsPrevious {
    if (_self.vsPrevious == null) {
    return null;
  }

  return $ComparisonCopyWith<$Res>(_self.vsPrevious!, (value) {
    return _then(_self.copyWith(vsPrevious: value));
  });
}
}

extension WeeklySummaryPatterns on WeeklySummary {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklySummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklySummary value)  $default,){
final _that = this;
switch (_that) {
case _WeeklySummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklySummary value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklySummary() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  double income,  double expense,  double net,  int transactionCount,  Comparison? vsPrevious)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklySummary() when $default != null:
return $default(_that.from,_that.to,_that.income,_that.expense,_that.net,_that.transactionCount,_that.vsPrevious);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  double income,  double expense,  double net,  int transactionCount,  Comparison? vsPrevious)  $default,) {final _that = this;
switch (_that) {
case _WeeklySummary():
return $default(_that.from,_that.to,_that.income,_that.expense,_that.net,_that.transactionCount,_that.vsPrevious);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  double income,  double expense,  double net,  int transactionCount,  Comparison? vsPrevious)?  $default,) {final _that = this;
switch (_that) {
case _WeeklySummary() when $default != null:
return $default(_that.from,_that.to,_that.income,_that.expense,_that.net,_that.transactionCount,_that.vsPrevious);case _:
  return null;

}
}

}

@JsonSerializable()

class _WeeklySummary implements WeeklySummary {
  const _WeeklySummary({required this.from, required this.to, required this.income, required this.expense, required this.net, required this.transactionCount, this.vsPrevious});
  factory _WeeklySummary.fromJson(Map<String, dynamic> json) => _$WeeklySummaryFromJson(json);

@override final  String from;
@override final  String to;
@override final  double income;
@override final  double expense;
@override final  double net;
@override final  int transactionCount;
@override final  Comparison? vsPrevious;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklySummaryCopyWith<_WeeklySummary> get copyWith => __$WeeklySummaryCopyWithImpl<_WeeklySummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeeklySummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklySummary&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&(identical(other.net, net) || other.net == net)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount)&&(identical(other.vsPrevious, vsPrevious) || other.vsPrevious == vsPrevious));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,income,expense,net,transactionCount,vsPrevious);

@override
String toString() {
  return 'WeeklySummary(from: $from, to: $to, income: $income, expense: $expense, net: $net, transactionCount: $transactionCount, vsPrevious: $vsPrevious)';
}

}

abstract mixin class _$WeeklySummaryCopyWith<$Res> implements $WeeklySummaryCopyWith<$Res> {
  factory _$WeeklySummaryCopyWith(_WeeklySummary value, $Res Function(_WeeklySummary) _then) = __$WeeklySummaryCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, double income, double expense, double net, int transactionCount, Comparison? vsPrevious
});

@override $ComparisonCopyWith<$Res>? get vsPrevious;

}

class __$WeeklySummaryCopyWithImpl<$Res>
    implements _$WeeklySummaryCopyWith<$Res> {
  __$WeeklySummaryCopyWithImpl(this._self, this._then);

  final _WeeklySummary _self;
  final $Res Function(_WeeklySummary) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? income = null,Object? expense = null,Object? net = null,Object? transactionCount = null,Object? vsPrevious = freezed,}) {
  return _then(_WeeklySummary(
from: null == from ? _self.from : from
as String,to: null == to ? _self.to : to
as String,income: null == income ? _self.income : income
as double,expense: null == expense ? _self.expense : expense
as double,net: null == net ? _self.net : net
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,vsPrevious: freezed == vsPrevious ? _self.vsPrevious : vsPrevious
as Comparison?,
  ));
}

@override
@pragma('vm:prefer-inline')
$ComparisonCopyWith<$Res>? get vsPrevious {
    if (_self.vsPrevious == null) {
    return null;
  }

  return $ComparisonCopyWith<$Res>(_self.vsPrevious!, (value) {
    return _then(_self.copyWith(vsPrevious: value));
  });
}
}

mixin _$CategorySpendingItem {

 String get categoryId; String get name; String get icon; String get color; double get total; double get percentOfTotal; int get transactionCount;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorySpendingItemCopyWith<CategorySpendingItem> get copyWith => _$CategorySpendingItemCopyWithImpl<CategorySpendingItem>(this as CategorySpendingItem, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorySpendingItem&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.total, total) || other.total == total)&&(identical(other.percentOfTotal, percentOfTotal) || other.percentOfTotal == percentOfTotal)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,name,icon,color,total,percentOfTotal,transactionCount);

@override
String toString() {
  return 'CategorySpendingItem(categoryId: $categoryId, name: $name, icon: $icon, color: $color, total: $total, percentOfTotal: $percentOfTotal, transactionCount: $transactionCount)';
}

}

abstract mixin class $CategorySpendingItemCopyWith<$Res>  {
  factory $CategorySpendingItemCopyWith(CategorySpendingItem value, $Res Function(CategorySpendingItem) _then) = _$CategorySpendingItemCopyWithImpl;
@useResult
$Res call({
 String categoryId, String name, String icon, String color, double total, double percentOfTotal, int transactionCount
});

}

class _$CategorySpendingItemCopyWithImpl<$Res>
    implements $CategorySpendingItemCopyWith<$Res> {
  _$CategorySpendingItemCopyWithImpl(this._self, this._then);

  final CategorySpendingItem _self;
  final $Res Function(CategorySpendingItem) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? name = null,Object? icon = null,Object? color = null,Object? total = null,Object? percentOfTotal = null,Object? transactionCount = null,}) {
  return _then(_self.copyWith(
categoryId: null == categoryId ? _self.categoryId : categoryId
as String,name: null == name ? _self.name : name
as String,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,total: null == total ? _self.total : total
as double,percentOfTotal: null == percentOfTotal ? _self.percentOfTotal : percentOfTotal
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,
  ));
}

}

extension CategorySpendingItemPatterns on CategorySpendingItem {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategorySpendingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategorySpendingItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategorySpendingItem value)  $default,){
final _that = this;
switch (_that) {
case _CategorySpendingItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategorySpendingItem value)?  $default,){
final _that = this;
switch (_that) {
case _CategorySpendingItem() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String categoryId,  String name,  String icon,  String color,  double total,  double percentOfTotal,  int transactionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategorySpendingItem() when $default != null:
return $default(_that.categoryId,_that.name,_that.icon,_that.color,_that.total,_that.percentOfTotal,_that.transactionCount);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String categoryId,  String name,  String icon,  String color,  double total,  double percentOfTotal,  int transactionCount)  $default,) {final _that = this;
switch (_that) {
case _CategorySpendingItem():
return $default(_that.categoryId,_that.name,_that.icon,_that.color,_that.total,_that.percentOfTotal,_that.transactionCount);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String categoryId,  String name,  String icon,  String color,  double total,  double percentOfTotal,  int transactionCount)?  $default,) {final _that = this;
switch (_that) {
case _CategorySpendingItem() when $default != null:
return $default(_that.categoryId,_that.name,_that.icon,_that.color,_that.total,_that.percentOfTotal,_that.transactionCount);case _:
  return null;

}
}

}

@JsonSerializable()

class _CategorySpendingItem implements CategorySpendingItem {
  const _CategorySpendingItem({required this.categoryId, required this.name, required this.icon, required this.color, required this.total, required this.percentOfTotal, required this.transactionCount});
  factory _CategorySpendingItem.fromJson(Map<String, dynamic> json) => _$CategorySpendingItemFromJson(json);

@override final  String categoryId;
@override final  String name;
@override final  String icon;
@override final  String color;
@override final  double total;
@override final  double percentOfTotal;
@override final  int transactionCount;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategorySpendingItemCopyWith<_CategorySpendingItem> get copyWith => __$CategorySpendingItemCopyWithImpl<_CategorySpendingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategorySpendingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategorySpendingItem&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.total, total) || other.total == total)&&(identical(other.percentOfTotal, percentOfTotal) || other.percentOfTotal == percentOfTotal)&&(identical(other.transactionCount, transactionCount) || other.transactionCount == transactionCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,categoryId,name,icon,color,total,percentOfTotal,transactionCount);

@override
String toString() {
  return 'CategorySpendingItem(categoryId: $categoryId, name: $name, icon: $icon, color: $color, total: $total, percentOfTotal: $percentOfTotal, transactionCount: $transactionCount)';
}

}

abstract mixin class _$CategorySpendingItemCopyWith<$Res> implements $CategorySpendingItemCopyWith<$Res> {
  factory _$CategorySpendingItemCopyWith(_CategorySpendingItem value, $Res Function(_CategorySpendingItem) _then) = __$CategorySpendingItemCopyWithImpl;
@override @useResult
$Res call({
 String categoryId, String name, String icon, String color, double total, double percentOfTotal, int transactionCount
});

}

class __$CategorySpendingItemCopyWithImpl<$Res>
    implements _$CategorySpendingItemCopyWith<$Res> {
  __$CategorySpendingItemCopyWithImpl(this._self, this._then);

  final _CategorySpendingItem _self;
  final $Res Function(_CategorySpendingItem) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? name = null,Object? icon = null,Object? color = null,Object? total = null,Object? percentOfTotal = null,Object? transactionCount = null,}) {
  return _then(_CategorySpendingItem(
categoryId: null == categoryId ? _self.categoryId : categoryId
as String,name: null == name ? _self.name : name
as String,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,total: null == total ? _self.total : total
as double,percentOfTotal: null == percentOfTotal ? _self.percentOfTotal : percentOfTotal
as double,transactionCount: null == transactionCount ? _self.transactionCount : transactionCount
as int,
  ));
}

}

mixin _$BudgetProgress {

 double? get limitAmount; double? get spent; double? get remaining; double? get usedPercent; String get status;
 int get exceededCategories;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetProgressCopyWith<BudgetProgress> get copyWith => _$BudgetProgressCopyWithImpl<BudgetProgress>(this as BudgetProgress, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetProgress&&(identical(other.limitAmount, limitAmount) || other.limitAmount == limitAmount)&&(identical(other.spent, spent) || other.spent == spent)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.usedPercent, usedPercent) || other.usedPercent == usedPercent)&&(identical(other.status, status) || other.status == status)&&(identical(other.exceededCategories, exceededCategories) || other.exceededCategories == exceededCategories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,limitAmount,spent,remaining,usedPercent,status,exceededCategories);

@override
String toString() {
  return 'BudgetProgress(limitAmount: $limitAmount, spent: $spent, remaining: $remaining, usedPercent: $usedPercent, status: $status, exceededCategories: $exceededCategories)';
}

}

abstract mixin class $BudgetProgressCopyWith<$Res>  {
  factory $BudgetProgressCopyWith(BudgetProgress value, $Res Function(BudgetProgress) _then) = _$BudgetProgressCopyWithImpl;
@useResult
$Res call({
 double? limitAmount, double? spent, double? remaining, double? usedPercent, String status, int exceededCategories
});

}

class _$BudgetProgressCopyWithImpl<$Res>
    implements $BudgetProgressCopyWith<$Res> {
  _$BudgetProgressCopyWithImpl(this._self, this._then);

  final BudgetProgress _self;
  final $Res Function(BudgetProgress) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? limitAmount = freezed,Object? spent = freezed,Object? remaining = freezed,Object? usedPercent = freezed,Object? status = null,Object? exceededCategories = null,}) {
  return _then(_self.copyWith(
limitAmount: freezed == limitAmount ? _self.limitAmount : limitAmount
as double?,spent: freezed == spent ? _self.spent : spent
as double?,remaining: freezed == remaining ? _self.remaining : remaining
as double?,usedPercent: freezed == usedPercent ? _self.usedPercent : usedPercent
as double?,status: null == status ? _self.status : status
as String,exceededCategories: null == exceededCategories ? _self.exceededCategories : exceededCategories
as int,
  ));
}

}

extension BudgetProgressPatterns on BudgetProgress {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetProgress() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetProgress value)  $default,){
final _that = this;
switch (_that) {
case _BudgetProgress():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetProgress value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetProgress() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? limitAmount,  double? spent,  double? remaining,  double? usedPercent,  String status,  int exceededCategories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetProgress() when $default != null:
return $default(_that.limitAmount,_that.spent,_that.remaining,_that.usedPercent,_that.status,_that.exceededCategories);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? limitAmount,  double? spent,  double? remaining,  double? usedPercent,  String status,  int exceededCategories)  $default,) {final _that = this;
switch (_that) {
case _BudgetProgress():
return $default(_that.limitAmount,_that.spent,_that.remaining,_that.usedPercent,_that.status,_that.exceededCategories);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? limitAmount,  double? spent,  double? remaining,  double? usedPercent,  String status,  int exceededCategories)?  $default,) {final _that = this;
switch (_that) {
case _BudgetProgress() when $default != null:
return $default(_that.limitAmount,_that.spent,_that.remaining,_that.usedPercent,_that.status,_that.exceededCategories);case _:
  return null;

}
}

}

@JsonSerializable()

class _BudgetProgress extends BudgetProgress {
  const _BudgetProgress({this.limitAmount, this.spent, this.remaining, this.usedPercent, required this.status, required this.exceededCategories}): super._();
  factory _BudgetProgress.fromJson(Map<String, dynamic> json) => _$BudgetProgressFromJson(json);

@override final  double? limitAmount;
@override final  double? spent;
@override final  double? remaining;
@override final  double? usedPercent;
@override final  String status;

@override final  int exceededCategories;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetProgressCopyWith<_BudgetProgress> get copyWith => __$BudgetProgressCopyWithImpl<_BudgetProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BudgetProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetProgress&&(identical(other.limitAmount, limitAmount) || other.limitAmount == limitAmount)&&(identical(other.spent, spent) || other.spent == spent)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.usedPercent, usedPercent) || other.usedPercent == usedPercent)&&(identical(other.status, status) || other.status == status)&&(identical(other.exceededCategories, exceededCategories) || other.exceededCategories == exceededCategories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,limitAmount,spent,remaining,usedPercent,status,exceededCategories);

@override
String toString() {
  return 'BudgetProgress(limitAmount: $limitAmount, spent: $spent, remaining: $remaining, usedPercent: $usedPercent, status: $status, exceededCategories: $exceededCategories)';
}

}

abstract mixin class _$BudgetProgressCopyWith<$Res> implements $BudgetProgressCopyWith<$Res> {
  factory _$BudgetProgressCopyWith(_BudgetProgress value, $Res Function(_BudgetProgress) _then) = __$BudgetProgressCopyWithImpl;
@override @useResult
$Res call({
 double? limitAmount, double? spent, double? remaining, double? usedPercent, String status, int exceededCategories
});

}

class __$BudgetProgressCopyWithImpl<$Res>
    implements _$BudgetProgressCopyWith<$Res> {
  __$BudgetProgressCopyWithImpl(this._self, this._then);

  final _BudgetProgress _self;
  final $Res Function(_BudgetProgress) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? limitAmount = freezed,Object? spent = freezed,Object? remaining = freezed,Object? usedPercent = freezed,Object? status = null,Object? exceededCategories = null,}) {
  return _then(_BudgetProgress(
limitAmount: freezed == limitAmount ? _self.limitAmount : limitAmount
as double?,spent: freezed == spent ? _self.spent : spent
as double?,remaining: freezed == remaining ? _self.remaining : remaining
as double?,usedPercent: freezed == usedPercent ? _self.usedPercent : usedPercent
as double?,status: null == status ? _self.status : status
as String,exceededCategories: null == exceededCategories ? _self.exceededCategories : exceededCategories
as int,
  ));
}

}

mixin _$GoalProgress {

 String get goalId; String get name; String get icon; String get color; double get targetAmount; double get currentAmount; double get progressPercent; String? get targetDate;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalProgressCopyWith<GoalProgress> get copyWith => _$GoalProgressCopyWithImpl<GoalProgress>(this as GoalProgress, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalProgress&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.currentAmount, currentAmount) || other.currentAmount == currentAmount)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goalId,name,icon,color,targetAmount,currentAmount,progressPercent,targetDate);

@override
String toString() {
  return 'GoalProgress(goalId: $goalId, name: $name, icon: $icon, color: $color, targetAmount: $targetAmount, currentAmount: $currentAmount, progressPercent: $progressPercent, targetDate: $targetDate)';
}

}

abstract mixin class $GoalProgressCopyWith<$Res>  {
  factory $GoalProgressCopyWith(GoalProgress value, $Res Function(GoalProgress) _then) = _$GoalProgressCopyWithImpl;
@useResult
$Res call({
 String goalId, String name, String icon, String color, double targetAmount, double currentAmount, double progressPercent, String? targetDate
});

}

class _$GoalProgressCopyWithImpl<$Res>
    implements $GoalProgressCopyWith<$Res> {
  _$GoalProgressCopyWithImpl(this._self, this._then);

  final GoalProgress _self;
  final $Res Function(GoalProgress) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? goalId = null,Object? name = null,Object? icon = null,Object? color = null,Object? targetAmount = null,Object? currentAmount = null,Object? progressPercent = null,Object? targetDate = freezed,}) {
  return _then(_self.copyWith(
goalId: null == goalId ? _self.goalId : goalId
as String,name: null == name ? _self.name : name
as String,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount
as double,currentAmount: null == currentAmount ? _self.currentAmount : currentAmount
as double,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent
as double,targetDate: freezed == targetDate ? _self.targetDate : targetDate
as String?,
  ));
}

}

extension GoalProgressPatterns on GoalProgress {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoalProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoalProgress() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoalProgress value)  $default,){
final _that = this;
switch (_that) {
case _GoalProgress():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoalProgress value)?  $default,){
final _that = this;
switch (_that) {
case _GoalProgress() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String goalId,  String name,  String icon,  String color,  double targetAmount,  double currentAmount,  double progressPercent,  String? targetDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoalProgress() when $default != null:
return $default(_that.goalId,_that.name,_that.icon,_that.color,_that.targetAmount,_that.currentAmount,_that.progressPercent,_that.targetDate);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String goalId,  String name,  String icon,  String color,  double targetAmount,  double currentAmount,  double progressPercent,  String? targetDate)  $default,) {final _that = this;
switch (_that) {
case _GoalProgress():
return $default(_that.goalId,_that.name,_that.icon,_that.color,_that.targetAmount,_that.currentAmount,_that.progressPercent,_that.targetDate);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String goalId,  String name,  String icon,  String color,  double targetAmount,  double currentAmount,  double progressPercent,  String? targetDate)?  $default,) {final _that = this;
switch (_that) {
case _GoalProgress() when $default != null:
return $default(_that.goalId,_that.name,_that.icon,_that.color,_that.targetAmount,_that.currentAmount,_that.progressPercent,_that.targetDate);case _:
  return null;

}
}

}

@JsonSerializable()

class _GoalProgress implements GoalProgress {
  const _GoalProgress({required this.goalId, required this.name, required this.icon, required this.color, required this.targetAmount, required this.currentAmount, required this.progressPercent, this.targetDate});
  factory _GoalProgress.fromJson(Map<String, dynamic> json) => _$GoalProgressFromJson(json);

@override final  String goalId;
@override final  String name;
@override final  String icon;
@override final  String color;
@override final  double targetAmount;
@override final  double currentAmount;
@override final  double progressPercent;
@override final  String? targetDate;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalProgressCopyWith<_GoalProgress> get copyWith => __$GoalProgressCopyWithImpl<_GoalProgress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalProgressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalProgress&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.currentAmount, currentAmount) || other.currentAmount == currentAmount)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goalId,name,icon,color,targetAmount,currentAmount,progressPercent,targetDate);

@override
String toString() {
  return 'GoalProgress(goalId: $goalId, name: $name, icon: $icon, color: $color, targetAmount: $targetAmount, currentAmount: $currentAmount, progressPercent: $progressPercent, targetDate: $targetDate)';
}

}

abstract mixin class _$GoalProgressCopyWith<$Res> implements $GoalProgressCopyWith<$Res> {
  factory _$GoalProgressCopyWith(_GoalProgress value, $Res Function(_GoalProgress) _then) = __$GoalProgressCopyWithImpl;
@override @useResult
$Res call({
 String goalId, String name, String icon, String color, double targetAmount, double currentAmount, double progressPercent, String? targetDate
});

}

class __$GoalProgressCopyWithImpl<$Res>
    implements _$GoalProgressCopyWith<$Res> {
  __$GoalProgressCopyWithImpl(this._self, this._then);

  final _GoalProgress _self;
  final $Res Function(_GoalProgress) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? goalId = null,Object? name = null,Object? icon = null,Object? color = null,Object? targetAmount = null,Object? currentAmount = null,Object? progressPercent = null,Object? targetDate = freezed,}) {
  return _then(_GoalProgress(
goalId: null == goalId ? _self.goalId : goalId
as String,name: null == name ? _self.name : name
as String,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount
as double,currentAmount: null == currentAmount ? _self.currentAmount : currentAmount
as double,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent
as double,targetDate: freezed == targetDate ? _self.targetDate : targetDate
as String?,
  ));
}

}

mixin _$UpcomingItem {

 String get recurringId; String get description; double get amount; String get categoryName; String get categoryIcon; String get categoryColor; String get nextOccurrenceDate; int get daysUntil; bool get autoPost;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpcomingItemCopyWith<UpcomingItem> get copyWith => _$UpcomingItemCopyWithImpl<UpcomingItem>(this as UpcomingItem, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpcomingItem&&(identical(other.recurringId, recurringId) || other.recurringId == recurringId)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.nextOccurrenceDate, nextOccurrenceDate) || other.nextOccurrenceDate == nextOccurrenceDate)&&(identical(other.daysUntil, daysUntil) || other.daysUntil == daysUntil)&&(identical(other.autoPost, autoPost) || other.autoPost == autoPost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,recurringId,description,amount,categoryName,categoryIcon,categoryColor,nextOccurrenceDate,daysUntil,autoPost);

@override
String toString() {
  return 'UpcomingItem(recurringId: $recurringId, description: $description, amount: $amount, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, nextOccurrenceDate: $nextOccurrenceDate, daysUntil: $daysUntil, autoPost: $autoPost)';
}

}

abstract mixin class $UpcomingItemCopyWith<$Res>  {
  factory $UpcomingItemCopyWith(UpcomingItem value, $Res Function(UpcomingItem) _then) = _$UpcomingItemCopyWithImpl;
@useResult
$Res call({
 String recurringId, String description, double amount, String categoryName, String categoryIcon, String categoryColor, String nextOccurrenceDate, int daysUntil, bool autoPost
});

}

class _$UpcomingItemCopyWithImpl<$Res>
    implements $UpcomingItemCopyWith<$Res> {
  _$UpcomingItemCopyWithImpl(this._self, this._then);

  final UpcomingItem _self;
  final $Res Function(UpcomingItem) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? recurringId = null,Object? description = null,Object? amount = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? nextOccurrenceDate = null,Object? daysUntil = null,Object? autoPost = null,}) {
  return _then(_self.copyWith(
recurringId: null == recurringId ? _self.recurringId : recurringId
as String,description: null == description ? _self.description : description
as String,amount: null == amount ? _self.amount : amount
as double,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,nextOccurrenceDate: null == nextOccurrenceDate ? _self.nextOccurrenceDate : nextOccurrenceDate
as String,daysUntil: null == daysUntil ? _self.daysUntil : daysUntil
as int,autoPost: null == autoPost ? _self.autoPost : autoPost
as bool,
  ));
}

}

extension UpcomingItemPatterns on UpcomingItem {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpcomingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpcomingItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpcomingItem value)  $default,){
final _that = this;
switch (_that) {
case _UpcomingItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpcomingItem value)?  $default,){
final _that = this;
switch (_that) {
case _UpcomingItem() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String recurringId,  String description,  double amount,  String categoryName,  String categoryIcon,  String categoryColor,  String nextOccurrenceDate,  int daysUntil,  bool autoPost)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpcomingItem() when $default != null:
return $default(_that.recurringId,_that.description,_that.amount,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.nextOccurrenceDate,_that.daysUntil,_that.autoPost);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String recurringId,  String description,  double amount,  String categoryName,  String categoryIcon,  String categoryColor,  String nextOccurrenceDate,  int daysUntil,  bool autoPost)  $default,) {final _that = this;
switch (_that) {
case _UpcomingItem():
return $default(_that.recurringId,_that.description,_that.amount,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.nextOccurrenceDate,_that.daysUntil,_that.autoPost);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String recurringId,  String description,  double amount,  String categoryName,  String categoryIcon,  String categoryColor,  String nextOccurrenceDate,  int daysUntil,  bool autoPost)?  $default,) {final _that = this;
switch (_that) {
case _UpcomingItem() when $default != null:
return $default(_that.recurringId,_that.description,_that.amount,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.nextOccurrenceDate,_that.daysUntil,_that.autoPost);case _:
  return null;

}
}

}

@JsonSerializable()

class _UpcomingItem implements UpcomingItem {
  const _UpcomingItem({required this.recurringId, required this.description, required this.amount, required this.categoryName, required this.categoryIcon, required this.categoryColor, required this.nextOccurrenceDate, required this.daysUntil, required this.autoPost});
  factory _UpcomingItem.fromJson(Map<String, dynamic> json) => _$UpcomingItemFromJson(json);

@override final  String recurringId;
@override final  String description;
@override final  double amount;
@override final  String categoryName;
@override final  String categoryIcon;
@override final  String categoryColor;
@override final  String nextOccurrenceDate;
@override final  int daysUntil;
@override final  bool autoPost;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpcomingItemCopyWith<_UpcomingItem> get copyWith => __$UpcomingItemCopyWithImpl<_UpcomingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpcomingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpcomingItem&&(identical(other.recurringId, recurringId) || other.recurringId == recurringId)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.nextOccurrenceDate, nextOccurrenceDate) || other.nextOccurrenceDate == nextOccurrenceDate)&&(identical(other.daysUntil, daysUntil) || other.daysUntil == daysUntil)&&(identical(other.autoPost, autoPost) || other.autoPost == autoPost));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,recurringId,description,amount,categoryName,categoryIcon,categoryColor,nextOccurrenceDate,daysUntil,autoPost);

@override
String toString() {
  return 'UpcomingItem(recurringId: $recurringId, description: $description, amount: $amount, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, nextOccurrenceDate: $nextOccurrenceDate, daysUntil: $daysUntil, autoPost: $autoPost)';
}

}

abstract mixin class _$UpcomingItemCopyWith<$Res> implements $UpcomingItemCopyWith<$Res> {
  factory _$UpcomingItemCopyWith(_UpcomingItem value, $Res Function(_UpcomingItem) _then) = __$UpcomingItemCopyWithImpl;
@override @useResult
$Res call({
 String recurringId, String description, double amount, String categoryName, String categoryIcon, String categoryColor, String nextOccurrenceDate, int daysUntil, bool autoPost
});

}

class __$UpcomingItemCopyWithImpl<$Res>
    implements _$UpcomingItemCopyWith<$Res> {
  __$UpcomingItemCopyWithImpl(this._self, this._then);

  final _UpcomingItem _self;
  final $Res Function(_UpcomingItem) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? recurringId = null,Object? description = null,Object? amount = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? nextOccurrenceDate = null,Object? daysUntil = null,Object? autoPost = null,}) {
  return _then(_UpcomingItem(
recurringId: null == recurringId ? _self.recurringId : recurringId
as String,description: null == description ? _self.description : description
as String,amount: null == amount ? _self.amount : amount
as double,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,nextOccurrenceDate: null == nextOccurrenceDate ? _self.nextOccurrenceDate : nextOccurrenceDate
as String,daysUntil: null == daysUntil ? _self.daysUntil : daysUntil
as int,autoPost: null == autoPost ? _self.autoPost : autoPost
as bool,
  ));
}

}

mixin _$RecentTransaction {

 String get id; String get description; double get amount; String get type;
 String get categoryName; String get categoryIcon; String get categoryColor; String get transactionDate;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentTransactionCopyWith<RecentTransaction> get copyWith => _$RecentTransactionCopyWithImpl<RecentTransaction>(this as RecentTransaction, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,description,amount,type,categoryName,categoryIcon,categoryColor,transactionDate);

@override
String toString() {
  return 'RecentTransaction(id: $id, description: $description, amount: $amount, type: $type, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, transactionDate: $transactionDate)';
}

}

abstract mixin class $RecentTransactionCopyWith<$Res>  {
  factory $RecentTransactionCopyWith(RecentTransaction value, $Res Function(RecentTransaction) _then) = _$RecentTransactionCopyWithImpl;
@useResult
$Res call({
 String id, String description, double amount, String type, String categoryName, String categoryIcon, String categoryColor, String transactionDate
});

}

class _$RecentTransactionCopyWithImpl<$Res>
    implements $RecentTransactionCopyWith<$Res> {
  _$RecentTransactionCopyWithImpl(this._self, this._then);

  final RecentTransaction _self;
  final $Res Function(RecentTransaction) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? description = null,Object? amount = null,Object? type = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? transactionDate = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,description: null == description ? _self.description : description
as String,amount: null == amount ? _self.amount : amount
as double,type: null == type ? _self.type : type
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate
as String,
  ));
}

}

extension RecentTransactionPatterns on RecentTransaction {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecentTransaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecentTransaction() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecentTransaction value)  $default,){
final _that = this;
switch (_that) {
case _RecentTransaction():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecentTransaction value)?  $default,){
final _that = this;
switch (_that) {
case _RecentTransaction() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String description,  double amount,  String type,  String categoryName,  String categoryIcon,  String categoryColor,  String transactionDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecentTransaction() when $default != null:
return $default(_that.id,_that.description,_that.amount,_that.type,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.transactionDate);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String description,  double amount,  String type,  String categoryName,  String categoryIcon,  String categoryColor,  String transactionDate)  $default,) {final _that = this;
switch (_that) {
case _RecentTransaction():
return $default(_that.id,_that.description,_that.amount,_that.type,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.transactionDate);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String description,  double amount,  String type,  String categoryName,  String categoryIcon,  String categoryColor,  String transactionDate)?  $default,) {final _that = this;
switch (_that) {
case _RecentTransaction() when $default != null:
return $default(_that.id,_that.description,_that.amount,_that.type,_that.categoryName,_that.categoryIcon,_that.categoryColor,_that.transactionDate);case _:
  return null;

}
}

}

@JsonSerializable()

class _RecentTransaction extends RecentTransaction {
  const _RecentTransaction({required this.id, required this.description, required this.amount, required this.type, required this.categoryName, required this.categoryIcon, required this.categoryColor, required this.transactionDate}): super._();
  factory _RecentTransaction.fromJson(Map<String, dynamic> json) => _$RecentTransactionFromJson(json);

@override final  String id;
@override final  String description;
@override final  double amount;
@override final  String type;

@override final  String categoryName;
@override final  String categoryIcon;
@override final  String categoryColor;
@override final  String transactionDate;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecentTransactionCopyWith<_RecentTransaction> get copyWith => __$RecentTransactionCopyWithImpl<_RecentTransaction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecentTransactionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecentTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryColor, categoryColor) || other.categoryColor == categoryColor)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,description,amount,type,categoryName,categoryIcon,categoryColor,transactionDate);

@override
String toString() {
  return 'RecentTransaction(id: $id, description: $description, amount: $amount, type: $type, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryColor: $categoryColor, transactionDate: $transactionDate)';
}

}

abstract mixin class _$RecentTransactionCopyWith<$Res> implements $RecentTransactionCopyWith<$Res> {
  factory _$RecentTransactionCopyWith(_RecentTransaction value, $Res Function(_RecentTransaction) _then) = __$RecentTransactionCopyWithImpl;
@override @useResult
$Res call({
 String id, String description, double amount, String type, String categoryName, String categoryIcon, String categoryColor, String transactionDate
});

}

class __$RecentTransactionCopyWithImpl<$Res>
    implements _$RecentTransactionCopyWith<$Res> {
  __$RecentTransactionCopyWithImpl(this._self, this._then);

  final _RecentTransaction _self;
  final $Res Function(_RecentTransaction) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? description = null,Object? amount = null,Object? type = null,Object? categoryName = null,Object? categoryIcon = null,Object? categoryColor = null,Object? transactionDate = null,}) {
  return _then(_RecentTransaction(
id: null == id ? _self.id : id
as String,description: null == description ? _self.description : description
as String,amount: null == amount ? _self.amount : amount
as double,type: null == type ? _self.type : type
as String,categoryName: null == categoryName ? _self.categoryName : categoryName
as String,categoryIcon: null == categoryIcon ? _self.categoryIcon : categoryIcon
as String,categoryColor: null == categoryColor ? _self.categoryColor : categoryColor
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate
as String,
  ));
}

}