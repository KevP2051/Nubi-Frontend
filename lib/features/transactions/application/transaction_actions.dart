import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import '../../budgets/data/budgets_api.dart';
import '../../categories/data/models/category.dart';
import '../../dashboard/application/dashboard_controller.dart';
import '../../dashboard/data/dashboard_api.dart';
import '../../planning/data/plans_api.dart';
import '../data/transactions_repository.dart';

class TransactionActions {
  TransactionActions(this._ref);
  final Ref _ref;

  TransactionsRepository get _repo => _ref.read(transactionsRepositoryProvider);

  Future<ApiException?> create({
    required Category category,
    required num amount,
    required String transactionDate,
    required String description,
    String? notes,
  }) =>
      _run(() => _repo.create(
            category: category,
            amount: amount,
            transactionDate: transactionDate,
            description: description,
            notes: notes,
          ));

  Future<ApiException?> update(
    String id, {
    required Category category,
    required num amount,
    required String transactionDate,
    required String description,
    String? notes,
  }) =>
      _run(() => _repo.update(
            id,
            category: category,
            amount: amount,
            transactionDate: transactionDate,
            description: description,
            notes: notes,
          ));

  Future<ApiException?> delete(String id) => _run(() => _repo.delete(id));

  Future<ApiException?> _run(Future<void> Function() action) async {
    try {
      await action();
    } on ApiException catch (e) {
      return e;
    }

    _ref.invalidate(dashboardControllerProvider);
    _ref.invalidate(monthViewProvider);
    _ref.invalidate(planExecutionProvider);
    _ref.invalidate(monthSpendingByCategoryProvider);

    unawaited(_ref.read(syncEngineProvider).run());
    return null;
  }
}

final transactionActionsProvider =
    Provider<TransactionActions>((ref) => TransactionActions(ref));