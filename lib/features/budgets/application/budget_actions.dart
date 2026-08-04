import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../dashboard/application/dashboard_controller.dart';
import '../data/budgets_api.dart';

class BudgetActions {
  BudgetActions(this._ref);
  final Ref _ref;

  Future<ApiException?> updateThreshold(
    String budgetId,
    String limitId, {
    required String categoryId,
    required num limitAmount,
    required int threshold,
  }) async {
    try {
      await _ref.read(budgetsApiProvider).updateLimit(
            budgetId,
            limitId,
            categoryId: categoryId,
            limitAmount: limitAmount,
            alertThresholdPercent: threshold,
          );
      _ref.invalidate(monthViewProvider);
      _ref.invalidate(dashboardControllerProvider);
      return null;
    } on ApiException catch (e) {
      return e;
    }
  }
}

final budgetActionsProvider = Provider<BudgetActions>((ref) => BudgetActions(ref));