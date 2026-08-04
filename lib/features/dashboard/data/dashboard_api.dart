import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/local_aggregates.dart';
import '../../../core/network/api_client.dart';
import 'models/dashboard_response.dart';

class DashboardApi {
  DashboardApi(this._client);

  final ApiClient _client;

  Future<DashboardResponse> overview() => _client.get(
        '/dashboard',
        decoder: (data) => DashboardResponse.fromJson(data! as Map<String, dynamic>),
      );

  Future<List<CategorySpendingItem>> spendingByCategory({
    required DateTime from,
    required DateTime to,
    String type = 'EXPENSE',
  }) =>
      _client.get(
        '/dashboard/spending-by-category',
        query: {'type': type, 'from': _iso(from), 'to': _iso(to)},
        decoder: (data) => [
          for (final item in data! as List)
            CategorySpendingItem.fromJson(item as Map<String, dynamic>),
        ],
      );

  static String _iso(DateTime d) => '${d.year}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}

final dashboardApiProvider = Provider<DashboardApi>(
  (ref) => DashboardApi(ref.read(apiClientProvider)),
);

final monthSpendingByCategoryProvider =
    StreamProvider.family<List<CategorySpendingItem>, (int, int, String)>(
        (ref, key) => ref.read(localAggregatesProvider).spendingByCategory(
              from: isoDate(DateTime(key.$1, key.$2)),

              to: isoDate(DateTime(key.$1, key.$2 + 1, 0)),
              type: key.$3,
            ));

String isoDate(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';