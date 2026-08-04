part of 'monthly_plan.dart';

_MonthlyPlan _$MonthlyPlanFromJson(Map<String, dynamic> json) => _MonthlyPlan(
  id: json['id'] as String,
  year: (json['year'] as num).toInt(),
  month: (json['month'] as num).toInt(),
  expectedIncome: (json['expectedIncome'] as num).toDouble(),
  expectedExpense: (json['expectedExpense'] as num).toDouble(),
  expectedSavings: (json['expectedSavings'] as num).toDouble(),
  projectedBalance: (json['projectedBalance'] as num).toDouble(),
  notes: json['notes'] as String?,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => MonthlyPlanItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MonthlyPlanItem>[],
  warnings:
      (json['warnings'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$MonthlyPlanToJson(_MonthlyPlan instance) =>
    <String, dynamic>{
      'id': instance.id,
      'year': instance.year,
      'month': instance.month,
      'expectedIncome': instance.expectedIncome,
      'expectedExpense': instance.expectedExpense,
      'expectedSavings': instance.expectedSavings,
      'projectedBalance': instance.projectedBalance,
      'notes': ?instance.notes,
      'updatedAt': ?instance.updatedAt?.toIso8601String(),
      'items': instance.items.map((e) => e.toJson()).toList(),
      'warnings': instance.warnings,
    };

_MonthlyPlanItem _$MonthlyPlanItemFromJson(Map<String, dynamic> json) =>
    _MonthlyPlanItem(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      categoryIcon: json['categoryIcon'] as String,
      categoryColor: json['categoryColor'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      expectedAmount: (json['expectedAmount'] as num).toDouble(),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$MonthlyPlanItemToJson(_MonthlyPlanItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'categoryIcon': instance.categoryIcon,
      'categoryColor': instance.categoryColor,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'expectedAmount': instance.expectedAmount,
      'description': ?instance.description,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'INCOME',
  TransactionType.expense: 'EXPENSE',
};

_PlanExecution _$PlanExecutionFromJson(Map<String, dynamic> json) =>
    _PlanExecution(
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      income: PlanComparison.fromJson(json['income'] as Map<String, dynamic>),
      expense: PlanComparison.fromJson(json['expense'] as Map<String, dynamic>),
      savings: PlanComparison.fromJson(json['savings'] as Map<String, dynamic>),
      byCategory:
          (json['byCategory'] as List<dynamic>?)
              ?.map(
                (e) => CategoryComparison.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <CategoryComparison>[],
    );

Map<String, dynamic> _$PlanExecutionToJson(_PlanExecution instance) =>
    <String, dynamic>{
      'year': instance.year,
      'month': instance.month,
      'income': instance.income.toJson(),
      'expense': instance.expense.toJson(),
      'savings': instance.savings.toJson(),
      'byCategory': instance.byCategory.map((e) => e.toJson()).toList(),
    };

_PlanComparison _$PlanComparisonFromJson(Map<String, dynamic> json) =>
    _PlanComparison(
      expected: (json['expected'] as num).toDouble(),
      actual: (json['actual'] as num).toDouble(),
      deviation: (json['deviation'] as num).toDouble(),
      achievementPercent: (json['achievementPercent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$PlanComparisonToJson(_PlanComparison instance) =>
    <String, dynamic>{
      'expected': instance.expected,
      'actual': instance.actual,
      'deviation': instance.deviation,
      'achievementPercent': ?instance.achievementPercent,
    };

_CategoryComparison _$CategoryComparisonFromJson(Map<String, dynamic> json) =>
    _CategoryComparison(
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      categoryIcon: json['categoryIcon'] as String,
      categoryColor: json['categoryColor'] as String,
      expected: (json['expected'] as num).toDouble(),
      actual: (json['actual'] as num).toDouble(),
      deviation: (json['deviation'] as num).toDouble(),
      achievementPercent: (json['achievementPercent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CategoryComparisonToJson(_CategoryComparison instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'categoryIcon': instance.categoryIcon,
      'categoryColor': instance.categoryColor,
      'expected': instance.expected,
      'actual': instance.actual,
      'deviation': instance.deviation,
      'achievementPercent': ?instance.achievementPercent,
    };