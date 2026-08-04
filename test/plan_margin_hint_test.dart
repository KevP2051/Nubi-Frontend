import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/enums/transaction_type.dart';
import 'package:nubi/features/month/presentation/month_screen.dart';
import 'package:nubi/features/planning/data/models/monthly_plan.dart';

MonthlyPlanItem _item(double amount,
        {TransactionType type = TransactionType.expense, String id = 'i1'}) =>
    MonthlyPlanItem(
      id: id,
      categoryId: 'c$id',
      categoryName: 'Arriendo',
      categoryIcon: 'house',
      categoryColor: '#7B4DFF',
      type: type,
      expectedAmount: amount,
    );

MonthlyPlan _plan({
  double expense = 2000000,
  double income = 3000000,
  List<MonthlyPlanItem> items = const [],
}) =>
    MonthlyPlan(
      id: 'p1',
      year: 2026,
      month: 7,
      expectedIncome: income,
      expectedExpense: expense,
      expectedSavings: 0,
      projectedBalance: income - expense,
      items: items,
    );

void main() {
  test('splits the total into what is detailed and what is margin', () {
    final plan = _plan(items: [_item(1200000)]);
    expect(planMarginHint(plan, TransactionType.expense),
        r'$1.200.000 detallados · $800.000 de margen');
  });

  test('no margin when the lines use up the whole total', () {
    // The server raises the total to the sum of the lines, so this is the
    // state you land in after detailing past what you had typed.
    final plan = _plan(expense: 1200000, items: [_item(1200000)]);
    expect(planMarginHint(plan, TransactionType.expense),
        r'$1.200.000 detallados');
  });

  test('nothing to say when that side has no lines', () {
    expect(planMarginHint(_plan(), TransactionType.expense), isNull);
    expect(
      planMarginHint(_plan(items: [_item(500000)]), TransactionType.income),
      isNull,
    );
  });

  test('income lines are measured against the expected income', () {
    final plan = _plan(items: [
      _item(2500000, type: TransactionType.income, id: 'in1'),
    ]);
    expect(planMarginHint(plan, TransactionType.income),
        r'$2.500.000 detallados · $500.000 de margen');
  });

  test('plannedItems only counts its own kind', () {
    final plan = _plan(items: [
      _item(500000, id: 'e1'),
      _item(300000, id: 'e2'),
      _item(2500000, type: TransactionType.income, id: 'in1'),
    ]);
    expect(plan.plannedItems(TransactionType.expense), 800000);
    expect(plan.plannedItems(TransactionType.income), 2500000);
  });
}
