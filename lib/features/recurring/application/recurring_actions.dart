import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/enums/frequency.dart';
import '../../../core/error/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import '../../dashboard/application/dashboard_controller.dart';
import '../data/recurring_api.dart';

class RecurringActions {
  RecurringActions(this._ref);
  final Ref _ref;

  RecurringApi get _api => _ref.read(recurringApiProvider);

  Future<ApiException?> create({
    required String categoryId,
    required num amount,
    required String description,
    String? notes,
    required Frequency frequency,
    int intervalCount = 1,
    required String startDate,
    String? endDate,
    int? maxOccurrences,
    bool autoPost = false,
  }) =>
      _run(() => _api.create(
            categoryId: categoryId,
            amount: amount,
            description: description,
            notes: notes,
            frequency: frequency,
            intervalCount: intervalCount,
            startDate: startDate,
            endDate: endDate,
            maxOccurrences: maxOccurrences,
            autoPost: autoPost,
          ));

  Future<ApiException?> update(
    String id, {
    required String categoryId,
    required num amount,
    required String description,
    String? notes,
    required Frequency frequency,
    int intervalCount = 1,
    String? endDate,
    int? maxOccurrences,
    required bool autoPost,
  }) =>
      _run(
        () => _api.update(
          id,
          categoryId: categoryId,
          amount: amount,
          description: description,
          notes: notes,
          frequency: frequency,
          intervalCount: intervalCount,
          endDate: endDate,
          maxOccurrences: maxOccurrences,
          autoPost: autoPost,
        ),
      );

  Future<ApiException?> setActive(String id, bool active) =>
      _run(() => _api.setActive(id, active));

  Future<ApiException?> delete(String id) =>
      _run(() => _api.delete(id));

  Future<ApiException?> confirm(String occurrenceId, {String? ruleId}) =>
      _run(() => _api.confirm(occurrenceId));

  Future<ApiException?> skip(String occurrenceId, {String? ruleId}) =>
      _run(() => _api.skip(occurrenceId));

  Future<ApiException?> _run(Future<void> Function() action) async {
    try {
      await action();

      await _ref.read(syncEngineProvider).run();

      _ref.invalidate(dashboardControllerProvider);
      return null;
    } on ApiException catch (e) {
      return e;
    }
  }
}

final recurringActionsProvider =
    Provider<RecurringActions>((ref) => RecurringActions(ref));