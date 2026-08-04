part of 'report.dart';

_CategoryBreakdown _$CategoryBreakdownFromJson(Map<String, dynamic> json) =>
    _CategoryBreakdown(
      from: json['from'] as String,
      to: json['to'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      total: (json['total'] as num).toDouble(),
      categories:
          (json['categories'] as List<dynamic>?)
              ?.map((e) => CategorySlice.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CategorySlice>[],
    );

Map<String, dynamic> _$CategoryBreakdownToJson(_CategoryBreakdown instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'total': instance.total,
      'categories': instance.categories.map((e) => e.toJson()).toList(),
    };

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'INCOME',
  TransactionType.expense: 'EXPENSE',
};

_CategorySlice _$CategorySliceFromJson(Map<String, dynamic> json) =>
    _CategorySlice(
      categoryId: json['categoryId'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
      total: (json['total'] as num).toDouble(),
      percent: (json['percent'] as num).toDouble(),
      transactionCount: (json['transactionCount'] as num).toInt(),
      average: (json['average'] as num).toDouble(),
    );

Map<String, dynamic> _$CategorySliceToJson(_CategorySlice instance) =>
    <String, dynamic>{
      'categoryId': instance.categoryId,
      'name': instance.name,
      'icon': instance.icon,
      'color': instance.color,
      'total': instance.total,
      'percent': instance.percent,
      'transactionCount': instance.transactionCount,
      'average': instance.average,
    };

_BalanceEvolution _$BalanceEvolutionFromJson(Map<String, dynamic> json) =>
    _BalanceEvolution(
      from: json['from'] as String,
      to: json['to'] as String,
      granularity: $enumDecode(_$GranularityEnumMap, json['granularity']),
      openingBalance: (json['openingBalance'] as num).toDouble(),
      points:
          (json['points'] as List<dynamic>?)
              ?.map((e) => BalancePoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <BalancePoint>[],
    );

Map<String, dynamic> _$BalanceEvolutionToJson(_BalanceEvolution instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'granularity': _$GranularityEnumMap[instance.granularity]!,
      'openingBalance': instance.openingBalance,
      'points': instance.points.map((e) => e.toJson()).toList(),
    };

const _$GranularityEnumMap = {
  Granularity.day: 'DAY',
  Granularity.week: 'WEEK',
  Granularity.month: 'MONTH',
};

_BalancePoint _$BalancePointFromJson(Map<String, dynamic> json) =>
    _BalancePoint(
      date: json['date'] as String,
      income: (json['income'] as num).toDouble(),
      expense: (json['expense'] as num).toDouble(),
      net: (json['net'] as num).toDouble(),
      balance: (json['balance'] as num).toDouble(),
      transactionCount: (json['transactionCount'] as num).toInt(),
    );

Map<String, dynamic> _$BalancePointToJson(_BalancePoint instance) =>
    <String, dynamic>{
      'date': instance.date,
      'income': instance.income,
      'expense': instance.expense,
      'net': instance.net,
      'balance': instance.balance,
      'transactionCount': instance.transactionCount,
    };

_MonthlyComparison _$MonthlyComparisonFromJson(Map<String, dynamic> json) =>
    _MonthlyComparison(
      months:
          (json['months'] as List<dynamic>?)
              ?.map((e) => MonthSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MonthSummary>[],
      averages: Averages.fromJson(json['averages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MonthlyComparisonToJson(_MonthlyComparison instance) =>
    <String, dynamic>{
      'months': instance.months.map((e) => e.toJson()).toList(),
      'averages': instance.averages.toJson(),
    };

_MonthSummary _$MonthSummaryFromJson(Map<String, dynamic> json) =>
    _MonthSummary(
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      label: json['label'] as String,
      income: (json['income'] as num).toDouble(),
      expense: (json['expense'] as num).toDouble(),
      net: (json['net'] as num).toDouble(),
      transactionCount: (json['transactionCount'] as num).toInt(),
    );

Map<String, dynamic> _$MonthSummaryToJson(_MonthSummary instance) =>
    <String, dynamic>{
      'year': instance.year,
      'month': instance.month,
      'label': instance.label,
      'income': instance.income,
      'expense': instance.expense,
      'net': instance.net,
      'transactionCount': instance.transactionCount,
    };

_Averages _$AveragesFromJson(Map<String, dynamic> json) => _Averages(
  income: (json['income'] as num).toDouble(),
  expense: (json['expense'] as num).toDouble(),
  net: (json['net'] as num).toDouble(),
  savingsRate: (json['savingsRate'] as num?)?.toDouble(),
);

Map<String, dynamic> _$AveragesToJson(_Averages instance) => <String, dynamic>{
  'income': instance.income,
  'expense': instance.expense,
  'net': instance.net,
  'savingsRate': ?instance.savingsRate,
};

_Trend _$TrendFromJson(Map<String, dynamic> json) => _Trend(
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  granularity: $enumDecode(_$GranularityEnumMap, json['granularity']),
  points:
      (json['points'] as List<dynamic>?)
          ?.map((e) => TrendPoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TrendPoint>[],
  average: (json['average'] as num).toDouble(),
  direction: json['direction'] as String,
  changePercent: (json['changePercent'] as num?)?.toDouble(),
);

Map<String, dynamic> _$TrendToJson(_Trend instance) => <String, dynamic>{
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'granularity': _$GranularityEnumMap[instance.granularity]!,
  'points': instance.points.map((e) => e.toJson()).toList(),
  'average': instance.average,
  'direction': instance.direction,
  'changePercent': ?instance.changePercent,
};

_TrendPoint _$TrendPointFromJson(Map<String, dynamic> json) => _TrendPoint(
  date: json['date'] as String,
  label: json['label'] as String,
  amount: (json['amount'] as num).toDouble(),
);

Map<String, dynamic> _$TrendPointToJson(_TrendPoint instance) =>
    <String, dynamic>{
      'date': instance.date,
      'label': instance.label,
      'amount': instance.amount,
    };