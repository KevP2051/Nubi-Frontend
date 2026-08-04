import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import '../data/categories_api.dart';

class CategoryActions {
  CategoryActions(this._ref);
  final Ref _ref;

  CategoriesApi get _api => _ref.read(categoriesApiProvider);

  Future<ApiException?> create({
    required String name,
    required String icon,
    required String color,
    required String type,
  }) =>
      _run(() => _api.create(name: name, icon: icon, color: color, type: type));

  Future<ApiException?> update(String id,
          {required String name, required String icon, required String color}) =>
      _run(() => _api.update(id, name: name, icon: icon, color: color));

  Future<ApiException?> archive(String id) => _run(() => _api.archive(id));
  Future<ApiException?> restore(String id) => _run(() => _api.restore(id));

  Future<ApiException?> _run(Future<void> Function() action) async {
    try {
      await action();
    } on ApiException catch (e) {
      return e;
    }

    await _ref.read(syncEngineProvider).run();
    return null;
  }
}

final categoryActionsProvider =
    Provider<CategoryActions>((ref) => CategoryActions(ref));