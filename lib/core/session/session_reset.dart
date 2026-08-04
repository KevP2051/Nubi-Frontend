import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/budgets/data/budgets_api.dart';
import '../../features/categories/data/categories_api.dart';
import '../../features/dashboard/application/dashboard_controller.dart';
import '../../features/dashboard/data/dashboard_api.dart';
import '../../features/goals/data/goals_api.dart';
import '../../features/notifications/data/notifications_api.dart';
import '../../features/planning/data/plans_api.dart';
import '../../features/recurring/data/recurring_api.dart';
import '../../features/reports/data/reports_api.dart';
import '../../features/templates/data/templates_api.dart';
import '../../features/transactions/application/transaction_list_controller.dart';
import '../../features/transactions/data/transactions_repository.dart';
import '../../features/user/data/user_api.dart';
import '../db/nubi_database.dart';
import '../logging/app_logger.dart';

void resetUserScopedState(Ref ref) {

  ref.invalidate(currentUserProvider);
  ref.invalidate(userPreferencesProvider);

  ref.invalidate(dashboardControllerProvider);
  ref.invalidate(monthSpendingByCategoryProvider);

  ref.invalidate(planByPeriodProvider);
  ref.invalidate(planExecutionProvider);
  ref.invalidate(monthViewProvider);

  ref.invalidate(transactionListControllerProvider);
  ref.invalidate(transactionSummaryProvider);
  ref.invalidate(categoriesProvider);
  ref.invalidate(allCategoriesProvider);

  ref.invalidate(goalsProvider);
  ref.invalidate(contributionsProvider);
  ref.invalidate(recurringRulesProvider);
  ref.invalidate(recurringRuleProvider);
  ref.invalidate(pendingOccurrencesProvider);
  ref.invalidate(ruleOccurrencesProvider);
  ref.invalidate(templatesProvider);
  ref.invalidate(templateProvider);
  ref.invalidate(notificationsProvider);
  ref.invalidate(unreadCountProvider);
  ref.invalidate(notificationPreferencesProvider);

  ref.invalidate(expensesByCategoryProvider);
  ref.invalidate(incomeByCategoryProvider);
  ref.invalidate(balanceEvolutionProvider);
  ref.invalidate(monthlyComparisonProvider);
  ref.invalidate(trendProvider);

  final log = ref.read(appLoggerProvider);
  ref.read(nubiDatabaseProvider).wipe().onError((error, stack) {
    log.error('No se pudo borrar la base local al cambiar de sesión', error, stack);
  });
}