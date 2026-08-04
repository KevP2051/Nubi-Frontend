part of 'budget.dart';

_BudgetResponse _$BudgetResponseFromJson(Map<String, dynamic> json) =>
    _BudgetResponse(
      id: json['id'] as String,
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      totalLimit: (json['totalLimit'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
      categoryLimits: (json['categoryLimits'] as List<dynamic>)
          .map((e) => BudgetCategoryLimit.fromJson(e as Map<String, dynamic>))
          .toList(),
      warnings:
          (json['warnings'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$BudgetResponseToJson(_BudgetResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'year': instance.year,
      'month': instance.month,
      'totalLimit': ?instance.totalLimit,
      'notes': ?instance.notes,
      'categoryLimits': instance.categoryLimits.map((e) => e.toJson()).toList(),
      'warnings': instance.warnings,
    };

_BudgetCategoryLimit _$BudgetCategoryLimitFromJson(Map<String, dynamic> json) =>
    _BudgetCategoryLimit(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      categoryIcon: json['categoryIcon'] as String,
      categoryColor: json['categoryColor'] as String,
      limitAmount: (json['limitAmount'] as num).toDouble(),
      alertThresholdPercent: (json['alertThresholdPercent'] as num).toInt(),
    );

Map<String, dynamic> _$BudgetCategoryLimitToJson(
  _BudgetCategoryLimit instance,
) => <String, dynamic>{
  'id': instance.id,
  'categoryId': instance.categoryId,
  'categoryName': instance.categoryName,
  'categoryIcon': instance.categoryIcon,
  'categoryColor': instance.categoryColor,
  'limitAmount': instance.limitAmount,
  'alertThresholdPercent': instance.alertThresholdPercent,
};

_BudgetTracking _$BudgetTrackingFromJson(Map<String, dynamic> json) =>
    _BudgetTracking(
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      daysElapsed: (json['daysElapsed'] as num).toInt(),
      daysInPeriod: (json['daysInPeriod'] as num).toInt(),
      overall: json['overall'] == null
          ? null
          : OverallTracking.fromJson(json['overall'] as Map<String, dynamic>),
      categories: (json['categories'] as List<dynamic>)
          .map((e) => CategoryTracking.fromJson(e as Map<String, dynamic>))
          .toList(),
      unbudgetedSpending: (json['unbudgetedSpending'] as num).toDouble(),
    );

Map<String, dynamic> _$BudgetTrackingToJson(_BudgetTracking instance) =>
    <String, dynamic>{
      'year': instance.year,
      'month': instance.month,
      'daysElapsed': instance.daysElapsed,
      'daysInPeriod': instance.daysInPeriod,
      'overall': ?instance.overall?.toJson(),
      'categories': instance.categories.map((e) => e.toJson()).toList(),
      'unbudgetedSpending': instance.unbudgetedSpending,
    };

_OverallTracking _$OverallTrackingFromJson(Map<String, dynamic> json) =>
    _OverallTracking(
      limitAmount: (json['limitAmount'] as num).toDouble(),
      spent: (json['spent'] as num).toDouble(),
      committed: (json['committed'] as num?)?.toDouble() ?? 0,
      remaining: (json['remaining'] as num).toDouble(),
      usedPercent: (json['usedPercent'] as num).toDouble(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$OverallTrackingToJson(_OverallTracking instance) =>
    <String, dynamic>{
      'limitAmount': instance.limitAmount,
      'spent': instance.spent,
      'committed': instance.committed,
      'remaining': instance.remaining,
      'usedPercent': instance.usedPercent,
      'status': instance.status,
    };

_CategoryTracking _$CategoryTrackingFromJson(Map<String, dynamic> json) =>
    _CategoryTracking(
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      categoryIcon: json['categoryIcon'] as String,
      categoryColor: json['categoryColor'] as String,
      limitAmount: (json['limitAmount'] as num).toDouble(),
      spent: (json['spent'] as num).toDouble(),
      committed: (json['committed'] as num?)?.toDouble() ?? 0,
      remaining: (json['remaining'] as num).toDouble(),
      usedPercent: (json['usedPercent'] as num).toDouble(),
      transactionCount: (json['transactionCount'] as num).toInt(),
      status: json['status'] as String,
      alertThresholdPercent: (json['alertThresholdPercent'] as num).toInt(),
    );

Map<String, dynamic> _$CategoryTrackingToJson(_CategoryTracking instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'categoryIcon': instance.categoryIcon,
      'categoryColor': instance.categoryColor,
      'limitAmount': instance.limitAmount,
      'spent': instance.spent,
      'committed': instance.committed,
      'remaining': instance.remaining,
      'usedPercent': instance.usedPercent,
      'transactionCount': instance.transactionCount,
      'status': instance.status,
      'alertThresholdPercent': instance.alertThresholdPercent,
    };