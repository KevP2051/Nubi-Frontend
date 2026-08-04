import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/mascot_view.dart';
import '../../../core/widgets/nubi_avatar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_pressable.dart';
import '../../user/data/user_api.dart';
import '../application/dashboard_controller.dart';
import '../../ai/presentation/assistant_entry_card.dart';
import '../data/models/dashboard_response.dart';
import 'widgets/balance_card.dart';
import 'widgets/budget_summary_card.dart';
import 'widgets/dashboard_skeleton.dart';
import 'widgets/month_summary_card.dart';
import 'widgets/quick_actions.dart';
import 'widgets/recent_activity_section.dart';
import 'widgets/upcoming_section.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(dashboardControllerProvider);

    return NubiGradientBackground(
      child: SafeArea(
        child: async.when(
          loading: () => const DashboardSkeleton(),
          error: (error, _) => _DashboardError(
            onRetry: () => ref.read(dashboardControllerProvider.notifier).refresh(),
          ),
          data: (data) => RefreshIndicator(
            color: NubiColors.primary,
            onRefresh: () => ref.read(dashboardControllerProvider.notifier).refresh(),
            child: _DashboardContent(data: data),
          ),
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.data});

  final DashboardResponse data;

  @override
  Widget build(BuildContext context) {
    final monthName = Dates.monthName(data.today);

    return ListView(

      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        NubiSpace.lg,
        NubiSpace.xl,
        NubiSpace.lg,
        NubiSpace.lg,
      ),
      children: [
        _Header(unread: data.unreadNotifications),
        const SizedBox(height: NubiSpace.lg),
        BalanceCard(balance: data.balance, month: data.month),
        const SizedBox(height: NubiSpace.lg),

        const AssistantEntryCard(),
        const SizedBox(height: NubiSpace.lg),
        QuickActions(
          onIncome: () => context.go(NubiRoutes.transactions),
          onExpense: () => context.go(NubiRoutes.transactions),
          onGoals: () => context.go(NubiRoutes.goals),
          onMore: () => context.go(NubiRoutes.more),
        ),
        const SizedBox(height: NubiSpace.lg),
        BudgetSummaryCard(
          budget: data.budget,
          monthName: monthName,
          onCreate: () => context.go(NubiRoutes.month),
          onTap: () => context.go(NubiRoutes.month),
        ),
        const SizedBox(height: NubiSpace.md),
        MonthSummaryCard(
          month: data.month,
          onSeeAll: () => context.go(NubiRoutes.transactions),
        ),
        const SizedBox(height: NubiSpace.lg),
        UpcomingSection(
          items: data.upcoming,
          pendingCount: data.pendingOccurrences,
        ),
        const SizedBox(height: NubiSpace.lg),
        RecentActivitySection(
          items: data.recentActivity.take(4).toList(),
          onSeeAll: () => context.go(NubiRoutes.transactions),
        ),
        const SizedBox(height: NubiSpace.lg),
      ],
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.unread});

  final int unread;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider).value;
    final name = user?.firstName;
    final base = Dates.greeting(DateTime.now());
    final greeting = name != null ? '¡$base, $name!' : '¡$base!';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NubiPressable(
          onTap: () => context.push(NubiRoutes.profile),
          borderRadius: BorderRadius.circular(NubiRadius.pill),
          child: Semantics(
            button: true,
            label: 'Tu perfil',
            child: NubiAvatar(initial: user?.initial ?? '?', size: 44),
          ),
        ),
        const SizedBox(width: NubiSpace.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting, style: context.text.headlineSmall),
              const SizedBox(height: NubiSpace.xxs),
              Text(
                'Qué bueno verte por aquí',
                style: context.text.bodyMedium
                    ?.copyWith(color: context.colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        const SizedBox(width: NubiSpace.sm),
        _BellButton(unread: unread),
      ],
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton({required this.unread});

  final int unread;

  @override
  Widget build(BuildContext context) {
    return NubiPressable(
      onTap: () => context.push(NubiRoutes.notifications),
      borderRadius: BorderRadius.circular(NubiRadius.pill),
      child: Padding(
        padding: const EdgeInsets.all(NubiSpace.xxs),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(
              PhosphorIconsRegular.bell,
              size: 28,
              color: context.colors.onSurface,
            ),
            if (unread > 0)
              Positioned(
                right: -1,
                top: -1,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: NubiColors.error,
                    shape: BoxShape.circle,
                    border: Border.all(color: context.colors.surface, width: 2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DashboardError extends StatelessWidget {
  const _DashboardError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(NubiSpace.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MascotView(mood: MascotMood.worried, size: 140),
            const SizedBox(height: NubiSpace.md),
            Text('No pudimos cargar tu resumen', style: context.text.titleLarge),
            const SizedBox(height: NubiSpace.xxs),
            Text(
              'Revisa tu conexión e inténtalo de nuevo.',
              textAlign: TextAlign.center,
              style: context.text.bodyMedium
                  ?.copyWith(color: context.colors.onSurfaceVariant),
            ),
            const SizedBox(height: NubiSpace.lg),
            NubiButton(
              label: 'Reintentar',
              icon: PhosphorIconsRegular.arrowClockwise,
              expand: false,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}