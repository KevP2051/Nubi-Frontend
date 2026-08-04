import 'package:freezed_annotation/freezed_annotation.dart';

part 'budget.freezed.dart';
part 'budget.g.dart';

@freezed
abstract class BudgetResponse with _$BudgetResponse {
  const factory BudgetResponse({
    required String id,
    required int year,
    required int month,
    double? totalLimit,
    String? notes,
    required List<BudgetCategoryLimit> categoryLimits,
    @Default([]) List<String> warnings,
  }) = _BudgetResponse;

  factory BudgetResponse.fromJson(Map<String, dynamic> json) =>
      _$BudgetResponseFromJson(json);
}

@freezed
abstract class BudgetCategoryLimit with _$BudgetCategoryLimit {
  const factory BudgetCategoryLimit({
    required String id,
    required String categoryId,
    required String categoryName,
    required String categoryIcon,
    required String categoryColor,
    required double limitAmount,
    required int alertThresholdPercent,
  }) = _BudgetCategoryLimit;

  factory BudgetCategoryLimit.fromJson(Map<String, dynamic> json) =>
      _$BudgetCategoryLimitFromJson(json);
}

@freezed
abstract class BudgetTracking with _$BudgetTracking {
  const factory BudgetTracking({
    required int year,
    required int month,
    required int daysElapsed,
    required int daysInPeriod,
    OverallTracking? overall,
    required List<CategoryTracking> categories,
    required double unbudgetedSpending,
  }) = _BudgetTracking;

  factory BudgetTracking.fromJson(Map<String, dynamic> json) =>
      _$BudgetTrackingFromJson(json);
}

@freezed
abstract class OverallTracking with _$OverallTracking {
  const factory OverallTracking({
    required double limitAmount,
    required double spent,

    @Default(0) double committed,
    required double remaining,
    required double usedPercent,
    required String status,
  }) = _OverallTracking;

  factory OverallTracking.fromJson(Map<String, dynamic> json) =>
      _$OverallTrackingFromJson(json);
}

@freezed
abstract class CategoryTracking with _$CategoryTracking {
  const factory CategoryTracking({
    required String categoryId,
    required String categoryName,
    required String categoryIcon,
    required String categoryColor,
    required double limitAmount,
    required double spent,

    @Default(0) double committed,
    required double remaining,
    required double usedPercent,
    required int transactionCount,
    required String status,
    required int alertThresholdPercent,
  }) = _CategoryTracking;

  factory CategoryTracking.fromJson(Map<String, dynamic> json) =>
      _$CategoryTrackingFromJson(json);
}