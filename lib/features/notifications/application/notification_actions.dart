import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/api_exception.dart';
import '../../../core/sync/sync_engine.dart';
import '../../dashboard/application/dashboard_controller.dart';
import '../data/notifications_api.dart';

class NotificationActions {
  NotificationActions(this._ref);
  final Ref _ref;

  NotificationsApi get _api => _ref.read(notificationsApiProvider);

  Future<ApiException?> markRead(String id) => _run(() => _api.markRead(id));

  Future<ApiException?> markAllRead() => _run(_api.markAllRead);

  Future<ApiException?> delete(String id) => _run(() => _api.delete(id));

  Future<ApiException?> setPreference(String type, bool enabled) async {
    try {

      await _api.updatePreferences({type: enabled});
      _ref.invalidate(notificationPreferencesProvider);
      return null;
    } on ApiException catch (e) {
      return e;
    }
  }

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

final notificationActionsProvider =
    Provider<NotificationActions>((ref) => NotificationActions(ref));