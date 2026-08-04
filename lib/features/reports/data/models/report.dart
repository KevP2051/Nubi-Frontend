import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/granularity.dart';
import '../../../../core/enums/transaction_type.dart';

part 'report.freezed.dart';
part 'report.g.dart';

@freezed
abstract class CategoryBreakdown with _$CategoryBreakdown {
  const factory CategoryBreakdown({
    required String from,
    required String to,
    required TransactionType type,
    required double total,
    @Default(<CategorySlice>[]) List<CategorySlice> categories,
  }) = _CategoryBreakdown;

  factory CategoryBreakdown.fromJson(Map<String, dynamic> json) =>
      _$CategoryBreakdownFromJson(json);
}

@freezed
abstract class CategorySlice with _$CategorySlice {
  const factory CategorySlice({
    required String categoryId,
    required String name,
    required String icon,
    required String color,
    required double total,

    required double percent,
    required int transactionCount,

    required double average,
  }) = _CategorySlice;

  factory CategorySlice.fromJson(Map<String, dynamic> json) =>
      _$CategorySliceFromJson(json);
}

@freezed
abstract class BalanceEvolution with _$BalanceEvolution {
  const factory BalanceEvolution({
    required String from,
    required String to,
    required Granularity granularity,
    required double openingBalance,
    @Default(<BalancePoint>[]) List<BalancePoint> points,
  }) = _BalanceEvolution;

  factory BalanceEvolution.fromJson(Map<String, dynamic> json) =>
      _$BalanceEvolutionFromJson(json);
}

@freezed
abstract class BalancePoint with _$BalancePoint {
  const factory BalancePoint({

    required String date,
    required double income,
    required double expense,
    required double net,

    required double balance,
    required int transactionCount,
  }) = _BalancePoint;

  factory BalancePoint.fromJson(Map<String, dynamic> json) =>
      _$BalancePointFromJson(json);
}

@freezed
abstract class MonthlyComparison with _$MonthlyComparison {
  const factory MonthlyComparison({
    @Default(<MonthSummary>[]) List<MonthSummary> months,
    required Averages averages,
  }) = _MonthlyComparison;

  factory MonthlyComparison.fromJson(Map<String, dynamic> json) =>
      _$MonthlyComparisonFromJson(json);
}

@freezed
abstract class MonthSummary with _$MonthSummary {
  const factory MonthSummary({
    required int year,
    required int month,

    required String label,
    required double income,
    required double expense,
    required double net,
    required int transactionCount,
  }) = _MonthSummary;

  factory MonthSummary.fromJson(Map<String, dynamic> json) =>
      _$MonthSummaryFromJson(json);
}

@freezed
abstract class Averages with _$Averages {
  const factory Averages({
    required double income,
    required double expense,
    required double net,

    double? savingsRate,
  }) = _Averages;

  factory Averages.fromJson(Map<String, dynamic> json) =>
      _$AveragesFromJson(json);
}

@freezed
abstract class Trend with _$Trend {
  const factory Trend({
    required TransactionType type,
    required Granularity granularity,
    @Default(<TrendPoint>[]) List<TrendPoint> points,
    required double average,
    required String direction,
    double? changePercent,
  }) = _Trend;

  factory Trend.fromJson(Map<String, dynamic> json) => _$TrendFromJson(json);

  const Trend._();

  bool get isRising => direction == 'RISING';
  bool get isFalling => direction == 'FALLING';
}

@freezed
abstract class TrendPoint with _$TrendPoint {
  const factory TrendPoint({
    required String date,
    required String label,
    required double amount,
  }) = _TrendPoint;

  factory TrendPoint.fromJson(Map<String, dynamic> json) =>
      _$TrendPointFromJson(json);
}