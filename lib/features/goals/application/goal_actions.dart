import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import '../../dashboard/application/dashboard_controller.dart';
import '../data/goals_api.dart';

class GoalActions {
  GoalActions(this._ref);
  final Ref _ref;

  GoalsApi get _api => _ref.read(goalsApiProvider);

  Future<ApiException?> create({
    required String name,
    String? description,
    required num targetAmount,
    String? targetDate,
    required String icon,
    required String color,
  }) =>
      _run(() => _api.create(name: name, description: description, targetAmount: targetAmount, targetDate: targetDate, icon: icon, color: color));

  Future<ApiException?> update(
    String id, {
    required String name,
    String? description,
    required num targetAmount,
    String? targetDate,
    required String icon,
    required String color,
    required String status,
  }) =>
      _run(() => _api.update(id, name: name, description: description, targetAmount: targetAmount, targetDate: targetDate, icon: icon, color: color, status: status));

  Future<ApiException?> delete(String id) => _run(() => _api.delete(id));

  Future<ApiException?> addContribution(
    String goalId, {
    required String type,
    required num amount,
    required String contributionDate,
    required bool createTransaction,
    String? notes,
  }) =>
      _run(() => _api.addContribution(goalId, type: type, amount: amount, contributionDate: contributionDate, createTransaction: createTransaction, notes: notes), goalId: goalId);

  Future<ApiException?> deleteContribution(String goalId, String contributionId) =>
      _run(() => _api.deleteContribution(goalId, contributionId), goalId: goalId);

  Future<ApiException?> _run(Future<void> Function() action, {String? goalId}) async {
    try {
      await action();

      await _ref.read(syncEngineProvider).run();
      _ref.invalidate(dashboardControllerProvider);
      return null;
    } on ApiException catch (e) {
      return e;
    }
  }
}

final goalActionsProvider = Provider<GoalActions>((ref) => GoalActions(ref));