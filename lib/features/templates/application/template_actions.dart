import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../dashboard/application/dashboard_controller.dart';
import '../../planning/data/plans_api.dart';
import '../../transactions/application/transaction_list_controller.dart';
import '../data/models/template.dart';
import '../data/templates_api.dart';

class TemplateActions {
  TemplateActions(this._ref);
  final Ref _ref;

  TemplatesApi get _api => _ref.read(templatesApiProvider);

  Future<ApiException?> create({
    required String name,
    String? description,
    String? icon,
  }) =>
      _run(() => _api.create(name: name, description: description, icon: icon));

  Future<ApiException?> update(
    String id, {
    required String name,
    String? description,
    String? icon,
  }) =>
      _run(
        () => _api.update(id, name: name, description: description, icon: icon),
        templateId: id,
      );

  Future<ApiException?> delete(String id) =>
      _run(() => _api.delete(id), templateId: id);

  Future<ApiException?> addItem(
    String templateId, {
    required String categoryId,
    num? amount,
    required String description,
    int? dayOfMonth,
  }) =>
      _run(
        () => _api.addItem(templateId,
            categoryId: categoryId,
            amount: amount,
            description: description,
            dayOfMonth: dayOfMonth),
        templateId: templateId,
      );

  Future<ApiException?> updateItem(
    String templateId,
    String itemId, {
    required String categoryId,
    num? amount,
    required String description,
    int? dayOfMonth,
  }) =>
      _run(
        () => _api.updateItem(templateId, itemId,
            categoryId: categoryId,
            amount: amount,
            description: description,
            dayOfMonth: dayOfMonth),
        templateId: templateId,
      );

  Future<ApiException?> removeItem(String templateId, String itemId) =>
      _run(() => _api.removeItem(templateId, itemId), templateId: templateId);

  Future<({ApplyResult? result, ApiException? error})> apply(
    String id, {
    required int year,
    required int month,
    required String target,
    Map<String, num> amounts = const {},
    bool dryRun = false,
  }) async {
    try {
      final result = await _api.apply(
        id,
        year: year,
        month: month,
        target: target,
        amounts: amounts,
        dryRun: dryRun,
      );
      if (!dryRun) {

        _ref.read(transactionListControllerProvider.notifier).refresh();
        _ref.invalidate(dashboardControllerProvider);
        _ref.invalidate(planByPeriodProvider((year: year, month: month)));
        _ref.invalidate(planExecutionProvider((year: year, month: month)));
      }
      return (result: result, error: null);
    } on ApiException catch (e) {
      return (result: null, error: e);
    }
  }

  Future<ApiException?> _run(
    Future<void> Function() action, {
    String? templateId,
  }) async {
    try {
      await action();
      _ref.invalidate(templatesProvider);
      if (templateId != null) _ref.invalidate(templateProvider(templateId));
      return null;
    } on ApiException catch (e) {
      return e;
    }
  }
}

final templateActionsProvider =
    Provider<TemplateActions>((ref) => TemplateActions(ref));