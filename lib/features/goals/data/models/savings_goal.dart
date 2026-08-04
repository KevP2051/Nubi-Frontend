import 'package:freezed_annotation/freezed_annotation.dart';

part 'savings_goal.freezed.dart';
part 'savings_goal.g.dart';

@freezed
abstract class SavingsGoal with _$SavingsGoal {
  const factory SavingsGoal({
    required String id,
    required String name,
    String? description,
    required double targetAmount,
    required double currentAmount,
    required double remainingAmount,
    required double progressPercent,
    String? targetDate,
    int? daysRemaining,
    double? requiredMonthlyContribution,
    required String icon,
    required String color,
    required String status,
  }) = _SavingsGoal;

  factory SavingsGoal.fromJson(Map<String, dynamic> json) =>
      _$SavingsGoalFromJson(json);

  const SavingsGoal._();

  bool get isCompleted => status == 'COMPLETED';
  bool get isActive => status == 'ACTIVE';
}

@freezed
abstract class Contribution with _$Contribution {
  const factory Contribution({
    required String id,
    required String goalId,
    required String type,
    required double amount,
    required String contributionDate,
    String? transactionId,
    String? notes,
  }) = _Contribution;

  factory Contribution.fromJson(Map<String, dynamic> json) =>
      _$ContributionFromJson(json);

  const Contribution._();

  bool get isDeposit => type == 'DEPOSIT';
}