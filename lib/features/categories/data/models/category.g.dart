part of 'category.dart';

_Category _$CategoryFromJson(Map<String, dynamic> json) => _Category(
  id: json['id'] as String,
  name: json['name'] as String,
  icon: json['icon'] as String,
  color: json['color'] as String,
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  systemKey: json['systemKey'] as String?,
  sortOrder: (json['sortOrder'] as num?)?.toInt(),
  archivedAt: json['archivedAt'] as String?,
);

Map<String, dynamic> _$CategoryToJson(_Category instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'icon': instance.icon,
  'color': instance.color,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'systemKey': ?instance.systemKey,
  'sortOrder': ?instance.sortOrder,
  'archivedAt': ?instance.archivedAt,
};

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'INCOME',
  TransactionType.expense: 'EXPENSE',
};