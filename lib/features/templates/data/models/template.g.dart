part of 'template.dart';

_Template _$TemplateFromJson(Map<String, dynamic> json) => _Template(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  icon: json['icon'] as String?,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => TemplateItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TemplateItem>[],
  fixedTotal: (json['fixedTotal'] as num?)?.toDouble() ?? 0,
  itemsRequiringAmount: (json['itemsRequiringAmount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TemplateToJson(_Template instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': ?instance.description,
  'icon': ?instance.icon,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'fixedTotal': instance.fixedTotal,
  'itemsRequiringAmount': instance.itemsRequiringAmount,
};

_TemplateItem _$TemplateItemFromJson(Map<String, dynamic> json) =>
    _TemplateItem(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      categoryIcon: json['categoryIcon'] as String,
      categoryColor: json['categoryColor'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      amount: (json['amount'] as num?)?.toDouble(),
      description: json['description'] as String,
      dayOfMonth: (json['dayOfMonth'] as num?)?.toInt(),
      sortOrder: (json['sortOrder'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TemplateItemToJson(_TemplateItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'categoryIcon': instance.categoryIcon,
      'categoryColor': instance.categoryColor,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'amount': ?instance.amount,
      'description': instance.description,
      'dayOfMonth': ?instance.dayOfMonth,
      'sortOrder': ?instance.sortOrder,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'INCOME',
  TransactionType.expense: 'EXPENSE',
};

_ApplyResult _$ApplyResultFromJson(Map<String, dynamic> json) => _ApplyResult(
  dryRun: json['dryRun'] as bool,
  target: json['target'] as String,
  year: (json['year'] as num).toInt(),
  month: (json['month'] as num).toInt(),
  applied:
      (json['applied'] as List<dynamic>?)
          ?.map((e) => AppliedItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AppliedItem>[],
  skipped:
      (json['skipped'] as List<dynamic>?)
          ?.map((e) => SkippedItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SkippedItem>[],
  totalIncome: (json['totalIncome'] as num?)?.toDouble() ?? 0,
  totalExpense: (json['totalExpense'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$ApplyResultToJson(_ApplyResult instance) =>
    <String, dynamic>{
      'dryRun': instance.dryRun,
      'target': instance.target,
      'year': instance.year,
      'month': instance.month,
      'applied': instance.applied.map((e) => e.toJson()).toList(),
      'skipped': instance.skipped.map((e) => e.toJson()).toList(),
      'totalIncome': instance.totalIncome,
      'totalExpense': instance.totalExpense,
    };

_AppliedItem _$AppliedItemFromJson(Map<String, dynamic> json) => _AppliedItem(
  templateItemId: json['templateItemId'] as String,
  createdId: json['createdId'] as String?,
  categoryId: json['categoryId'] as String,
  categoryName: json['categoryName'] as String,
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  amount: (json['amount'] as num).toDouble(),
  description: json['description'] as String,
  date: json['date'] as String,
);

Map<String, dynamic> _$AppliedItemToJson(_AppliedItem instance) =>
    <String, dynamic>{
      'templateItemId': instance.templateItemId,
      'createdId': ?instance.createdId,
      'categoryId': instance.categoryId,
      'categoryName': instance.categoryName,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'amount': instance.amount,
      'description': instance.description,
      'date': instance.date,
    };

_SkippedItem _$SkippedItemFromJson(Map<String, dynamic> json) => _SkippedItem(
  templateItemId: json['templateItemId'] as String,
  description: json['description'] as String,
  reason: json['reason'] as String,
);

Map<String, dynamic> _$SkippedItemToJson(_SkippedItem instance) =>
    <String, dynamic>{
      'templateItemId': instance.templateItemId,
      'description': instance.description,
      'reason': instance.reason,
    };