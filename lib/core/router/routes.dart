class NubiRoutes {
  const NubiRoutes._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const verifyEmail = '/verify-email';
  static const forgotPassword = '/forgot-password';
  static const resetPassword = '/reset-password';

  static const home = '/home';
  static const transactions = '/transactions';
  static const goals = '/goals';
  static const more = '/more';

  static const transactionNew = '/transaction/new';
  static String transactionDetail(String id) => '/transaction/$id';
  static String transactionEdit(String id) => '/transaction/$id/edit';

  static const categories = '/categories';
  static const categoryNew = '/category/new';
  static String categoryEdit(String id) => '/category/$id/edit';

  static const month = '/month';

  static const goalNew = '/goal/new';
  static String goalDetail(String id) => '/goal/$id';
  static String goalEdit(String id) => '/goal/$id/edit';

  static const planNew = '/plan/new';
  static String planEdit(int year, int month) => '/plan/$year/$month/edit';
  static String planExecution(int year, int month) =>
      '/plan/$year/$month/execution';

  static const templates = '/templates';
  static const templateNew = '/template/new';
  static String templateDetail(String id) => '/template/$id';
  static String templateEdit(String id) => '/template/$id/edit';
  static String templateApply(String id) => '/template/$id/apply';

  static const recurring = '/recurring';
  static const recurringNew = '/recurring/new';
  static const recurringPending = '/recurring/pending';
  static String recurringDetail(String id) => '/recurring/$id';
  static String recurringEdit(String id) => '/recurring/$id/edit';

  static const reports = '/reports';

  static const settings = '/settings';
  static const profile = '/profile';
  static const changePassword = '/change-password';
  static const notifications = '/notifications';
  static const notificationPreferences = '/notifications/preferences';

  static const chat = '/chat';
}