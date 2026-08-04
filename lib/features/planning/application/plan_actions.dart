import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import '../../budgets/data/budgets_api.dart';
import '../data/plans_api.dart';

class PlanActions {
  PlanActions(this._ref);
  final Ref _ref;

  PlansApi get _api => _ref.read(plansApiProvider);

  Future<ApiException?> create({
    required int year,
    required int month,
    num? expectedIncome,
    num? expectedExpense,
    num? expectedSavings,
    List<PlanLineDraft> items = const [],
    String? notes,
  }) =>
      _run(
        () => _api.create(
          year: year,
          month: month,
          expectedIncome: expectedIncome,
          expectedExpense: expectedExpense,
          expectedSavings: expectedSavings,
          items: items,
          notes: notes,
        ),
        period: (year: year, month: month),
      );

  Future<ApiException?> update(
    String id, {
    required int year,
    required int month,
    required num expectedIncome,
    required num expectedExpense,
    required num expectedSavings,
    String? notes,
  }) =>
      _run(
        () => _api.update(
          id,
          expectedIncome: expectedIncome,
          expectedExpense: expectedExpense,
          expectedSavings: expectedSavings,
          notes: notes,
        ),
        period: (year: year, month: month),
      );

  Future<ApiException?> delete(String id, {required PlanPeriod period}) =>
      _run(() => _api.delete(id), period: period);

  Future<ApiException?> addItem(
    String planId, {
    required PlanPeriod period,
    required String categoryId,
    required num expectedAmount,
    String? description,
  }) =>
      _run(
        () => _api.addItem(planId,
            categoryId: categoryId,
            expectedAmount: expectedAmount,
            description: description),
        period: period,
      );

  Future<ApiException?> updateItem(
    String planId,
    String itemId, {
    required PlanPeriod period,
    required String categoryId,
    required num expectedAmount,
    String? description,
  }) =>
      _run(
        () => _api.updateItem(planId, itemId,
            categoryId: categoryId,
            expectedAmount: expectedAmount,
            description: description),
        period: period,
      );

  Future<ApiException?> removeItem(
    String planId,
    String itemId, {
    required PlanPeriod period,
  }) =>
      _run(() => _api.removeItem(planId, itemId), period: period);

  Future<ApiException?> _run(
    Future<void> Function() action, {
    required PlanPeriod period,
  }) async {
    try {
      await action();

      await _ref.read(syncEngineProvider).run();

      _ref.invalidate(planExecutionProvider(period));

      _ref.invalidate(monthViewProvider);
      return null;
    } on ApiException catch (e) {
      return e;
    }
  }
}

final planActionsProvider = Provider<PlanActions>((ref) => PlanActions(ref));