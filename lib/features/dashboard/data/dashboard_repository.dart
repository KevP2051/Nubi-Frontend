import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/documents_repository.dart';
import '../../../core/db/local_aggregates.dart';
import '../../../core/db/nubi_database.dart';
import '../../recurring/data/models/recurring_transaction.dart';
import '../../transactions/application/tx_filter.dart';
import '../../transactions/data/models/transaction.dart';
import '../../transactions/data/transactions_repository.dart';
import 'dashboard_api.dart';
import 'models/dashboard_response.dart';

class DashboardRepository {
  DashboardRepository({
    required LocalAggregates aggregates,
    required DocumentsRepository documents,
    required TransactionsRepository transactions,
    required NubiDatabase db,
  })  : _aggregates = aggregates,
        _documents = documents,
        _transactions = transactions,
        _db = db;

  final LocalAggregates _aggregates;
  final DocumentsRepository _documents;
  final TransactionsRepository _transactions;
  final NubiDatabase _db;

  static const _recentActivityCount = 5;

  static const _upcomingHorizonDays = 30;

  static const _topCategoriesCount = 5;

  Stream<DashboardResponse> watch({DateTime? now}) {
    final today = now ?? DateTime.now();
    final monthFrom = isoDate(DateTime(today.year, today.month));

    final monthTo = isoDate(DateTime(today.year, today.month + 1, 0));

    final monday = today.subtract(Duration(days: today.weekday - 1));
    final weekFrom = isoDate(monday);
    final weekTo = isoDate(monday.add(const Duration(days: 6)));

    final previousFrom = isoDate(DateTime(today.year, today.month - 1));
    final previousTo = isoDate(DateTime(today.year, today.month, 0));

    return _combine([
      _aggregates.balance(today: isoDate(today)),
      _aggregates.totals(from: monthFrom, to: monthTo),
      _aggregates.totals(from: previousFrom, to: previousTo),
      _aggregates.totals(from: weekFrom, to: weekTo),
      _aggregates.spendingByCategory(
          from: monthFrom, to: monthTo, type: 'EXPENSE'),
      _transactions.watch(const TxFilter(), limit: _recentActivityCount),
      _documents.watchAll(RemoteEntity.savingsGoal, _asMap),
      _documents.watchAll(RemoteEntity.recurring, RecurringTransaction.fromJson),
      _documents.watchAll(RemoteEntity.occurrence, _asMap),
      _documents.watchAll(RemoteEntity.notification, _asMap),
      _documents.watchOne(RemoteEntity.budget, _asMap, groupKey: _monthKey(today)),
      _currency(),
    ]).map((parts) {
      final balance = parts[0] as BalanceSummary;
      final month = parts[1] as PeriodTotals;
      final previous = parts[2] as PeriodTotals;
      final week = parts[3] as PeriodTotals;
      final byCategory = parts[4] as List<CategorySpendingItem>;
      final recent = (parts[5] as List).cast<TransactionResponse>();
      final goals = (parts[6] as List).cast<Map<String, dynamic>>();
      final rules = (parts[7] as List).cast<RecurringTransaction>();
      final occurrences = (parts[8] as List).cast<Map<String, dynamic>>();
      final notifications = (parts[9] as List).cast<Map<String, dynamic>>();
      final budget = parts[10] as Map<String, dynamic>?;
      final currency = parts[11] as String;

      return DashboardResponse(
        today: isoDate(today),
        currency: currency,
        balance: balance,
        month: PeriodSummary(
          from: monthFrom,
          to: monthTo,
          income: month.income,
          expense: month.expense,
          net: month.net,
          transactionCount: month.transactionCount,
          vsPrevious: _comparison(month, previous),
        ),
        week: WeeklySummary(
          from: weekFrom,
          to: weekTo,
          income: week.income,
          expense: week.expense,
          net: week.net,
          transactionCount: week.transactionCount,
        ),
        topExpenseCategories: byCategory.take(_topCategoriesCount).toList(),
        budget: _budgetProgress(budget, byCategory, month.expense),
        savingsGoals: _goalProgress(goals),
        upcoming: _upcoming(rules, today),
        pendingOccurrences:
            occurrences.where((o) => o['status'] == 'PENDING').length,
        recentActivity: [
          for (final tx in recent)
            RecentTransaction(
              id: tx.id,

              type: tx.type.name.toUpperCase(),
              amount: tx.amount,
              description: tx.description,
              transactionDate: tx.transactionDate,
              categoryName: tx.category.name,
              categoryIcon: tx.category.icon,
              categoryColor: tx.category.color,
            ),
        ],
        unreadNotifications: notifications.where((n) => n['read'] != true).length,
      );
    });
  }

  Comparison _comparison(PeriodTotals current, PeriodTotals previous) =>
      Comparison(
        previousIncome: previous.income,
        previousExpense: previous.expense,
        incomeChangePercent: _percentChange(previous.income, current.income),
        expenseChangePercent: _percentChange(previous.expense, current.expense),
      );

  double? _percentChange(double before, double after) =>
      before == 0 ? null : ((after - before) / before) * 100;

  BudgetProgress? _budgetProgress(
    Map<String, dynamic>? budget,
    List<CategorySpendingItem> byCategory,
    double monthExpense,
  ) {
    if (budget == null) return null;

    final spentByCategory = {
      for (final item in byCategory) item.categoryId: item.total,
    };

    var exceeded = 0;
    for (final limit in (budget['categoryLimits'] as List? ?? const [])) {
      if (limit is! Map) continue;
      final categoryId = limit['categoryId'];
      final amount = (limit['limitAmount'] as num?)?.toDouble();
      if (categoryId is! String || amount == null) continue;
      if ((spentByCategory[categoryId] ?? 0) > amount) exceeded++;
    }

    final total = (budget['totalLimit'] as num?)?.toDouble();
    if (total == null || total == 0) {
      return BudgetProgress(
        status: exceeded > 0 ? 'EXCEEDED' : 'OK',
        exceededCategories: exceeded,
      );
    }

    final usedPercent = (monthExpense / total) * 100;
    return BudgetProgress(
      limitAmount: total,
      spent: monthExpense,
      remaining: total - monthExpense,
      usedPercent: usedPercent,
      status: usedPercent >= 100
          ? 'EXCEEDED'
          : usedPercent >= 80
              ? 'WARNING'
              : 'OK',
      exceededCategories: exceeded,
    );
  }

  List<GoalProgress> _goalProgress(List<Map<String, dynamic>> goals) => [
        for (final goal in goals)
          if (goal['id'] is String)
            GoalProgress(
              goalId: goal['id'] as String,
              name: goal['name'] as String? ?? '',
              icon: goal['icon'] as String? ?? 'target',
              color: goal['color'] as String? ?? '#7C4DFF',
              targetAmount: (goal['targetAmount'] as num?)?.toDouble() ?? 0,

              currentAmount: (goal['currentAmount'] as num?)?.toDouble() ?? 0,
              progressPercent:
                  (goal['progressPercent'] as num?)?.toDouble() ?? 0,
              targetDate: goal['targetDate'] as String?,
            ),
      ];

  List<UpcomingItem> _upcoming(List<RecurringTransaction> rules, DateTime today) {
    final horizon = today.add(const Duration(days: _upcomingHorizonDays));
    final items = <UpcomingItem>[];

    for (final rule in rules) {
      if (!rule.active) continue;
      final next = DateTime.tryParse(rule.nextOccurrenceDate ?? '');
      if (next == null || next.isAfter(horizon)) continue;

      items.add(UpcomingItem(
        recurringId: rule.id,
        description: rule.description,
        amount: rule.amount,
        categoryName: rule.category.name,
        categoryIcon: rule.category.icon,
        categoryColor: rule.category.color,
        nextOccurrenceDate: rule.nextOccurrenceDate!,

        daysUntil: next.difference(DateTime(today.year, today.month, today.day)).inDays,
        autoPost: rule.autoPost,
      ));
    }
    items.sort((a, b) => a.nextOccurrenceDate.compareTo(b.nextOccurrenceDate));
    return items;
  }

  Stream<String> _currency() => (_db.select(_db.syncMeta)
        ..where((m) => m.key.equals(SyncKeys.currency)))
      .watch()
      .map((rows) => rows.isEmpty ? 'COP' : rows.first.value);

  static Map<String, dynamic> _asMap(Map<String, dynamic> json) => json;

  static String _monthKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}';

  Stream<List<Object?>> _combine(List<Stream<Object?>> streams) {
    final latest = List<Object?>.filled(streams.length, null);
    final seen = List<bool>.filled(streams.length, false);
    final subscriptions = <StreamSubscription<Object?>>[];
    late StreamController<List<Object?>> controller;

    controller = StreamController<List<Object?>>(
      onListen: () {
        for (var i = 0; i < streams.length; i++) {
          final index = i;
          subscriptions.add(streams[index].listen(
            (value) {
              latest[index] = value;
              seen[index] = true;

              if (!seen.contains(false)) {
                controller.add(List<Object?>.of(latest));
              }
            },
            onError: controller.addError,
          ));
        }
      },
      onCancel: () => Future.wait([for (final s in subscriptions) s.cancel()]),
    );
    return controller.stream;
  }
}

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) =>
    DashboardRepository(
      aggregates: ref.read(localAggregatesProvider),
      documents: ref.read(documentsRepositoryProvider),
      transactions: ref.read(transactionsRepositoryProvider),
      db: ref.read(nubiDatabaseProvider),
    ));