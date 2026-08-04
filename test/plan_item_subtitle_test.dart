import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/enums/transaction_type.dart';
import 'package:nubi/features/month/presentation/month_screen.dart';
import 'package:nubi/features/planning/data/models/monthly_plan.dart';

MonthlyPlan _plan({double expense = 2000000, double income = 3000000}) =>
    MonthlyPlan(
      id: 'p1',
      year: 2026,
      month: 7,
      expectedIncome: income,
      expectedExpense: expense,
      expectedSavings: 0,
      projectedBalance: 0,
    );

MonthlyPlanItem _item({
  double amount = 500000,
  String? description,
  TransactionType type = TransactionType.expense,
}) =>
    MonthlyPlanItem(
      id: 'i1',
      categoryId: 'c1',
      categoryName: 'Arriendo',
      categoryIcon: 'house',
      categoryColor: '#7B4DFF',
      type: type,
      expectedAmount: amount,
      description: description,
    );

void main() {
  test('shows the share of the month the cap takes', () {
    expect(planItemSubtitle(_item(), _plan()), '25% del gasto previsto');
  });

  test('income lines are measured against the expected income', () {
    expect(
      planItemSubtitle(_item(amount: 300000, type: TransactionType.income),
          _plan()),
      '10% del ingreso previsto',
    );
  });

  test('the description comes first when there is one', () {
    expect(
      planItemSubtitle(_item(description: 'apto 402'), _plan()),
      'apto 402 · 25% del gasto previsto',
    );
  });

  test('no total to divide by: no share, and no empty subtitle', () {
    expect(planItemSubtitle(_item(), _plan(expense: 0)), isNull);
    expect(
      planItemSubtitle(_item(description: 'apto 402'), _plan(expense: 0)),
      'apto 402',
    );
  });
}
