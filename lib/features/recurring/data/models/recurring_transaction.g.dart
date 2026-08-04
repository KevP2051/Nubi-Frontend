part of 'recurring_transaction.dart';

_RecurringTransaction _$RecurringTransactionFromJson(
  Map<String, dynamic> json,
) => _RecurringTransaction(
  id: json['id'] as String,
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  amount: (json['amount'] as num).toDouble(),
  description: json['description'] as String,
  notes: json['notes'] as String?,
  category: Category.fromJson(json['category'] as Map<String, dynamic>),
  frequency: $enumDecode(_$FrequencyEnumMap, json['frequency']),
  intervalCount: (json['intervalCount'] as num?)?.toInt() ?? 1,
  startDate: json['startDate'] as String,
  endDate: json['endDate'] as String?,
  maxOccurrences: (json['maxOccurrences'] as num?)?.toInt(),
  occurrencesCreated: (json['occurrencesCreated'] as num?)?.toInt() ?? 0,
  nextOccurrenceDate: json['nextOccurrenceDate'] as String?,
  lastGeneratedDate: json['lastGeneratedDate'] as String?,
  autoPost: json['autoPost'] as bool,
  active: json['active'] as bool,
);

Map<String, dynamic> _$RecurringTransactionToJson(
  _RecurringTransaction instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'amount': instance.amount,
  'description': instance.description,
  'notes': ?instance.notes,
  'category': instance.category.toJson(),
  'frequency': _$FrequencyEnumMap[instance.frequency]!,
  'intervalCount': instance.intervalCount,
  'startDate': instance.startDate,
  'endDate': ?instance.endDate,
  'maxOccurrences': ?instance.maxOccurrences,
  'occurrencesCreated': instance.occurrencesCreated,
  'nextOccurrenceDate': ?instance.nextOccurrenceDate,
  'lastGeneratedDate': ?instance.lastGeneratedDate,
  'autoPost': instance.autoPost,
  'active': instance.active,
};

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'INCOME',
  TransactionType.expense: 'EXPENSE',
};

const _$FrequencyEnumMap = {
  Frequency.weekly: 'WEEKLY',
  Frequency.monthly: 'MONTHLY',
  Frequency.quarterly: 'QUARTERLY',
  Frequency.semiannual: 'SEMIANNUAL',
  Frequency.annual: 'ANNUAL',
};

_Occurrence _$OccurrenceFromJson(Map<String, dynamic> json) => _Occurrence(
  id: json['id'] as String,
  recurringTransactionId: json['recurringTransactionId'] as String,
  scheduledDate: json['scheduledDate'] as String,
  status: json['status'] as String,
  transactionId: json['transactionId'] as String?,
  description: json['description'] as String,
  amount: (json['amount'] as num).toDouble(),
);

Map<String, dynamic> _$OccurrenceToJson(_Occurrence instance) =>
    <String, dynamic>{
      'id': instance.id,
      'recurringTransactionId': instance.recurringTransactionId,
      'scheduledDate': instance.scheduledDate,
      'status': instance.status,
      'transactionId': ?instance.transactionId,
      'description': instance.description,
      'amount': instance.amount,
    };