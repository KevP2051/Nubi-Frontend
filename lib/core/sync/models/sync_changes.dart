import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../features/categories/data/models/category.dart';
import '../../../features/transactions/data/models/transaction.dart';

part 'sync_changes.freezed.dart';
part 'sync_changes.g.dart';

@freezed
abstract class SyncChangesResponse with _$SyncChangesResponse {
  const factory SyncChangesResponse({
    String? serverTime,

    String? nextSince,
    @Default(false) bool hasMore,
    @Default(false) bool fullResyncRequired,
    @Default(SyncChanges()) SyncChanges changes,
    @Default(<SyncDeletion>[]) List<SyncDeletion> deletions,
  }) = _SyncChangesResponse;

  factory SyncChangesResponse.fromJson(Map<String, dynamic> json) =>
      _$SyncChangesResponseFromJson(json);
}

@freezed
abstract class SyncChanges with _$SyncChanges {
  const factory SyncChanges({
    @Default(<Category>[]) List<Category> categories,
    @Default(<TransactionResponse>[]) List<TransactionResponse> transactions,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> monthlyPlans,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> budgets,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> savingsGoals,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> contributions,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> recurring,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> occurrences,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> notifications,
    Map<String, dynamic>? preferences,
  }) = _SyncChanges;

  factory SyncChanges.fromJson(Map<String, dynamic> json) =>
      _$SyncChangesFromJson(json);
}

@freezed
abstract class SyncDeletion with _$SyncDeletion {
  const factory SyncDeletion({

    required String entityType,
    required String id,
    String? deletedAt,
  }) = _SyncDeletion;

  factory SyncDeletion.fromJson(Map<String, dynamic> json) =>
      _$SyncDeletionFromJson(json);
}