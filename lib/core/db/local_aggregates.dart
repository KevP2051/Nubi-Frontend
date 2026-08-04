import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/dashboard/data/models/dashboard_response.dart';
import 'nubi_database.dart';

class LocalAggregates {
  LocalAggregates(this._db);

  final NubiDatabase _db;

  Stream<List<CategorySpendingItem>> spendingByCategory({
    required String from,
    required String to,
    required String type,
  }) {
    final tx = _db.localTransactions;
    final cat = _db.localCategories;
    final total = tx.amount.sum();
    final count = tx.id.count();

    final query = _db.selectOnly(tx).join([
      leftOuterJoin(cat, cat.id.equalsExp(tx.categoryId)),
    ])
      ..addColumns([tx.categoryId, cat.name, cat.icon, cat.color, total, count])
      ..where(tx.type.equals(type) &
          tx.transactionDate.isBiggerOrEqualValue(from) &
          tx.transactionDate.isSmallerOrEqualValue(to))
      ..groupBy([tx.categoryId, cat.name, cat.icon, cat.color])
      ..orderBy([OrderingTerm.desc(total)]);

    return query.watch().map((rows) {
      final amounts = [for (final r in rows) (r.read(total) ?? 0) / kAmountScale];
      final grandTotal = amounts.fold<double>(0, (a, b) => a + b);

      return [
        for (var i = 0; i < rows.length; i++)
          CategorySpendingItem(
            categoryId: rows[i].read(tx.categoryId) ?? '',
            name: rows[i].read(cat.name) ?? 'Sin categoría',
            icon: rows[i].read(cat.icon) ?? 'question',
            color: rows[i].read(cat.color) ?? '#9E9E9E',
            total: amounts[i],
            percentOfTotal:
                grandTotal == 0 ? 0 : (amounts[i] / grandTotal) * 100,
            transactionCount: rows[i].read(count) ?? 0,
          ),
      ];
    });
  }

  Stream<Map<String, double>> totalsByCategory({
    required String from,
    required String to,
    required String type,
  }) {
    final tx = _db.localTransactions;
    final total = tx.amount.sum();

    final query = _db.selectOnly(tx)
      ..addColumns([tx.categoryId, total])
      ..where(tx.type.equals(type) &
          tx.transactionDate.isBiggerOrEqualValue(from) &
          tx.transactionDate.isSmallerOrEqualValue(to))
      ..groupBy([tx.categoryId]);

    return query.watch().map((rows) => {
          for (final r in rows)
            (r.read(tx.categoryId) ?? ''): (r.read(total) ?? 0) / kAmountScale,
        });
  }

  Stream<PeriodTotals> totals({required String from, required String to}) {
    final tx = _db.localTransactions;
    final income = tx.amount.sum(filter: tx.type.equals('INCOME'));
    final expense = tx.amount.sum(filter: tx.type.equals('EXPENSE'));
    final count = tx.id.count();

    final query = _db.selectOnly(tx)
      ..addColumns([income, expense, count])
      ..where(tx.transactionDate.isBiggerOrEqualValue(from) &
          tx.transactionDate.isSmallerOrEqualValue(to));

    return query.watchSingle().map((row) => PeriodTotals(
          income: (row.read(income) ?? 0) / kAmountScale,
          expense: (row.read(expense) ?? 0) / kAmountScale,
          transactionCount: row.read(count) ?? 0,
        ));
  }

  Stream<List<PeriodBucket>> byPeriod({
    required String from,
    required String to,
    required BucketSize size,
  }) {
    final tx = _db.localTransactions;
    final bucket = switch (size) {
      BucketSize.day => tx.transactionDate,
      BucketSize.week =>
        const CustomExpression<String>("strftime('%Y-W%W', transaction_date)"),
      BucketSize.month =>
        const CustomExpression<String>('substr(transaction_date, 1, 7)'),
    };
    final income = coalesce(
        [tx.amount.sum(filter: tx.type.equals('INCOME')), const Constant(0)]);
    final expense = coalesce(
        [tx.amount.sum(filter: tx.type.equals('EXPENSE')), const Constant(0)]);
    final count = tx.id.count();

    final query = _db.selectOnly(tx)
      ..addColumns([bucket, income, expense, count])
      ..where(tx.transactionDate.isBiggerOrEqualValue(from) &
          tx.transactionDate.isSmallerOrEqualValue(to))
      ..groupBy([bucket])
      ..orderBy([OrderingTerm.asc(bucket)]);

    return query.watch().map((rows) => [
          for (final row in rows)
            PeriodBucket(
              key: row.read(bucket) ?? '',
              income: (row.read(income) ?? 0) / kAmountScale,
              expense: (row.read(expense) ?? 0) / kAmountScale,
              transactionCount: row.read(count) ?? 0,
            ),
        ]);
  }

  Stream<double> balanceBefore(String date) {
    final tx = _db.localTransactions;
    final range = tx.transactionDate.isSmallerThanValue(date);

    Expression<int> zeroed(Expression<bool> type) =>
        coalesce([tx.amount.sum(filter: range & type), const Constant(0)]);

    final signed =
        zeroed(tx.type.equals('INCOME')) - zeroed(tx.type.equals('EXPENSE'));
    final query = _db.selectOnly(tx)..addColumns([signed]);

    return query.watchSingle().map((row) => (row.read(signed) ?? 0) / kAmountScale);
  }

  Stream<BalanceSummary> balance({required String today}) {
    final tx = _db.localTransactions;

    Expression<int> signedUpTo(bool future) {
      final range = future
          ? tx.transactionDate.isBiggerThanValue(today)
          : tx.transactionDate.isSmallerOrEqualValue(today);

      Expression<int> zeroed(Expression<bool> type) =>
          coalesce([tx.amount.sum(filter: range & type), const Constant(0)]);

      return zeroed(tx.type.equals('INCOME')) - zeroed(tx.type.equals('EXPENSE'));
    }

    final current = signedUpTo(false);
    final future = signedUpTo(true);

    final query = _db.selectOnly(tx)..addColumns([current, future]);

    return query.watchSingle().map((row) {
      final now = (row.read(current) ?? 0) / kAmountScale;
      final scheduled = (row.read(future) ?? 0) / kAmountScale;
      return BalanceSummary(
        current: now,
        scheduledFuture: scheduled,
        projected: now + scheduled,
      );
    });
  }
}

enum BucketSize { day, week, month }

class PeriodBucket {
  const PeriodBucket({
    required this.key,
    required this.income,
    required this.expense,
    required this.transactionCount,
  });

  final String key;

  final double income;
  final double expense;
  final int transactionCount;

  double get net => income - expense;
}

class PeriodTotals {
  const PeriodTotals({
    required this.income,
    required this.expense,
    required this.transactionCount,
  });

  final double income;
  final double expense;
  final int transactionCount;

  double get net => income - expense;
}

final localAggregatesProvider =
    Provider<LocalAggregates>((ref) => LocalAggregates(ref.read(nubiDatabaseProvider)));