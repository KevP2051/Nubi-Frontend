part of 'savings_goal.dart';

T _$identity<T>(T value) => value;

mixin _$SavingsGoal {

 String get id; String get name; String? get description; double get targetAmount; double get currentAmount; double get remainingAmount; double get progressPercent; String? get targetDate; int? get daysRemaining; double? get requiredMonthlyContribution; String get icon; String get color; String get status;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavingsGoalCopyWith<SavingsGoal> get copyWith => _$SavingsGoalCopyWithImpl<SavingsGoal>(this as SavingsGoal, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavingsGoal&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.currentAmount, currentAmount) || other.currentAmount == currentAmount)&&(identical(other.remainingAmount, remainingAmount) || other.remainingAmount == remainingAmount)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate)&&(identical(other.daysRemaining, daysRemaining) || other.daysRemaining == daysRemaining)&&(identical(other.requiredMonthlyContribution, requiredMonthlyContribution) || other.requiredMonthlyContribution == requiredMonthlyContribution)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,targetAmount,currentAmount,remainingAmount,progressPercent,targetDate,daysRemaining,requiredMonthlyContribution,icon,color,status);

@override
String toString() {
  return 'SavingsGoal(id: $id, name: $name, description: $description, targetAmount: $targetAmount, currentAmount: $currentAmount, remainingAmount: $remainingAmount, progressPercent: $progressPercent, targetDate: $targetDate, daysRemaining: $daysRemaining, requiredMonthlyContribution: $requiredMonthlyContribution, icon: $icon, color: $color, status: $status)';
}

}

abstract mixin class $SavingsGoalCopyWith<$Res>  {
  factory $SavingsGoalCopyWith(SavingsGoal value, $Res Function(SavingsGoal) _then) = _$SavingsGoalCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, double targetAmount, double currentAmount, double remainingAmount, double progressPercent, String? targetDate, int? daysRemaining, double? requiredMonthlyContribution, String icon, String color, String status
});

}

class _$SavingsGoalCopyWithImpl<$Res>
    implements $SavingsGoalCopyWith<$Res> {
  _$SavingsGoalCopyWithImpl(this._self, this._then);

  final SavingsGoal _self;
  final $Res Function(SavingsGoal) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? targetAmount = null,Object? currentAmount = null,Object? remainingAmount = null,Object? progressPercent = null,Object? targetDate = freezed,Object? daysRemaining = freezed,Object? requiredMonthlyContribution = freezed,Object? icon = null,Object? color = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,name: null == name ? _self.name : name
as String,description: freezed == description ? _self.description : description
as String?,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount
as double,currentAmount: null == currentAmount ? _self.currentAmount : currentAmount
as double,remainingAmount: null == remainingAmount ? _self.remainingAmount : remainingAmount
as double,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent
as double,targetDate: freezed == targetDate ? _self.targetDate : targetDate
as String?,daysRemaining: freezed == daysRemaining ? _self.daysRemaining : daysRemaining
as int?,requiredMonthlyContribution: freezed == requiredMonthlyContribution ? _self.requiredMonthlyContribution : requiredMonthlyContribution
as double?,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,status: null == status ? _self.status : status
as String,
  ));
}

}

extension SavingsGoalPatterns on SavingsGoal {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavingsGoal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavingsGoal() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavingsGoal value)  $default,){
final _that = this;
switch (_that) {
case _SavingsGoal():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavingsGoal value)?  $default,){
final _that = this;
switch (_that) {
case _SavingsGoal() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  double targetAmount,  double currentAmount,  double remainingAmount,  double progressPercent,  String? targetDate,  int? daysRemaining,  double? requiredMonthlyContribution,  String icon,  String color,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavingsGoal() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.targetAmount,_that.currentAmount,_that.remainingAmount,_that.progressPercent,_that.targetDate,_that.daysRemaining,_that.requiredMonthlyContribution,_that.icon,_that.color,_that.status);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  double targetAmount,  double currentAmount,  double remainingAmount,  double progressPercent,  String? targetDate,  int? daysRemaining,  double? requiredMonthlyContribution,  String icon,  String color,  String status)  $default,) {final _that = this;
switch (_that) {
case _SavingsGoal():
return $default(_that.id,_that.name,_that.description,_that.targetAmount,_that.currentAmount,_that.remainingAmount,_that.progressPercent,_that.targetDate,_that.daysRemaining,_that.requiredMonthlyContribution,_that.icon,_that.color,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  double targetAmount,  double currentAmount,  double remainingAmount,  double progressPercent,  String? targetDate,  int? daysRemaining,  double? requiredMonthlyContribution,  String icon,  String color,  String status)?  $default,) {final _that = this;
switch (_that) {
case _SavingsGoal() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.targetAmount,_that.currentAmount,_that.remainingAmount,_that.progressPercent,_that.targetDate,_that.daysRemaining,_that.requiredMonthlyContribution,_that.icon,_that.color,_that.status);case _:
  return null;

}
}

}

@JsonSerializable()

class _SavingsGoal extends SavingsGoal {
  const _SavingsGoal({required this.id, required this.name, this.description, required this.targetAmount, required this.currentAmount, required this.remainingAmount, required this.progressPercent, this.targetDate, this.daysRemaining, this.requiredMonthlyContribution, required this.icon, required this.color, required this.status}): super._();
  factory _SavingsGoal.fromJson(Map<String, dynamic> json) => _$SavingsGoalFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  double targetAmount;
@override final  double currentAmount;
@override final  double remainingAmount;
@override final  double progressPercent;
@override final  String? targetDate;
@override final  int? daysRemaining;
@override final  double? requiredMonthlyContribution;
@override final  String icon;
@override final  String color;
@override final  String status;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavingsGoalCopyWith<_SavingsGoal> get copyWith => __$SavingsGoalCopyWithImpl<_SavingsGoal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SavingsGoalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavingsGoal&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.currentAmount, currentAmount) || other.currentAmount == currentAmount)&&(identical(other.remainingAmount, remainingAmount) || other.remainingAmount == remainingAmount)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate)&&(identical(other.daysRemaining, daysRemaining) || other.daysRemaining == daysRemaining)&&(identical(other.requiredMonthlyContribution, requiredMonthlyContribution) || other.requiredMonthlyContribution == requiredMonthlyContribution)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,targetAmount,currentAmount,remainingAmount,progressPercent,targetDate,daysRemaining,requiredMonthlyContribution,icon,color,status);

@override
String toString() {
  return 'SavingsGoal(id: $id, name: $name, description: $description, targetAmount: $targetAmount, currentAmount: $currentAmount, remainingAmount: $remainingAmount, progressPercent: $progressPercent, targetDate: $targetDate, daysRemaining: $daysRemaining, requiredMonthlyContribution: $requiredMonthlyContribution, icon: $icon, color: $color, status: $status)';
}

}

abstract mixin class _$SavingsGoalCopyWith<$Res> implements $SavingsGoalCopyWith<$Res> {
  factory _$SavingsGoalCopyWith(_SavingsGoal value, $Res Function(_SavingsGoal) _then) = __$SavingsGoalCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, double targetAmount, double currentAmount, double remainingAmount, double progressPercent, String? targetDate, int? daysRemaining, double? requiredMonthlyContribution, String icon, String color, String status
});

}

class __$SavingsGoalCopyWithImpl<$Res>
    implements _$SavingsGoalCopyWith<$Res> {
  __$SavingsGoalCopyWithImpl(this._self, this._then);

  final _SavingsGoal _self;
  final $Res Function(_SavingsGoal) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? targetAmount = null,Object? currentAmount = null,Object? remainingAmount = null,Object? progressPercent = null,Object? targetDate = freezed,Object? daysRemaining = freezed,Object? requiredMonthlyContribution = freezed,Object? icon = null,Object? color = null,Object? status = null,}) {
  return _then(_SavingsGoal(
id: null == id ? _self.id : id
as String,name: null == name ? _self.name : name
as String,description: freezed == description ? _self.description : description
as String?,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount
as double,currentAmount: null == currentAmount ? _self.currentAmount : currentAmount
as double,remainingAmount: null == remainingAmount ? _self.remainingAmount : remainingAmount
as double,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent
as double,targetDate: freezed == targetDate ? _self.targetDate : targetDate
as String?,daysRemaining: freezed == daysRemaining ? _self.daysRemaining : daysRemaining
as int?,requiredMonthlyContribution: freezed == requiredMonthlyContribution ? _self.requiredMonthlyContribution : requiredMonthlyContribution
as double?,icon: null == icon ? _self.icon : icon
as String,color: null == color ? _self.color : color
as String,status: null == status ? _self.status : status
as String,
  ));
}

}

mixin _$Contribution {

 String get id; String get goalId; String get type;
 double get amount; String get contributionDate; String? get transactionId; String? get notes;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContributionCopyWith<Contribution> get copyWith => _$ContributionCopyWithImpl<Contribution>(this as Contribution, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contribution&&(identical(other.id, id) || other.id == id)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.contributionDate, contributionDate) || other.contributionDate == contributionDate)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,goalId,type,amount,contributionDate,transactionId,notes);

@override
String toString() {
  return 'Contribution(id: $id, goalId: $goalId, type: $type, amount: $amount, contributionDate: $contributionDate, transactionId: $transactionId, notes: $notes)';
}

}

abstract mixin class $ContributionCopyWith<$Res>  {
  factory $ContributionCopyWith(Contribution value, $Res Function(Contribution) _then) = _$ContributionCopyWithImpl;
@useResult
$Res call({
 String id, String goalId, String type, double amount, String contributionDate, String? transactionId, String? notes
});

}

class _$ContributionCopyWithImpl<$Res>
    implements $ContributionCopyWith<$Res> {
  _$ContributionCopyWithImpl(this._self, this._then);

  final Contribution _self;
  final $Res Function(Contribution) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? goalId = null,Object? type = null,Object? amount = null,Object? contributionDate = null,Object? transactionId = freezed,Object? notes = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id
as String,goalId: null == goalId ? _self.goalId : goalId
as String,type: null == type ? _self.type : type
as String,amount: null == amount ? _self.amount : amount
as double,contributionDate: null == contributionDate ? _self.contributionDate : contributionDate
as String,transactionId: freezed == transactionId ? _self.transactionId : transactionId
as String?,notes: freezed == notes ? _self.notes : notes
as String?,
  ));
}

}

extension ContributionPatterns on Contribution {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contribution value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contribution() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contribution value)  $default,){
final _that = this;
switch (_that) {
case _Contribution():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contribution value)?  $default,){
final _that = this;
switch (_that) {
case _Contribution() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String goalId,  String type,  double amount,  String contributionDate,  String? transactionId,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contribution() when $default != null:
return $default(_that.id,_that.goalId,_that.type,_that.amount,_that.contributionDate,_that.transactionId,_that.notes);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String goalId,  String type,  double amount,  String contributionDate,  String? transactionId,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _Contribution():
return $default(_that.id,_that.goalId,_that.type,_that.amount,_that.contributionDate,_that.transactionId,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String goalId,  String type,  double amount,  String contributionDate,  String? transactionId,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _Contribution() when $default != null:
return $default(_that.id,_that.goalId,_that.type,_that.amount,_that.contributionDate,_that.transactionId,_that.notes);case _:
  return null;

}
}

}

@JsonSerializable()

class _Contribution extends Contribution {
  const _Contribution({required this.id, required this.goalId, required this.type, required this.amount, required this.contributionDate, this.transactionId, this.notes}): super._();
  factory _Contribution.fromJson(Map<String, dynamic> json) => _$ContributionFromJson(json);

@override final  String id;
@override final  String goalId;
@override final  String type;

@override final  double amount;
@override final  String contributionDate;
@override final  String? transactionId;
@override final  String? notes;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContributionCopyWith<_Contribution> get copyWith => __$ContributionCopyWithImpl<_Contribution>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContributionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contribution&&(identical(other.id, id) || other.id == id)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.contributionDate, contributionDate) || other.contributionDate == contributionDate)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,goalId,type,amount,contributionDate,transactionId,notes);

@override
String toString() {
  return 'Contribution(id: $id, goalId: $goalId, type: $type, amount: $amount, contributionDate: $contributionDate, transactionId: $transactionId, notes: $notes)';
}

}

abstract mixin class _$ContributionCopyWith<$Res> implements $ContributionCopyWith<$Res> {
  factory _$ContributionCopyWith(_Contribution value, $Res Function(_Contribution) _then) = __$ContributionCopyWithImpl;
@override @useResult
$Res call({
 String id, String goalId, String type, double amount, String contributionDate, String? transactionId, String? notes
});

}

class __$ContributionCopyWithImpl<$Res>
    implements _$ContributionCopyWith<$Res> {
  __$ContributionCopyWithImpl(this._self, this._then);

  final _Contribution _self;
  final $Res Function(_Contribution) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? goalId = null,Object? type = null,Object? amount = null,Object? contributionDate = null,Object? transactionId = freezed,Object? notes = freezed,}) {
  return _then(_Contribution(
id: null == id ? _self.id : id
as String,goalId: null == goalId ? _self.goalId : goalId
as String,type: null == type ? _self.type : type
as String,amount: null == amount ? _self.amount : amount
as double,contributionDate: null == contributionDate ? _self.contributionDate : contributionDate
as String,transactionId: freezed == transactionId ? _self.transactionId : transactionId
as String?,notes: freezed == notes ? _self.notes : notes
as String?,
  ));
}

}