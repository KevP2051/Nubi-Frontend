import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/ai/presentation/chat_screen.dart';
import '../../features/auth/presentation/forgot_password_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/reset_password_screen.dart';
import '../../features/auth/presentation/verify_email_screen.dart';
import '../../features/categories/data/models/category.dart';
import '../../features/categories/presentation/categories_screen.dart';
import '../../features/categories/presentation/category_form_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/goals/data/models/savings_goal.dart';
import '../../features/goals/presentation/goal_detail_screen.dart';
import '../../features/goals/presentation/goal_form_screen.dart';
import '../../features/goals/presentation/goals_screen.dart';
import '../../features/transactions/data/models/transaction.dart';
import '../../features/transactions/presentation/transaction_detail_screen.dart';
import '../../features/transactions/presentation/transaction_form_screen.dart';
import '../../features/month/presentation/month_screen.dart';
import '../../features/more/presentation/more_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/planning/data/models/monthly_plan.dart';
import '../../features/planning/presentation/plan_execution_screen.dart';
import '../../features/planning/presentation/plan_form_screen.dart';
import '../../features/templates/data/models/template.dart';
import '../../features/templates/presentation/template_apply_screen.dart';
import '../../features/templates/presentation/template_detail_screen.dart';
import '../../features/templates/presentation/template_form_screen.dart';
import '../../features/templates/presentation/templates_screen.dart';
import '../../features/recurring/data/models/recurring_transaction.dart';
import '../../features/recurring/presentation/pending_occurrences_screen.dart';
import '../../features/recurring/presentation/recurring_detail_screen.dart';
import '../../features/recurring/presentation/recurring_form_screen.dart';
import '../../features/recurring/presentation/recurring_screen.dart';
import '../../features/reports/presentation/reports_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/settings/presentation/change_password_screen.dart';
import '../../features/settings/presentation/notification_preferences_screen.dart';
import '../../features/settings/presentation/profile_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/transactions/presentation/transactions_screen.dart';
import '../../features/shell/main_shell.dart';
import '../theme/nubi_motion.dart';
import '../session/session_controller.dart';
import '../storage/prefs_storage.dart';
import '../widgets/nubi_gradient_background.dart';
import 'redirect_policy.dart';
import 'routes.dart';

class _RouterRefresh extends ChangeNotifier {
  _RouterRefresh(Ref ref) {
    ref.listen<SessionStatus>(
        sessionControllerProvider, (previous, next) => notifyListeners());
  }
}

CustomTransitionPage<void> _authPage(Widget child) {
  return CustomTransitionPage<void>(
    child: child,
    transitionDuration: NubiDuration.medium,
    reverseTransitionDuration: NubiDuration.medium,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      if (MediaQuery.disableAnimationsOf(context)) return child;
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: const Interval(0.35, 1, curve: NubiCurves.easeOut),
        ),
        child: FadeTransition(
          opacity: Tween<double>(begin: 1, end: 0).animate(
            CurvedAnimation(
              parent: secondaryAnimation,
              curve: const Interval(0, 0.35, curve: NubiCurves.easeInOut),
            ),
          ),
          child: child,
        ),
      );
    },
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefresh(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: NubiRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) => resolveRedirect(
      status: ref.read(sessionControllerProvider),
      location: state.matchedLocation,
      onboardingSeen: ref.read(prefsStorageProvider).readOnboardingSeen(),
    ),
    routes: [
      GoRoute(
        path: NubiRoutes.splash,
        builder: (_, _) => const SplashScreen(),
      ),
      GoRoute(
        path: NubiRoutes.onboarding,
        builder: (_, _) => const OnboardingScreen(),
      ),

      ShellRoute(
        builder: (_, _, child) => NubiGradientBackground(
          backdrop: NubiBackdrop.blobs,
          child: child,
        ),
        routes: [
          GoRoute(
            path: NubiRoutes.login,
            pageBuilder: (_, _) => _authPage(const LoginScreen()),
          ),
          GoRoute(
            path: NubiRoutes.register,
            pageBuilder: (_, _) => _authPage(const RegisterScreen()),
          ),
          GoRoute(
            path: NubiRoutes.forgotPassword,
            pageBuilder: (_, _) => _authPage(const ForgotPasswordScreen()),
          ),
          GoRoute(
            path: NubiRoutes.resetPassword,
            pageBuilder: (_, state) => _authPage(ResetPasswordScreen(
                email: state.uri.queryParameters['email'])),
          ),
          GoRoute(
            path: NubiRoutes.verifyEmail,
            pageBuilder: (_, state) => _authPage(
                VerifyEmailScreen(email: state.uri.queryParameters['email'])),
          ),
        ],
      ),

      GoRoute(
        path: NubiRoutes.transactionNew,
        builder: (_, _) => const TransactionFormScreen(),
      ),
      GoRoute(
        path: '/transaction/:id/edit',
        builder: (_, state) =>
            TransactionFormScreen(initial: state.extra as TransactionResponse?),
      ),
      GoRoute(
        path: '/transaction/:id',
        builder: (_, state) =>
            TransactionDetailScreen(tx: state.extra! as TransactionResponse),
      ),
      GoRoute(path: NubiRoutes.categories, builder: (_, _) => const CategoriesScreen()),
      GoRoute(path: NubiRoutes.categoryNew, builder: (_, _) => const CategoryFormScreen()),
      GoRoute(
        path: '/category/:id/edit',
        builder: (_, state) => CategoryFormScreen(initial: state.extra as Category?),
      ),
      GoRoute(path: NubiRoutes.goalNew, builder: (_, _) => const GoalFormScreen()),
      GoRoute(
        path: '/goal/:id/edit',
        builder: (_, state) => GoalFormScreen(initial: state.extra as SavingsGoal?),
      ),
      GoRoute(
        path: '/goal/:id',
        builder: (_, state) => GoalDetailScreen(initial: state.extra! as SavingsGoal),
      ),

      GoRoute(
        path: NubiRoutes.planNew,
        builder: (_, state) => PlanFormScreen(period: state.extra as DateTime?),
      ),
      GoRoute(
        path: '/plan/:year/:month/edit',
        builder: (_, state) =>
            PlanFormScreen(initial: state.extra as MonthlyPlan?),
      ),
      GoRoute(
        path: '/plan/:year/:month/execution',
        builder: (_, state) => PlanExecutionScreen(
          year: int.parse(state.pathParameters['year']!),
          month: int.parse(state.pathParameters['month']!),
        ),
      ),

      GoRoute(path: NubiRoutes.chat, builder: (_, _) => const ChatScreen()),

      GoRoute(
          path: NubiRoutes.templates, builder: (_, _) => const TemplatesScreen()),
      GoRoute(
          path: NubiRoutes.templateNew,
          builder: (_, _) => const TemplateFormScreen()),
      GoRoute(
        path: '/template/:id',
        builder: (_, state) =>
            TemplateDetailScreen(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/template/:id/edit',
        builder: (_, state) =>
            TemplateFormScreen(initial: state.extra as Template?),
      ),
      GoRoute(
        path: '/template/:id/apply',
        builder: (_, state) =>
            TemplateApplyScreen(id: state.pathParameters['id']!),
      ),

      GoRoute(
          path: NubiRoutes.recurring, builder: (_, _) => const RecurringScreen()),
      GoRoute(
          path: NubiRoutes.recurringNew,
          builder: (_, _) => const RecurringFormScreen()),
      GoRoute(
          path: NubiRoutes.recurringPending,
          builder: (_, _) => const PendingOccurrencesScreen()),
      GoRoute(
        path: '/recurring/:id',
        builder: (_, state) =>
            RecurringDetailScreen(id: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/recurring/:id/edit',
        builder: (_, state) =>
            RecurringFormScreen(initial: state.extra as RecurringTransaction?),
      ),

      GoRoute(path: NubiRoutes.reports, builder: (_, _) => const ReportsScreen()),

      GoRoute(path: NubiRoutes.settings, builder: (_, _) => const SettingsScreen()),
      GoRoute(path: NubiRoutes.profile, builder: (_, _) => const ProfileScreen()),
      GoRoute(
          path: NubiRoutes.changePassword,
          builder: (_, _) => const ChangePasswordScreen()),
      GoRoute(
          path: NubiRoutes.notificationPreferences,
          builder: (_, _) => const NotificationPreferencesScreen()),
      GoRoute(
          path: NubiRoutes.notifications,
          builder: (_, _) => const NotificationsScreen()),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: NubiRoutes.home,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: DashboardScreen()),
          ),
          GoRoute(
            path: NubiRoutes.transactions,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: TransactionsScreen()),
          ),
          GoRoute(
            path: NubiRoutes.month,
            pageBuilder: (_, _) => const NoTransitionPage(child: MonthScreen()),
          ),
          GoRoute(
            path: NubiRoutes.goals,
            pageBuilder: (_, _) =>
                const NoTransitionPage(child: GoalsScreen()),
          ),
          GoRoute(
            path: NubiRoutes.more,
            pageBuilder: (_, _) => const NoTransitionPage(child: MoreScreen()),
          ),
        ],
      ),
    ],
  );
});