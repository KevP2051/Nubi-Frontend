import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/frequency.dart';
import '../../../../core/enums/transaction_type.dart';
import '../../../categories/data/models/category.dart';

part 'recurring_transaction.freezed.dart';
part 'recurring_transaction.g.dart';

@freezed
abstract class RecurringTransaction with _$RecurringTransaction {
  const factory RecurringTransaction({
    required String id,
    required TransactionType type,
    required double amount,
    required String description,
    String? notes,
    required Category category,
    required Frequency frequency,
    @Default(1) int intervalCount,
    required String startDate,
    String? endDate,
    int? maxOccurrences,
    @Default(0) int occurrencesCreated,
    String? nextOccurrenceDate,
    String? lastGeneratedDate,

    required bool autoPost,
    required bool active,
  }) = _RecurringTransaction;

  factory RecurringTransaction.fromJson(Map<String, dynamic> json) =>
      _$RecurringTransactionFromJson(json);

  const RecurringTransaction._();

  bool get isIncome => type == TransactionType.income;

  String get cadence => frequency.describe(intervalCount);
}

@freezed
abstract class Occurrence with _$Occurrence {
  const factory Occurrence({
    required String id,
    required String recurringTransactionId,
    required String scheduledDate,
    required String status,

    String? transactionId,
    required String description,
    required double amount,
  }) = _Occurrence;

  factory Occurrence.fromJson(Map<String, dynamic> json) =>
      _$OccurrenceFromJson(json);

  const Occurrence._();

  bool get isPending => status == 'PENDING';
  bool get isConfirmed => status == 'CONFIRMED';
  bool get isSkipped => status == 'SKIPPED';
}