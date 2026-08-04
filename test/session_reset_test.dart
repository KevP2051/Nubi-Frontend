import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nubi/core/session/session_controller.dart';
import 'package:nubi/core/storage/prefs_storage.dart';
import 'package:nubi/features/user/data/models/user_response.dart';
import 'package:nubi/features/user/data/user_api.dart';

import 'package:nubi/core/db/nubi_database.dart';

import 'support/in_memory_db.dart';

/// Signing out of one account and into another must not leave the first
/// account's answers in the cache. Every provider in the app keeps its data
/// alive across tabs on purpose, so nothing expires on its own — the session
/// controller is what has to say the account underneath changed.
UserResponse _user(String email) => UserResponse(
      id: email,
      email: email,
      fullName: email.split('@').first,
      createdAt: '2026-07-27',
    );

void main() {
  test('a new session never serves the previous account', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    // Two accounts, in order: whoever asks second gets the second one.
    final queue = [_user('ana@nubi.app'), _user('beto@nubi.app')];

    final container = ProviderContainer(
      overrides: [
        nubiDatabaseProvider.overrideWith(testDatabase),
        prefsStorageProvider.overrideWithValue(PrefsStorage(prefs)),
        currentUserProvider.overrideWith((ref) async => queue.removeAt(0)),
      ],
    );
    addTearDown(container.dispose);

    final session = container.read(sessionControllerProvider.notifier);

    session.markSignedIn();
    expect((await container.read(currentUserProvider.future)).email,
        'ana@nubi.app');

    session.markSignedOut();
    session.markSignedIn();

    expect((await container.read(currentUserProvider.future)).email,
        'beto@nubi.app');
  });

  test('a repeated status is a no-op, so the reset cannot loop', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    var builds = 0;
    final container = ProviderContainer(
      overrides: [
        nubiDatabaseProvider.overrideWith(testDatabase),
        prefsStorageProvider.overrideWithValue(PrefsStorage(prefs)),
        currentUserProvider.overrideWith((ref) async {
          builds++;
          return _user('ana@nubi.app');
        }),
      ],
    );
    addTearDown(container.dispose);

    final session = container.read(sessionControllerProvider.notifier);
    session.markSignedIn();
    await container.read(currentUserProvider.future);
    expect(builds, 1);

    // What a still-mounted screen does after the first sign-out: refetch, 401,
    // and the interceptor marks signed out again.
    session.markSignedOut();
    session.markSignedOut();
    session.markSignedOut();

    expect(container.read(sessionControllerProvider), SessionStatus.signedOut);
    expect(builds, 1, reason: 'nothing should refetch while signed out');
  });
}
