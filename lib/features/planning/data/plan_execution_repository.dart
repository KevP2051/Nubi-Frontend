import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/documents_repository.dart';
import '../../../core/db/local_aggregates.dart';
import '../../../core/db/nubi_database.dart';
import '../../dashboard/data/dashboard_api.dart';
import 'models/monthly_plan.dart';

class PlanExecutionRepository {
  PlanExecutionRepository({
    required LocalAggregates aggregates,
    required DocumentsRepository documents,
  })  : _aggregates = aggregates,
        _documents = documents;

  final LocalAggregates _aggregates;
  final DocumentsRepository _documents;

  Stream<PlanExecution?> watch(int year, int month) {
    final from = isoDate(DateTime(year, month));
    final to = isoDate(DateTime(year, month + 1, 0));
    final period = '$year-${month.toString().padLeft(2, '0')}';

    return _documents
        .watchOne(RemoteEntity.monthlyPlan, MonthlyPlan.fromJson, groupKey: period)
        .asyncExpand((plan) {
      if (plan == null) return Stream<PlanExecution?>.value(null);

      return _aggregates.totals(from: from, to: to).asyncExpand((totals) =>
          _aggregates
              .totalsByCategory(from: from, to: to, type: 'EXPENSE')
              .asyncExpand((expenseByCategory) => _aggregates
                  .totalsByCategory(from: from, to: to, type: 'INCOME')
                  .map((incomeByCategory) => _compare(
                        plan,
                        totals,
                        {...expenseByCategory, ...incomeByCategory},
                      ))));
    });
  }

  PlanExecution _compare(
    MonthlyPlan plan,
    PeriodTotals totals,
    Map<String, double> actualByCategory,
  ) {

    final actualSavings = totals.net;

    return PlanExecution(
      year: plan.year,
      month: plan.month,
      income: _comparison(plan.expectedIncome, totals.income),
      expense: _comparison(plan.expectedExpense, totals.expense),
      savings: _comparison(plan.expectedSavings, actualSavings),
      byCategory: [
        for (final item in plan.items)
          CategoryComparison(
            categoryId: item.categoryId,
            categoryName: item.categoryName,
            categoryIcon: item.categoryIcon,
            categoryColor: item.categoryColor,
            expected: item.expectedAmount,
            actual: actualByCategory[item.categoryId] ?? 0,
            deviation: (actualByCategory[item.categoryId] ?? 0) - item.expectedAmount,
            achievementPercent: _percent(
                item.expectedAmount, actualByCategory[item.categoryId] ?? 0),
          ),
      ],
    );
  }

  PlanComparison _comparison(double expected, double actual) => PlanComparison(
        expected: expected,
        actual: actual,

        deviation: actual - expected,
        achievementPercent: _percent(expected, actual),
      );

  double? _percent(double expected, double actual) =>
      expected == 0 ? null : (actual / expected) * 100;
}

final planExecutionRepositoryProvider = Provider<PlanExecutionRepository>((ref) =>
    PlanExecutionRepository(
      aggregates: ref.read(localAggregatesProvider),
      documents: ref.read(documentsRepositoryProvider),
    ));