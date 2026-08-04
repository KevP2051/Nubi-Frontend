import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/enums/frequency.dart';
import '../../../core/db/documents_repository.dart';
import '../../../core/db/nubi_database.dart';
import '../../../core/network/api_client.dart';
import 'models/recurring_transaction.dart';

class RecurringApi {
  RecurringApi(this._client);
  final ApiClient _client;

  static const _base = '/recurring-transactions';

  static RecurringTransaction _rule(Object? d) =>
      RecurringTransaction.fromJson(d! as Map<String, dynamic>);
  static Occurrence _occ(Object? d) =>
      Occurrence.fromJson(d! as Map<String, dynamic>);

  static List<RecurringTransaction> _rules(Object? data) => (data! as List)
      .map((e) => RecurringTransaction.fromJson(e as Map<String, dynamic>))
      .toList();

  static List<Occurrence> _occs(Object? data) => (data! as List)
      .map((e) => Occurrence.fromJson(e as Map<String, dynamic>))
      .toList();

  Future<List<RecurringTransaction>> list({
    bool? active,
    Frequency? frequency,
  }) =>
      _client.get(
        _base,
        query: {
          'active': ?active,

          'frequency': ?frequency?.wireName,
        },
        decoder: _rules,
      );

  Future<List<Occurrence>> pendingOccurrences() =>
      _client.get('$_base/occurrences/pending', decoder: _occs);

  Future<RecurringTransaction> get(String id) =>
      _client.get('$_base/$id', decoder: _rule);

  Future<RecurringTransaction> create({
    required String categoryId,
    required num amount,
    required String description,
    String? notes,
    required Frequency frequency,
    int intervalCount = 1,
    required String startDate,
    String? endDate,
    int? maxOccurrences,
    bool autoPost = false,
  }) =>
      _client.post(_base, body: {
        'categoryId': categoryId,
        'amount': amount,
        'description': description,
        if (notes != null && notes.isNotEmpty) 'notes': notes,
        'frequency': frequency.wireName,
        'intervalCount': intervalCount,
        'startDate': startDate,
        'endDate': ?endDate,
        'maxOccurrences': ?maxOccurrences,
        'autoPost': autoPost,
      }, decoder: _rule);

  Future<RecurringTransaction> update(
    String id, {
    required String categoryId,
    required num amount,
    required String description,
    String? notes,
    required Frequency frequency,
    int intervalCount = 1,
    String? endDate,
    int? maxOccurrences,
    required bool autoPost,
  }) =>
      _client.put('$_base/$id', body: {
        'categoryId': categoryId,
        'amount': amount,
        'description': description,
        if (notes != null && notes.isNotEmpty) 'notes': notes,
        'frequency': frequency.wireName,
        'intervalCount': intervalCount,
        'endDate': ?endDate,
        'maxOccurrences': ?maxOccurrences,
        'autoPost': autoPost,
      }, decoder: _rule);

  Future<RecurringTransaction> setActive(String id, bool active) =>
      _client.patch('$_base/$id/status',
          body: {'active': active}, decoder: _rule);

  Future<void> delete(String id) => _client.deleteVoid('$_base/$id');

  Future<List<Occurrence>> occurrences(String id, {String? status}) =>
      _client.get('$_base/$id/occurrences',
          query: {'status': ?status}, decoder: _occs);

  Future<Occurrence> confirm(String occurrenceId) =>
      _client.post('$_base/occurrences/$occurrenceId/confirm', decoder: _occ);

  Future<Occurrence> skip(String occurrenceId) =>
      _client.post('$_base/occurrences/$occurrenceId/skip', decoder: _occ);
}

final recurringApiProvider =
    Provider<RecurringApi>((ref) => RecurringApi(ref.read(apiClientProvider)));

final recurringRulesProvider = StreamProvider<List<RecurringTransaction>>((ref) =>
    ref.read(documentsRepositoryProvider).watchAll(
        RemoteEntity.recurring, RecurringTransaction.fromJson,
        descending: false));

final recurringRuleProvider =
    StreamProvider.family<RecurringTransaction?, String>((ref, id) => ref
        .read(documentsRepositoryProvider)
        .watchOne(RemoteEntity.recurring, RecurringTransaction.fromJson, id: id));

final pendingOccurrencesProvider = StreamProvider<List<Occurrence>>((ref) => ref
    .read(documentsRepositoryProvider)
    .watchAll(RemoteEntity.occurrence, Occurrence.fromJson, descending: false)
    .map((all) => all.where((o) => o.isPending).toList()));

final ruleOccurrencesProvider = StreamProvider.family<List<Occurrence>, String>(
    (ref, id) => ref.read(documentsRepositoryProvider).watchAll(
        RemoteEntity.occurrence, Occurrence.fromJson,
        groupKey: id, descending: false));