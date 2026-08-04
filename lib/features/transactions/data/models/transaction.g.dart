part of 'transaction.dart';

_TransactionResponse _$TransactionResponseFromJson(Map<String, dynamic> json) =>
    _TransactionResponse(
      id: json['id'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      amount: (json['amount'] as num).toDouble(),
      currency: json['currency'] as String,
      transactionDate: json['transactionDate'] as String,
      description: json['description'] as String,
      notes: json['notes'] as String?,
      category: Category.fromJson(json['category'] as Map<String, dynamic>),
      source: $enumDecode(_$TransactionSourceEnumMap, json['source']),
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$TransactionResponseToJson(
  _TransactionResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'amount': instance.amount,
  'currency': instance.currency,
  'transactionDate': instance.transactionDate,
  'description': instance.description,
  'notes': ?instance.notes,
  'category': instance.category.toJson(),
  'source': _$TransactionSourceEnumMap[instance.source]!,
  'createdAt': instance.createdAt,
};

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'INCOME',
  TransactionType.expense: 'EXPENSE',
};

const _$TransactionSourceEnumMap = {
  TransactionSource.manual: 'MANUAL',
  TransactionSource.recurring: 'RECURRING',
  TransactionSource.template: 'TEMPLATE',
  TransactionSource.import: 'IMPORT',
  TransactionSource.ai: 'AI',
};