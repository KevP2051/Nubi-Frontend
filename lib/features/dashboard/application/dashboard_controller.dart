import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/sync/sync_engine.dart';
import '../data/dashboard_repository.dart';
import '../data/models/dashboard_response.dart';

class DashboardController extends StreamNotifier<DashboardResponse> {
  @override
  Stream<DashboardResponse> build() =>
      ref.read(dashboardRepositoryProvider).watch();

  Future<void> refresh() => ref.read(syncEngineProvider).run();
}

final dashboardControllerProvider =
    StreamNotifierProvider<DashboardController, DashboardResponse>(
  DashboardController.new,
);