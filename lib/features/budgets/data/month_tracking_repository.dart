import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/documents_repository.dart';
import '../../../core/db/local_aggregates.dart';
import '../../../core/db/nubi_database.dart';
import '../../dashboard/data/dashboard_api.dart';
import '../../recurring/data/models/recurring_transaction.dart';
import 'models/budget.dart';

class MonthTrackingRepository {
  MonthTrackingRepository({
    required LocalAggregates aggregates,
    required DocumentsRepository documents,
  })  : _aggregates = aggregates,
        _documents = documents;

  final LocalAggregates _aggregates;
  final DocumentsRepository _documents;

  static const _defaultAlertThreshold = 80;

  Stream<BudgetView?> watch(int year, int month, {DateTime? now}) {
    final today = now ?? DateTime.now();
    final from = isoDate(DateTime(year, month));
    final to = isoDate(DateTime(year, month + 1, 0));
    final period = '$year-${month.toString().padLeft(2, '0')}';

    return _documents
        .watchOne(RemoteEntity.budget, BudgetResponse.fromJson, groupKey: period)
        .asyncExpand((budget) {
      if (budget == null) return Stream<BudgetView?>.value(null);

      return _spentAndCommitted(from: from, to: to, today: today).map(
          (data) => BudgetView(
              budget, _track(budget, data, year, month, today)));
    });
  }

  Stream<_SpendingData> _spentAndCommitted({
    required String from,
    required String to,
    required DateTime today,
  }) {
    return _aggregates
        .totalsByCategory(from: from, to: to, type: 'EXPENSE')
        .asyncExpand((spent) => _documents
                .watchAll(RemoteEntity.recurring, RecurringTransaction.fromJson)
                .asyncExpand((rules) => _documents
                    .watchAll(RemoteEntity.occurrence, (json) => json)
                    .map((occurrences) => _SpendingData(
                          spent: spent,
                          committed:
                              _committed(rules, occurrences, from, to, today),
                        ))));
  }

  Map<String, double> _committed(
    List<RecurringTransaction> rules,
    List<Map<String, dynamic>> occurrences,
    String from,
    String to,
    DateTime today,
  ) {
    final rulesById = {for (final rule in rules) rule.id: rule};
    final committed = <String, double>{};

    for (final occurrence in occurrences) {
      if (occurrence['status'] != 'PENDING') continue;

      final date = occurrence['scheduledDate'];
      if (date is! String || date.compareTo(from) < 0 || date.compareTo(to) > 0) {
        continue;
      }
      final rule = rulesById[occurrence['recurringTransactionId']];
      if (rule == null || rule.isIncome) continue;

      committed.update(rule.category.id, (v) => v + rule.amount,
          ifAbsent: () => rule.amount);
    }
    return committed;
  }

  BudgetTracking _track(
    BudgetResponse budget,
    _SpendingData data,
    int year,
    int month,
    DateTime today,
  ) {
    final daysInPeriod = DateTime(year, month + 1, 0).day;

    final daysElapsed = (today.year == year && today.month == month)
        ? today.day
        : (DateTime(year, month).isBefore(DateTime(today.year, today.month))
            ? daysInPeriod
            : 0);

    final categories = [
      for (final limit in budget.categoryLimits)
        _trackCategory(limit, data),
    ];

    final budgetedIds = {for (final l in budget.categoryLimits) l.categoryId};
    final unbudgeted = data.spent.entries
        .where((e) => !budgetedIds.contains(e.key))
        .fold<double>(0, (sum, e) => sum + e.value);

    return BudgetTracking(
      year: year,
      month: month,
      daysElapsed: daysElapsed,
      daysInPeriod: daysInPeriod,
      overall: _trackOverall(budget, data),
      categories: categories,
      unbudgetedSpending: unbudgeted,
    );
  }

  CategoryTracking _trackCategory(BudgetCategoryLimit limit, _SpendingData data) {
    final spent = data.spent[limit.categoryId] ?? 0;
    final threshold = limit.alertThresholdPercent > 0
        ? limit.alertThresholdPercent
        : _defaultAlertThreshold;
    final usedPercent = limit.limitAmount == 0 ? 0.0 : (spent / limit.limitAmount) * 100;

    return CategoryTracking(
      categoryId: limit.categoryId,
      categoryName: limit.categoryName,
      categoryIcon: limit.categoryIcon,
      categoryColor: limit.categoryColor,
      limitAmount: limit.limitAmount,
      spent: spent,
      committed: data.committed[limit.categoryId] ?? 0,
      remaining: limit.limitAmount - spent,
      usedPercent: usedPercent,
      transactionCount: 0,
      status: _status(usedPercent, threshold),
      alertThresholdPercent: threshold,
    );
  }

  OverallTracking? _trackOverall(BudgetResponse budget, _SpendingData data) {
    final total = budget.totalLimit;
    if (total == null || total == 0) return null;

    final spent = data.spent.values.fold<double>(0, (a, b) => a + b);
    final usedPercent = (spent / total) * 100;

    return OverallTracking(
      limitAmount: total,
      spent: spent,
      committed: data.committed.values.fold<double>(0, (a, b) => a + b),
      remaining: total - spent,
      usedPercent: usedPercent,
      status: _status(usedPercent, _defaultAlertThreshold),
    );
  }

  String _status(double usedPercent, int threshold) => usedPercent >= 100
      ? 'EXCEEDED'
      : usedPercent >= threshold
          ? 'WARNING'
          : 'OK';
}

class BudgetView {
  const BudgetView(this.budget, this.tracking);

  final BudgetResponse budget;
  final BudgetTracking tracking;
}

class _SpendingData {
  const _SpendingData({required this.spent, required this.committed});

  final Map<String, double> spent;
  final Map<String, double> committed;
}

final monthTrackingRepositoryProvider = Provider<MonthTrackingRepository>((ref) =>
    MonthTrackingRepository(
      aggregates: ref.read(localAggregatesProvider),
      documents: ref.read(documentsRepositoryProvider),
    ));