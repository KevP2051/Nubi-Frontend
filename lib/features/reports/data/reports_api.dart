import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/enums/granularity.dart';
import '../../../core/enums/transaction_type.dart';
import '../../../core/network/api_client.dart';
import 'models/report.dart';
import 'reports_repository.dart';

typedef ReportRange = ({String from, String to});
typedef EvolutionKey = ({String from, String to, Granularity granularity});
typedef TrendKey = ({TransactionType type, int months});
typedef ComparisonKey = ({int year, int months});

class ReportsApi {
  ReportsApi(this._client);
  final ApiClient _client;

  static const _base = '/reports';

  static CategoryBreakdown _breakdown(Object? d) =>
      CategoryBreakdown.fromJson(d! as Map<String, dynamic>);

  Future<CategoryBreakdown> expensesByCategory(String from, String to) =>
      _client.get('$_base/expenses-by-category',
          query: {'from': from, 'to': to}, decoder: _breakdown);

  Future<CategoryBreakdown> incomeByCategory(String from, String to) =>
      _client.get('$_base/income-by-category',
          query: {'from': from, 'to': to}, decoder: _breakdown);

  Future<BalanceEvolution> balanceEvolution(
    String from,
    String to,
    Granularity granularity,
  ) =>
      _client.get(
        '$_base/balance-evolution',

        query: {'from': from, 'to': to, 'granularity': granularity.wireName},
        decoder: (d) => BalanceEvolution.fromJson(d! as Map<String, dynamic>),
      );

  Future<MonthlyComparison> monthlyComparison({
    required int year,
    int months = 12,
  }) =>
      _client.get(
        '$_base/monthly-comparison',
        query: {'year': year, 'months': months},
        decoder: (d) => MonthlyComparison.fromJson(d! as Map<String, dynamic>),
      );

  Future<Trend> trends({
    TransactionType type = TransactionType.expense,
    int months = 12,
  }) =>
      _client.get(
        '$_base/trends',
        query: {
          'type': type == TransactionType.income ? 'INCOME' : 'EXPENSE',
          'months': months,
        },
        decoder: (d) => Trend.fromJson(d! as Map<String, dynamic>),
      );

}

final reportsApiProvider =
    Provider<ReportsApi>((ref) => ReportsApi(ref.read(apiClientProvider)));

final expensesByCategoryProvider =
    StreamProvider.family<CategoryBreakdown, ReportRange>((ref, r) =>
        ref.read(reportsRepositoryProvider).byCategory(
            from: r.from, to: r.to, type: TransactionType.expense));

final incomeByCategoryProvider =
    StreamProvider.family<CategoryBreakdown, ReportRange>((ref, r) =>
        ref.read(reportsRepositoryProvider).byCategory(
            from: r.from, to: r.to, type: TransactionType.income));

final balanceEvolutionProvider =
    StreamProvider.family<BalanceEvolution, EvolutionKey>((ref, k) =>
        ref.read(reportsRepositoryProvider).balanceEvolution(
            from: k.from, to: k.to, granularity: k.granularity));

final monthlyComparisonProvider =
    StreamProvider.family<MonthlyComparison, ComparisonKey>((ref, k) => ref
        .read(reportsRepositoryProvider)
        .monthlyComparison(year: k.year, months: k.months));

final trendProvider = StreamProvider.family<Trend, TrendKey>((ref, k) =>
    ref.read(reportsRepositoryProvider).trend(type: k.type, months: k.months));