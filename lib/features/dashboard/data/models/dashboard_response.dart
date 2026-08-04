import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_response.freezed.dart';
part 'dashboard_response.g.dart';

@freezed
abstract class DashboardResponse with _$DashboardResponse {
  const factory DashboardResponse({
    required String today,
    required String currency,
    required BalanceSummary balance,
    required PeriodSummary month,
    required WeeklySummary week,
    required List<CategorySpendingItem> topExpenseCategories,
    BudgetProgress? budget,
    required List<GoalProgress> savingsGoals,
    required List<UpcomingItem> upcoming,
    required int pendingOccurrences,
    required List<RecentTransaction> recentActivity,
    required int unreadNotifications,
  }) = _DashboardResponse;

  factory DashboardResponse.fromJson(Map<String, dynamic> json) =>
      _$DashboardResponseFromJson(json);
}

@freezed
abstract class BalanceSummary with _$BalanceSummary {
  const factory BalanceSummary({
    required double current,
    required double scheduledFuture,
    required double projected,
  }) = _BalanceSummary;

  factory BalanceSummary.fromJson(Map<String, dynamic> json) =>
      _$BalanceSummaryFromJson(json);
}

@freezed
abstract class Comparison with _$Comparison {
  const factory Comparison({
    required double previousIncome,
    required double previousExpense,
    double? incomeChangePercent,
    double? expenseChangePercent,
  }) = _Comparison;

  factory Comparison.fromJson(Map<String, dynamic> json) =>
      _$ComparisonFromJson(json);
}

@freezed
abstract class PeriodSummary with _$PeriodSummary {
  const factory PeriodSummary({
    required String from,
    required String to,
    required double income,
    required double expense,
    required double net,
    required int transactionCount,
    Comparison? vsPrevious,
  }) = _PeriodSummary;

  factory PeriodSummary.fromJson(Map<String, dynamic> json) =>
      _$PeriodSummaryFromJson(json);
}

@freezed
abstract class WeeklySummary with _$WeeklySummary {
  const factory WeeklySummary({
    required String from,
    required String to,
    required double income,
    required double expense,
    required double net,
    required int transactionCount,
    Comparison? vsPrevious,
  }) = _WeeklySummary;

  factory WeeklySummary.fromJson(Map<String, dynamic> json) =>
      _$WeeklySummaryFromJson(json);
}

@freezed
abstract class CategorySpendingItem with _$CategorySpendingItem {
  const factory CategorySpendingItem({
    required String categoryId,
    required String name,
    required String icon,
    required String color,
    required double total,
    required double percentOfTotal,
    required int transactionCount,
  }) = _CategorySpendingItem;

  factory CategorySpendingItem.fromJson(Map<String, dynamic> json) =>
      _$CategorySpendingItemFromJson(json);
}

@freezed
abstract class BudgetProgress with _$BudgetProgress {

  const factory BudgetProgress({
    double? limitAmount,
    double? spent,
    double? remaining,
    double? usedPercent,
    required String status,
    required int exceededCategories,
  }) = _BudgetProgress;

  const BudgetProgress._();

  bool get hasOverall => limitAmount != null && usedPercent != null;

  factory BudgetProgress.fromJson(Map<String, dynamic> json) =>
      _$BudgetProgressFromJson(json);
}

@freezed
abstract class GoalProgress with _$GoalProgress {
  const factory GoalProgress({
    required String goalId,
    required String name,
    required String icon,
    required String color,
    required double targetAmount,
    required double currentAmount,
    required double progressPercent,
    String? targetDate,
  }) = _GoalProgress;

  factory GoalProgress.fromJson(Map<String, dynamic> json) =>
      _$GoalProgressFromJson(json);
}

@freezed
abstract class UpcomingItem with _$UpcomingItem {
  const factory UpcomingItem({
    required String recurringId,
    required String description,
    required double amount,
    required String categoryName,
    required String categoryIcon,
    required String categoryColor,
    required String nextOccurrenceDate,
    required int daysUntil,
    required bool autoPost,
  }) = _UpcomingItem;

  factory UpcomingItem.fromJson(Map<String, dynamic> json) =>
      _$UpcomingItemFromJson(json);
}

@freezed
abstract class RecentTransaction with _$RecentTransaction {
  const factory RecentTransaction({
    required String id,
    required String description,
    required double amount,
    required String type,
    required String categoryName,
    required String categoryIcon,
    required String categoryColor,
    required String transactionDate,
  }) = _RecentTransaction;

  factory RecentTransaction.fromJson(Map<String, dynamic> json) =>
      _$RecentTransactionFromJson(json);

  const RecentTransaction._();

  bool get isIncome => type == 'INCOME';
}