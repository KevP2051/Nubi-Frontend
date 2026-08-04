part of 'savings_goal.dart';

_SavingsGoal _$SavingsGoalFromJson(Map<String, dynamic> json) => _SavingsGoal(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  targetAmount: (json['targetAmount'] as num).toDouble(),
  currentAmount: (json['currentAmount'] as num).toDouble(),
  remainingAmount: (json['remainingAmount'] as num).toDouble(),
  progressPercent: (json['progressPercent'] as num).toDouble(),
  targetDate: json['targetDate'] as String?,
  daysRemaining: (json['daysRemaining'] as num?)?.toInt(),
  requiredMonthlyContribution: (json['requiredMonthlyContribution'] as num?)
      ?.toDouble(),
  icon: json['icon'] as String,
  color: json['color'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$SavingsGoalToJson(_SavingsGoal instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': ?instance.description,
      'targetAmount': instance.targetAmount,
      'currentAmount': instance.currentAmount,
      'remainingAmount': instance.remainingAmount,
      'progressPercent': instance.progressPercent,
      'targetDate': ?instance.targetDate,
      'daysRemaining': ?instance.daysRemaining,
      'requiredMonthlyContribution': ?instance.requiredMonthlyContribution,
      'icon': instance.icon,
      'color': instance.color,
      'status': instance.status,
    };

_Contribution _$ContributionFromJson(Map<String, dynamic> json) =>
    _Contribution(
      id: json['id'] as String,
      goalId: json['goalId'] as String,
      type: json['type'] as String,
      amount: (json['amount'] as num).toDouble(),
      contributionDate: json['contributionDate'] as String,
      transactionId: json['transactionId'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$ContributionToJson(_Contribution instance) =>
    <String, dynamic>{
      'id': instance.id,
      'goalId': instance.goalId,
      'type': instance.type,
      'amount': instance.amount,
      'contributionDate': instance.contributionDate,
      'transactionId': ?instance.transactionId,
      'notes': ?instance.notes,
    };