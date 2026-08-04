import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/local_aggregates.dart';
import '../../../core/enums/granularity.dart';
import '../../../core/enums/transaction_type.dart';
import '../../dashboard/data/dashboard_api.dart';
import 'models/report.dart';

class ReportsRepository {
  ReportsRepository(this._aggregates);

  final LocalAggregates _aggregates;

  Stream<CategoryBreakdown> byCategory({
    required String from,
    required String to,
    required TransactionType type,
  }) =>
      _aggregates
          .spendingByCategory(
              from: from, to: to, type: type.name.toUpperCase())
          .map((items) {
        final total = items.fold<double>(0, (sum, i) => sum + i.total);
        return CategoryBreakdown(
          from: from,
          to: to,
          type: type,
          total: total,
          categories: [
            for (final item in items)
              CategorySlice(
                categoryId: item.categoryId,
                name: item.name,
                icon: item.icon,
                color: item.color,
                total: item.total,
                percent: item.percentOfTotal,
                transactionCount: item.transactionCount,

                average: item.transactionCount == 0
                    ? 0
                    : item.total / item.transactionCount,
              ),
          ],
        );
      });

  Stream<BalanceEvolution> balanceEvolution({
    required String from,
    required String to,
    required Granularity granularity,
  }) {
    final size = switch (granularity) {
      Granularity.day => BucketSize.day,
      Granularity.week => BucketSize.week,
      Granularity.month => BucketSize.month,
    };

    return _aggregates.balanceBefore(from).asyncExpand((opening) => _aggregates
            .byPeriod(from: from, to: to, size: size)
            .map((buckets) {
          var running = opening;
          final points = <BalancePoint>[];

          for (final bucket in buckets) {
            running += bucket.net;
            points.add(BalancePoint(
              date: bucket.key,
              income: bucket.income,
              expense: bucket.expense,
              net: bucket.net,
              balance: running,
              transactionCount: bucket.transactionCount,
            ));
          }

          return BalanceEvolution(
            from: from,
            to: to,
            granularity: granularity,
            openingBalance: opening,
            points: points,
          );
        }));
  }

  Stream<MonthlyComparison> monthlyComparison({
    required int year,
    int months = 12,
  }) {
    final from = isoDate(DateTime(year, 1));
    final to = isoDate(DateTime(year, 12, 31));

    return _aggregates
        .byPeriod(from: from, to: to, size: BucketSize.month)
        .map((buckets) {
      final recent = buckets.length > months
          ? buckets.sublist(buckets.length - months)
          : buckets;

      final summaries = [
        for (final bucket in recent)
          if (_monthOf(bucket.key) case final int month)
            MonthSummary(
              year: year,
              month: month,
              label: _monthLabels[month - 1],
              income: bucket.income,
              expense: bucket.expense,
              net: bucket.net,
              transactionCount: bucket.transactionCount,
            ),
      ];

      final divisor = summaries.isEmpty ? 1 : summaries.length;
      return MonthlyComparison(
        months: summaries,
        averages: Averages(
          income: summaries.fold<double>(0, (s, m) => s + m.income) / divisor,
          expense: summaries.fold<double>(0, (s, m) => s + m.expense) / divisor,
          net: summaries.fold<double>(0, (s, m) => s + m.net) / divisor,
        ),
      );
    });
  }

  Stream<Trend> trend({
    required TransactionType type,
    int months = 12,
    DateTime? now,
  }) {
    final today = now ?? DateTime.now();
    final start = DateTime(today.year, today.month - (months - 1));
    final from = isoDate(start);
    final to = isoDate(DateTime(today.year, today.month + 1, 0));

    return _aggregates
        .byPeriod(from: from, to: to, size: BucketSize.month)
        .map((buckets) {
      final points = [
        for (final bucket in buckets)
          TrendPoint(
            date: bucket.key,
            label: _labelOf(bucket.key),
            amount: type == TransactionType.income ? bucket.income : bucket.expense,
          ),
      ];

      final average = points.isEmpty
          ? 0.0
          : points.fold<double>(0, (s, p) => s + p.amount) / points.length;

      return Trend(
        type: type,
        granularity: Granularity.month,
        points: points,
        average: average,
        direction: _direction(points),
      );
    });
  }

  String _direction(List<TrendPoint> points) {
    if (points.length < 2) return 'STABLE';

    final half = points.length ~/ 2;
    final first = points.take(half);
    final second = points.skip(points.length - half);

    final before = first.fold<double>(0, (s, p) => s + p.amount) / half;
    final after = second.fold<double>(0, (s, p) => s + p.amount) / half;
    if (before == 0) return after == 0 ? 'STABLE' : 'UP';

    final change = ((after - before) / before) * 100;

    if (change.abs() < 5) return 'STABLE';
    return change > 0 ? 'UP' : 'DOWN';
  }

  static int? _monthOf(String bucketKey) =>
      int.tryParse(bucketKey.split('-').elementAtOrNull(1) ?? '');

  static String _labelOf(String bucketKey) {
    final month = _monthOf(bucketKey);
    return month == null ? bucketKey : _monthLabels[month - 1];
  }

  static const _monthLabels = [
    'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic',
  ];
}

final reportsRepositoryProvider = Provider<ReportsRepository>(
    (ref) => ReportsRepository(ref.read(localAggregatesProvider)));