import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:async';

import '../../../core/error/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import 'month_tracking_repository.dart';
import '../../../core/network/api_client.dart';
import 'models/budget.dart';

class BudgetsApi {
  BudgetsApi(this._client);
  final ApiClient _client;

  static BudgetResponse _budget(Object? d) =>
      BudgetResponse.fromJson(d! as Map<String, dynamic>);

  Future<BudgetTracking> tracking(int year, int month) => _client.get(
      '/budgets/$year/$month/tracking',
      decoder: (d) => BudgetTracking.fromJson(d! as Map<String, dynamic>));

  Future<BudgetResponse> syncFromPlan(int year, int month) =>
      _client.post('/budgets/from-plan/$year/$month', decoder: _budget);

  Future<void> updateLimit(String budgetId, String limitId, {required String categoryId, required num limitAmount, int alertThresholdPercent = 80}) =>
      _client.putVoid('/budgets/$budgetId/categories/$limitId',
          body: {'categoryId': categoryId, 'limitAmount': limitAmount, 'alertThresholdPercent': alertThresholdPercent});
}

final budgetsApiProvider =
    Provider<BudgetsApi>((ref) => BudgetsApi(ref.read(apiClientProvider)));

final monthViewProvider =
    StreamProvider.family<BudgetView?, (int, int)>((ref, ym) {
  unawaited(_syncBudgetFromPlan(ref, ym.$1, ym.$2));

  return ref.read(monthTrackingRepositoryProvider).watch(ym.$1, ym.$2);
});

Future<void> _syncBudgetFromPlan(Ref ref, int year, int month) async {
  try {
    await ref.read(budgetsApiProvider).syncFromPlan(year, month);
    await ref.read(syncEngineProvider).run();
  } on ApiException {

  }
}