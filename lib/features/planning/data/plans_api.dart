import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/documents_repository.dart';
import '../../../core/db/nubi_database.dart';
import '../../../core/enums/transaction_type.dart';
import '../../../core/network/api_client.dart';
import 'models/monthly_plan.dart';
import 'plan_execution_repository.dart';

typedef PlanPeriod = ({int year, int month});

class PlanLineDraft {
  const PlanLineDraft({
    required this.categoryId,
    required this.categoryName,
    required this.categoryIcon,
    required this.categoryColor,
    required this.type,
    required this.expectedAmount,
    this.description,
  });

  final String categoryId;
  final String categoryName;
  final String categoryIcon;
  final String categoryColor;
  final TransactionType type;
  final double expectedAmount;
  final String? description;

  Map<String, dynamic> toJson() => {
        'categoryId': categoryId,
        'expectedAmount': expectedAmount,
        if (description != null && description!.isNotEmpty)
          'description': description,
      };
}

class PlansApi {
  PlansApi(this._client);
  final ApiClient _client;

  static MonthlyPlan _plan(Object? d) =>
      MonthlyPlan.fromJson(d! as Map<String, dynamic>);
  static MonthlyPlanItem _item(Object? d) =>
      MonthlyPlanItem.fromJson(d! as Map<String, dynamic>);

  Future<MonthlyPlan> getByPeriod(int year, int month) =>
      _client.get('/monthly-plans/$year/$month', decoder: _plan);

  Future<PlanExecution> execution(int year, int month) => _client.get(
        '/monthly-plans/$year/$month/execution',
        decoder: (d) => PlanExecution.fromJson(d! as Map<String, dynamic>),
      );

  Future<MonthlyPlan> create({
    required int year,
    required int month,
    num? expectedIncome,
    num? expectedExpense,
    num? expectedSavings,
    List<PlanLineDraft> items = const [],
    String? notes,
  }) =>
      _client.post('/monthly-plans', body: {
        'year': year,
        'month': month,
        'expectedIncome': ?expectedIncome,
        'expectedExpense': ?expectedExpense,
        'expectedSavings': ?expectedSavings,
        if (items.isNotEmpty) 'items': [for (final i in items) i.toJson()],
        if (notes != null && notes.isNotEmpty) 'notes': notes,
      }, decoder: _plan);

  Future<MonthlyPlan> update(
    String id, {
    required num expectedIncome,
    required num expectedExpense,
    required num expectedSavings,
    String? notes,
  }) =>
      _client.put('/monthly-plans/$id', body: {
        'expectedIncome': expectedIncome,
        'expectedExpense': expectedExpense,
        'expectedSavings': expectedSavings,
        if (notes != null && notes.isNotEmpty) 'notes': notes,
      }, decoder: _plan);

  Future<void> delete(String id) => _client.deleteVoid('/monthly-plans/$id');

  Future<MonthlyPlanItem> addItem(
    String planId, {
    required String categoryId,
    required num expectedAmount,
    String? description,
  }) =>
      _client.post('/monthly-plans/$planId/items', body: {
        'categoryId': categoryId,
        'expectedAmount': expectedAmount,
        if (description != null && description.isNotEmpty)
          'description': description,
      }, decoder: _item);

  Future<MonthlyPlanItem> updateItem(
    String planId,
    String itemId, {
    required String categoryId,
    required num expectedAmount,
    String? description,
  }) =>
      _client.put('/monthly-plans/$planId/items/$itemId', body: {
        'categoryId': categoryId,
        'expectedAmount': expectedAmount,
        if (description != null && description.isNotEmpty)
          'description': description,
      }, decoder: _item);

  Future<void> removeItem(String planId, String itemId) =>
      _client.deleteVoid('/monthly-plans/$planId/items/$itemId');
}

final plansApiProvider =
    Provider<PlansApi>((ref) => PlansApi(ref.read(apiClientProvider)));

final planByPeriodProvider =
    StreamProvider.family<MonthlyPlan?, PlanPeriod>((ref, period) => ref
        .read(documentsRepositoryProvider)
        .watchOne(RemoteEntity.monthlyPlan, MonthlyPlan.fromJson,
            groupKey: periodKey(period)));

String periodKey(PlanPeriod period) =>
    '${period.year}-${period.month.toString().padLeft(2, '0')}';

final planExecutionProvider =
    StreamProvider.family<PlanExecution?, PlanPeriod>((ref, period) => ref
        .read(planExecutionRepositoryProvider)
        .watch(period.year, period.month));