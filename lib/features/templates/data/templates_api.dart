import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'models/template.dart';

class TemplatesApi {
  TemplatesApi(this._client);
  final ApiClient _client;

  static Template _tpl(Object? d) => Template.fromJson(d! as Map<String, dynamic>);
  static TemplateItem _item(Object? d) =>
      TemplateItem.fromJson(d! as Map<String, dynamic>);

  Future<List<Template>> list() => _client.get(
        '/templates',
        decoder: (data) => (data! as List)
            .map((e) => Template.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Future<Template> get(String id) => _client.get('/templates/$id', decoder: _tpl);

  Future<Template> create({
    required String name,
    String? description,
    String? icon,
  }) =>
      _client.post('/templates', body: {
        'name': name,
        if (description != null && description.isNotEmpty)
          'description': description,
        if (icon != null && icon.isNotEmpty) 'icon': icon,
      }, decoder: _tpl);

  Future<Template> update(
    String id, {
    required String name,
    String? description,
    String? icon,
  }) =>
      _client.put('/templates/$id', body: {
        'name': name,
        if (description != null && description.isNotEmpty)
          'description': description,
        if (icon != null && icon.isNotEmpty) 'icon': icon,
      }, decoder: _tpl);

  Future<void> delete(String id) => _client.deleteVoid('/templates/$id');

  Future<TemplateItem> addItem(
    String templateId, {
    required String categoryId,
    num? amount,
    required String description,
    int? dayOfMonth,
  }) =>
      _client.post('/templates/$templateId/items', body: {
        'categoryId': categoryId,
        'amount': ?amount,
        'description': description,
        'dayOfMonth': ?dayOfMonth,
      }, decoder: _item);

  Future<TemplateItem> updateItem(
    String templateId,
    String itemId, {
    required String categoryId,
    num? amount,
    required String description,
    int? dayOfMonth,
  }) =>
      _client.put('/templates/$templateId/items/$itemId', body: {
        'categoryId': categoryId,
        'amount': ?amount,
        'description': description,
        'dayOfMonth': ?dayOfMonth,
      }, decoder: _item);

  Future<void> removeItem(String templateId, String itemId) =>
      _client.deleteVoid('/templates/$templateId/items/$itemId');

  Future<ApplyResult> apply(
    String id, {
    required int year,
    required int month,
    required String target,
    Map<String, num> amounts = const {},
    bool dryRun = false,
  }) =>
      _client.post(
        '/templates/$id/apply',
        body: {
          'year': year,
          'month': month,
          'target': target,
          'amounts': amounts,
          'dryRun': dryRun,
        },
        decoder: (d) => ApplyResult.fromJson(d! as Map<String, dynamic>),
      );
}

final templatesApiProvider =
    Provider<TemplatesApi>((ref) => TemplatesApi(ref.read(apiClientProvider)));

final templatesProvider = FutureProvider<List<Template>>(
    (ref) => ref.read(templatesApiProvider).list());

final templateProvider = FutureProvider.family<Template, String>(
    (ref, id) => ref.read(templatesApiProvider).get(id));