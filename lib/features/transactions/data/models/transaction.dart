import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/transaction_source.dart';
import '../../../../core/enums/transaction_type.dart';
import '../../../categories/data/models/category.dart';

part 'transaction.freezed.dart';
part 'transaction.g.dart';

@freezed
abstract class TransactionResponse with _$TransactionResponse {
  const factory TransactionResponse({
    required String id,
    required TransactionType type,
    required double amount,
    required String currency,
    required String transactionDate,
    required String description,
    String? notes,
    required Category category,
    required TransactionSource source,
    required String createdAt,
  }) = _TransactionResponse;

  factory TransactionResponse.fromJson(Map<String, dynamic> json) =>
      _$TransactionResponseFromJson(json);

  const TransactionResponse._();

  bool get isIncome => type == TransactionType.income;
}