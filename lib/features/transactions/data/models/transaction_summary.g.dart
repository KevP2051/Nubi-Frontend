part of 'transaction_summary.dart';

_TransactionSummary _$TransactionSummaryFromJson(Map<String, dynamic> json) =>
    _TransactionSummary(
      from: json['from'] as String?,
      to: json['to'] as String?,
      totalIncome: (json['totalIncome'] as num).toDouble(),
      totalExpense: (json['totalExpense'] as num).toDouble(),
      net: (json['net'] as num).toDouble(),
      transactionCount: (json['transactionCount'] as num).toInt(),
    );

Map<String, dynamic> _$TransactionSummaryToJson(_TransactionSummary instance) =>
    <String, dynamic>{
      'from': ?instance.from,
      'to': ?instance.to,
      'totalIncome': instance.totalIncome,
      'totalExpense': instance.totalExpense,
      'net': instance.net,
      'transactionCount': instance.transactionCount,
    };