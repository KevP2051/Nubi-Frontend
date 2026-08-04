import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/documents_repository.dart';
import '../../../core/db/nubi_database.dart';
import '../../../core/network/api_client.dart';
import 'models/savings_goal.dart';

class GoalsApi {
  GoalsApi(this._client);
  final ApiClient _client;

  static SavingsGoal _goal(Object? d) => SavingsGoal.fromJson(d! as Map<String, dynamic>);

  Future<List<SavingsGoal>> list() => _client.get(
        '/savings-goals',
        decoder: (data) => (data! as List)
            .map((e) => SavingsGoal.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Future<SavingsGoal> create({
    required String name,
    String? description,
    required num targetAmount,
    String? targetDate,
    required String icon,
    required String color,
  }) =>
      _client.post('/savings-goals', body: {
        'name': name,
        if (description != null && description.isNotEmpty) 'description': description,
        'targetAmount': targetAmount,
        'targetDate': ?targetDate,
        'icon': icon,
        'color': color,
      }, decoder: _goal);

  Future<SavingsGoal> update(
    String id, {
    required String name,
    String? description,
    required num targetAmount,
    String? targetDate,
    required String icon,
    required String color,
    required String status,
  }) =>
      _client.put('/savings-goals/$id', body: {
        'name': name,
        if (description != null && description.isNotEmpty) 'description': description,
        'targetAmount': targetAmount,
        'targetDate': ?targetDate,
        'icon': icon,
        'color': color,
        'status': status,
      }, decoder: _goal);

  Future<void> delete(String id) => _client.deleteVoid('/savings-goals/$id');

  Future<List<Contribution>> contributions(String goalId) => _client.get(
        '/savings-goals/$goalId/contributions',
        decoder: (data) => (data! as List)
            .map((e) => Contribution.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Future<void> addContribution(
    String goalId, {
    required String type,
    required num amount,
    required String contributionDate,
    required bool createTransaction,
    String? notes,
  }) =>
      _client.postVoid('/savings-goals/$goalId/contributions', body: {
        'type': type,
        'amount': amount,
        'contributionDate': contributionDate,
        'createTransaction': createTransaction,
        if (notes != null && notes.isNotEmpty) 'notes': notes,
      });

  Future<void> deleteContribution(String goalId, String contributionId) =>
      _client.deleteVoid('/savings-goals/$goalId/contributions/$contributionId');
}

final goalsApiProvider = Provider<GoalsApi>((ref) => GoalsApi(ref.read(apiClientProvider)));

final goalsProvider = StreamProvider<List<SavingsGoal>>((ref) => ref
    .read(documentsRepositoryProvider)
    .watchAll(RemoteEntity.savingsGoal, SavingsGoal.fromJson));

final contributionsProvider = StreamProvider.family<List<Contribution>, String>(
    (ref, goalId) => ref.read(documentsRepositoryProvider).watchAll(
        RemoteEntity.contribution, Contribution.fromJson,
        groupKey: goalId));