import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/transaction_type.dart';

part 'monthly_plan.freezed.dart';
part 'monthly_plan.g.dart';

@freezed
abstract class MonthlyPlan with _$MonthlyPlan {
  const factory MonthlyPlan({
    required String id,
    required int year,
    required int month,
    required double expectedIncome,
    required double expectedExpense,
    required double expectedSavings,
    required double projectedBalance,
    String? notes,

    DateTime? updatedAt,
    @Default(<MonthlyPlanItem>[]) List<MonthlyPlanItem> items,
    @Default(<String>[]) List<String> warnings,
  }) = _MonthlyPlan;

  factory MonthlyPlan.fromJson(Map<String, dynamic> json) =>
      _$MonthlyPlanFromJson(json);

  const MonthlyPlan._();

  String get periodIso =>
      '$year-${month.toString().padLeft(2, '0')}-01';

  double plannedItems(TransactionType type) => items
      .where((i) => i.type == type)
      .fold(0.0, (sum, i) => sum + i.expectedAmount);
}

@freezed
abstract class MonthlyPlanItem with _$MonthlyPlanItem {
  const factory MonthlyPlanItem({
    required String id,
    required String categoryId,
    required String categoryName,
    required String categoryIcon,
    required String categoryColor,
    required TransactionType type,
    required double expectedAmount,
    String? description,
  }) = _MonthlyPlanItem;

  factory MonthlyPlanItem.fromJson(Map<String, dynamic> json) =>
      _$MonthlyPlanItemFromJson(json);
}

@freezed
abstract class PlanExecution with _$PlanExecution {
  const factory PlanExecution({
    required int year,
    required int month,
    required PlanComparison income,
    required PlanComparison expense,
    required PlanComparison savings,
    @Default(<CategoryComparison>[]) List<CategoryComparison> byCategory,
  }) = _PlanExecution;

  factory PlanExecution.fromJson(Map<String, dynamic> json) =>
      _$PlanExecutionFromJson(json);
}

@freezed
abstract class PlanComparison with _$PlanComparison {
  const factory PlanComparison({
    required double expected,
    required double actual,
    required double deviation,

    double? achievementPercent,
  }) = _PlanComparison;

  factory PlanComparison.fromJson(Map<String, dynamic> json) =>
      _$PlanComparisonFromJson(json);
}

@freezed
abstract class CategoryComparison with _$CategoryComparison {
  const factory CategoryComparison({
    required String categoryId,
    required String categoryName,
    required String categoryIcon,
    required String categoryColor,
    required double expected,
    required double actual,
    required double deviation,
    double? achievementPercent,
  }) = _CategoryComparison;

  factory CategoryComparison.fromJson(Map<String, dynamic> json) =>
      _$CategoryComparisonFromJson(json);
}