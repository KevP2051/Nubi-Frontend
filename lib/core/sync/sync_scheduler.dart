import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../session/session_controller.dart';
import 'sync_engine.dart';

class SyncScheduler extends ConsumerStatefulWidget {
  const SyncScheduler({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<SyncScheduler> createState() => _SyncSchedulerState();
}

class _SyncSchedulerState extends ConsumerState<SyncScheduler>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    if (ref.read(sessionControllerProvider) == SessionStatus.signedIn) _sync();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    if (ref.read(sessionControllerProvider) != SessionStatus.signedIn) return;
    _sync();
  }

  void _sync() => unawaited(ref.read(syncEngineProvider).run());

  @override
  Widget build(BuildContext context) {
    ref.listen<SessionStatus>(sessionControllerProvider, (previous, next) {
      if (next == SessionStatus.signedIn) _sync();
    });
    return widget.child;
  }
}