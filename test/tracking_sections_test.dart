import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/enums/transaction_type.dart';
import 'package:nubi/features/budgets/data/models/budget.dart';
import 'package:nubi/features/dashboard/data/models/dashboard_response.dart';
import 'package:nubi/features/month/presentation/month_screen.dart';
import 'package:nubi/features/planning/data/models/monthly_plan.dart';

CategorySpendingItem _spent(String id, double total) => CategorySpendingItem(
      categoryId: id,
      name: id,
      icon: 'tag',
      color: '#7B4DFF',
      total: total,
      percentOfTotal: 0,
      transactionCount: 1,
    );

CategoryTracking _tracked(String id) => CategoryTracking(
      categoryId: id,
      categoryName: id,
      categoryIcon: 'tag',
      categoryColor: '#7B4DFF',
      limitAmount: 100,
      spent: 10,
      remaining: 90,
      usedPercent: 10,
      transactionCount: 1,
      status: 'OK',
      alertThresholdPercent: 80,
    );

MonthlyPlanItem _item(String id, TransactionType type) => MonthlyPlanItem(
      id: 'item-$id',
      categoryId: id,
      categoryName: id,
      categoryIcon: 'tag',
      categoryColor: '#7B4DFF',
      type: type,
      expectedAmount: 100,
    );

CategoryComparison _comparison(String id) => CategoryComparison(
      categoryId: id,
      categoryName: id,
      categoryIcon: 'tag',
      categoryColor: '#7B4DFF',
      expected: 100,
      actual: 80,
      deviation: -20,
      achievementPercent: 80,
    );

void main() {
  group('offPlan', () {
    test('keeps only the categories the plan never gave a line to', () {
      final result = offPlan(
        [_spent('mercado', 300), _spent('taxis', 120)],
        {for (final c in [_tracked('mercado')]) c.categoryId},
      );
      expect(result.map((c) => c.categoryId), ['taxis']);
    });

    test('is empty while the breakdown has not arrived', () {
      expect(offPlan(null, {'mercado'}), isEmpty);
    });

    test('is empty while the planned set is unknown, not "everything"', () {
      // Answering with the whole breakdown here would flag every category the
      // user has as off-plan until the plan lands.
      expect(offPlan([_spent('salario', 4000000)], null), isEmpty);
    });
  });

  group('plannedIncomeLines', () {
    final execution = PlanExecution(
      year: 2026,
      month: 7,
      income: const PlanComparison(expected: 0, actual: 0, deviation: 0),
      expense: const PlanComparison(expected: 0, actual: 0, deviation: 0),
      savings: const PlanComparison(expected: 0, actual: 0, deviation: 0),
      byCategory: [_comparison('salario'), _comparison('mercado')],
    );

    test('picks the income lines and leaves the expense ones out', () {
      final plan = MonthlyPlan(
        id: 'p',
        year: 2026,
        month: 7,
        expectedIncome: 100,
        expectedExpense: 100,
        expectedSavings: 0,
        projectedBalance: 0,
        items: [
          _item('salario', TransactionType.income),
          _item('mercado', TransactionType.expense),
        ],
      );
      expect(plannedIncomeLines(execution, plan).map((c) => c.categoryId),
          ['salario']);
    });

    test('is empty without a plan to classify by', () {
      expect(plannedIncomeLines(execution, null), isEmpty);
    });
  });

  group('plannedIncomeCategories', () {
    test('distinguishes "no plan yet" from "a plan with no income lines"', () {
      expect(plannedIncomeCategories(null), isNull);
      expect(
        plannedIncomeCategories(MonthlyPlan(
          id: 'p',
          year: 2026,
          month: 7,
          expectedIncome: 0,
          expectedExpense: 100,
          expectedSavings: 0,
          projectedBalance: 0,
          items: [_item('mercado', TransactionType.expense)],
        )),
        isEmpty,
      );
    });
  });
}
