import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'session_reset.dart';

enum SessionStatus { unknown, signedOut, signedIn }

class SessionController extends Notifier<SessionStatus> {
  @override
  SessionStatus build() => SessionStatus.unknown;

  void markSignedIn() => _moveTo(SessionStatus.signedIn);
  void markSignedOut() => _moveTo(SessionStatus.signedOut);

  void _moveTo(SessionStatus next) {

    if (state == next) return;

    state = next;
    resetUserScopedState(ref);
  }
}

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionStatus>(SessionController.new);