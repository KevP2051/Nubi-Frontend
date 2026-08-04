part of 'sync_changes.dart';

_SyncChangesResponse _$SyncChangesResponseFromJson(Map<String, dynamic> json) =>
    _SyncChangesResponse(
      serverTime: json['serverTime'] as String?,
      nextSince: json['nextSince'] as String?,
      hasMore: json['hasMore'] as bool? ?? false,
      fullResyncRequired: json['fullResyncRequired'] as bool? ?? false,
      changes: json['changes'] == null
          ? const SyncChanges()
          : SyncChanges.fromJson(json['changes'] as Map<String, dynamic>),
      deletions:
          (json['deletions'] as List<dynamic>?)
              ?.map((e) => SyncDeletion.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SyncDeletion>[],
    );

Map<String, dynamic> _$SyncChangesResponseToJson(
  _SyncChangesResponse instance,
) => <String, dynamic>{
  'serverTime': ?instance.serverTime,
  'nextSince': ?instance.nextSince,
  'hasMore': instance.hasMore,
  'fullResyncRequired': instance.fullResyncRequired,
  'changes': instance.changes.toJson(),
  'deletions': instance.deletions.map((e) => e.toJson()).toList(),
};

_SyncChanges _$SyncChangesFromJson(Map<String, dynamic> json) => _SyncChanges(
  categories:
      (json['categories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Category>[],
  transactions:
      (json['transactions'] as List<dynamic>?)
          ?.map((e) => TransactionResponse.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TransactionResponse>[],
  monthlyPlans:
      (json['monthlyPlans'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <Map<String, dynamic>>[],
  budgets:
      (json['budgets'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <Map<String, dynamic>>[],
  savingsGoals:
      (json['savingsGoals'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <Map<String, dynamic>>[],
  contributions:
      (json['contributions'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <Map<String, dynamic>>[],
  recurring:
      (json['recurring'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <Map<String, dynamic>>[],
  occurrences:
      (json['occurrences'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <Map<String, dynamic>>[],
  notifications:
      (json['notifications'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const <Map<String, dynamic>>[],
  preferences: json['preferences'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$SyncChangesToJson(_SyncChanges instance) =>
    <String, dynamic>{
      'categories': instance.categories.map((e) => e.toJson()).toList(),
      'transactions': instance.transactions.map((e) => e.toJson()).toList(),
      'monthlyPlans': instance.monthlyPlans,
      'budgets': instance.budgets,
      'savingsGoals': instance.savingsGoals,
      'contributions': instance.contributions,
      'recurring': instance.recurring,
      'occurrences': instance.occurrences,
      'notifications': instance.notifications,
      'preferences': ?instance.preferences,
    };

_SyncDeletion _$SyncDeletionFromJson(Map<String, dynamic> json) =>
    _SyncDeletion(
      entityType: json['entityType'] as String,
      id: json['id'] as String,
      deletedAt: json['deletedAt'] as String?,
    );

Map<String, dynamic> _$SyncDeletionToJson(_SyncDeletion instance) =>
    <String, dynamic>{
      'entityType': instance.entityType,
      'id': instance.id,
      'deletedAt': ?instance.deletedAt,
    };