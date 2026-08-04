import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/documents_repository.dart';
import '../../../core/db/nubi_database.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/page_response.dart';
import 'models/app_notification.dart';

class NotificationsApi {
  NotificationsApi(this._client);
  final ApiClient _client;

  static const _base = '/notifications';

  static AppNotification _one(Object? d) =>
      AppNotification.fromJson(d! as Map<String, dynamic>);

  Future<PageResponse<AppNotification>> list({
    bool? read,
    int page = 0,
    int size = 20,
  }) =>
      _client.get(
        _base,
        query: {'read': ?read, 'page': page, 'size': size},
        decoder: (d) => PageResponse.fromJson(
          d! as Map<String, dynamic>,
          (e) => AppNotification.fromJson(e! as Map<String, dynamic>),
        ),
      );

  Future<int> unreadCount() => _client.get(
        '$_base/unread-count',
        decoder: (d) => ((d! as Map<String, dynamic>)['unread'] as num).toInt(),
      );

  Future<AppNotification> markRead(String id) =>
      _client.patch('$_base/$id/read', decoder: _one);

  Future<void> markAllRead() => _client.postVoid('$_base/read-all');

  Future<void> delete(String id) => _client.deleteVoid('$_base/$id');

  Future<List<NotificationPreference>> preferences() => _client.get(
        '$_base/preferences',
        decoder: (d) => (d! as List)
            .map((e) => NotificationPreference.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Future<List<NotificationPreference>> updatePreferences(
          Map<String, bool> preferences) =>
      _client.put(
        '$_base/preferences',
        body: {'preferences': preferences},
        decoder: (d) => (d! as List)
            .map((e) => NotificationPreference.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

final notificationsApiProvider = Provider<NotificationsApi>(
    (ref) => NotificationsApi(ref.read(apiClientProvider)));

const _kLocalNotificationLimit = 200;

final notificationsProvider =
    StreamProvider.family<PageResponse<AppNotification>, bool?>((ref, read) => ref
        .read(documentsRepositoryProvider)
        .watchAll(RemoteEntity.notification, AppNotification.fromJson,
            limit: _kLocalNotificationLimit)
        .map((all) {
          final content =
              read == null ? all : all.where((n) => n.read == read).toList();
          return PageResponse(
            content: content,
            page: 0,
            size: content.length,
            totalElements: content.length,
            totalPages: 1,
            first: true,
            last: true,
          );
        }));

final unreadCountProvider = StreamProvider<int>((ref) => ref
    .read(documentsRepositoryProvider)
    .watchAll(RemoteEntity.notification, AppNotification.fromJson,
        limit: _kLocalNotificationLimit)
    .map((all) => all.where((n) => !n.read).length));

final notificationPreferencesProvider =
    FutureProvider<List<NotificationPreference>>(
        (ref) => ref.read(notificationsApiProvider).preferences());