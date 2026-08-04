import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'categories_repository.dart';
import 'models/category.dart';

class CategoriesApi {
  CategoriesApi(this._client);
  final ApiClient _client;

  static Category _cat(Object? d) => Category.fromJson(d! as Map<String, dynamic>);

  Future<List<Category>> list({bool includeArchived = false}) => _client.get(
        '/categories',
        query: {'includeArchived': includeArchived},
        decoder: (data) => (data! as List)
            .map((e) => Category.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Future<Category> create({
    required String name,
    required String icon,
    required String color,
    required String type,
  }) =>
      _client.post('/categories',
          body: {'name': name, 'icon': icon, 'color': color, 'type': type},
          decoder: _cat);

  Future<Category> update(String id,
          {required String name, required String icon, required String color}) =>
      _client.put('/categories/$id',
          body: {'name': name, 'icon': icon, 'color': color}, decoder: _cat);

  Future<void> archive(String id) => _client.deleteVoid('/categories/$id');

  Future<Category> restore(String id) =>
      _client.post('/categories/$id/restore', decoder: _cat);
}

final categoriesApiProvider =
    Provider<CategoriesApi>((ref) => CategoriesApi(ref.read(apiClientProvider)));

final categoriesProvider = StreamProvider<List<Category>>(
    (ref) => ref.read(categoriesRepositoryProvider).watch());

final allCategoriesProvider = StreamProvider<List<Category>>((ref) =>
    ref.read(categoriesRepositoryProvider).watch(includeArchived: true));