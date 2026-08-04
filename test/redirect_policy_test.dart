import 'package:flutter_test/flutter_test.dart';

import 'package:nubi/core/router/redirect_policy.dart';
import 'package:nubi/core/router/routes.dart';
import 'package:nubi/core/session/session_controller.dart';

/// Every failure mode of this function is "the user is stuck on a screen with
/// no way out" — the splash already shipped that bug once. These assert the
/// exits exist, not just the happy paths.
void main() {
  String? redirect(SessionStatus status, String location,
          {bool onboardingSeen = true}) =>
      resolveRedirect(
          status: status, location: location, onboardingSeen: onboardingSeen);

  group('unknown session', () {
    test('pins to the splash from anywhere else', () {
      expect(redirect(SessionStatus.unknown, NubiRoutes.home),
          NubiRoutes.splash);
      expect(redirect(SessionStatus.unknown, NubiRoutes.login),
          NubiRoutes.splash);
    });

    test('lets the splash itself render, or nothing could bootstrap', () {
      expect(redirect(SessionStatus.unknown, NubiRoutes.splash), isNull);
    });
  });

  group('signed out, onboarding not seen', () {
    test('sends everywhere to the onboarding', () {
      expect(redirect(SessionStatus.signedOut, NubiRoutes.login,
              onboardingSeen: false),
          NubiRoutes.onboarding);
      expect(redirect(SessionStatus.signedOut, NubiRoutes.home,
              onboardingSeen: false),
          NubiRoutes.onboarding);
    });

    test('lets the onboarding itself render — otherwise it loops forever', () {
      expect(
        redirect(SessionStatus.signedOut, NubiRoutes.onboarding,
            onboardingSeen: false),
        isNull,
      );
    });
  });

  group('signed out, onboarding seen', () {
    test('finishing it leads to login and never back', () {
      expect(redirect(SessionStatus.signedOut, NubiRoutes.onboarding),
          NubiRoutes.login);
    });

    test('auth screens stay reachable', () {
      for (final route in [
        NubiRoutes.login,
        NubiRoutes.register,
        NubiRoutes.forgotPassword,
        NubiRoutes.resetPassword,
        NubiRoutes.verifyEmail,
      ]) {
        expect(redirect(SessionStatus.signedOut, route), isNull,
            reason: '$route should be reachable while signed out');
      }
    });

    test('protected routes bounce to login', () {
      expect(redirect(SessionStatus.signedOut, NubiRoutes.home),
          NubiRoutes.login);
      expect(redirect(SessionStatus.signedOut, NubiRoutes.reports),
          NubiRoutes.login);
    });
  });

  group('signed in', () {
    test('auth screens and splash hand over to home', () {
      expect(redirect(SessionStatus.signedIn, NubiRoutes.login),
          NubiRoutes.home);
      expect(redirect(SessionStatus.signedIn, NubiRoutes.splash),
          NubiRoutes.home);
      // Even with the flag unset: a signed-in user has no business in the intro.
      expect(
        redirect(SessionStatus.signedIn, NubiRoutes.onboarding,
            onboardingSeen: false),
        NubiRoutes.home,
      );
    });

    test('leaves the rest of the app alone', () {
      expect(redirect(SessionStatus.signedIn, NubiRoutes.home), isNull);
      expect(redirect(SessionStatus.signedIn, NubiRoutes.settings), isNull);
      expect(redirect(SessionStatus.signedIn, NubiRoutes.recurring), isNull);
    });
  });
}
