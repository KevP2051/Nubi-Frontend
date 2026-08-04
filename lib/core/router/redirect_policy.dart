import '../session/session_controller.dart';
import 'routes.dart';

String? resolveRedirect({
  required SessionStatus status,
  required String location,
  required bool onboardingSeen,
}) {
  final isSplash = location == NubiRoutes.splash;
  final isOnboarding = location == NubiRoutes.onboarding;
  final isAuth = location == NubiRoutes.login ||
      location == NubiRoutes.register ||
      location == NubiRoutes.forgotPassword ||
      location == NubiRoutes.resetPassword ||
      location == NubiRoutes.verifyEmail ||
      isOnboarding;

  switch (status) {
    case SessionStatus.unknown:
      return isSplash ? null : NubiRoutes.splash;

    case SessionStatus.signedOut:
      if (!onboardingSeen) {
        return isOnboarding ? null : NubiRoutes.onboarding;
      }
      if (isOnboarding) return NubiRoutes.login;
      return isAuth ? null : NubiRoutes.login;

    case SessionStatus.signedIn:
      return (isAuth || isSplash) ? NubiRoutes.home : null;
  }
}