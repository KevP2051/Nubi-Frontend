import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/icons/nubi_icons.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_chip.dart';
import '../../../core/widgets/nubi_empty_state.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_progress_bar.dart';
import '../data/goals_api.dart';
import '../data/models/savings_goal.dart';

class GoalsScreen extends ConsumerStatefulWidget {
  const GoalsScreen({super.key});

  @override
  ConsumerState<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends ConsumerState<GoalsScreen> {
  String _filter = 'ALL';

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(goalsProvider);

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(NubiRoutes.goalNew),
        child: const Icon(PhosphorIconsBold.plus),
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(NubiSpace.lg, NubiSpace.xl, NubiSpace.lg, NubiSpace.sm),
                child: Row(
                  children: [
                    Expanded(child: Text('Mis metas', style: context.text.headlineSmall)),
                  ],
                ),
              ),
              SizedBox(
                height: 36,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: NubiSpace.lg),
                  children: [
                    NubiChip(label: 'Todas', selected: _filter == 'ALL', onTap: () => setState(() => _filter = 'ALL')),
                    const SizedBox(width: NubiSpace.xs),
                    NubiChip(label: 'Activas', selected: _filter == 'ACTIVE', onTap: () => setState(() => _filter = 'ACTIVE')),
                    const SizedBox(width: NubiSpace.xs),
                    NubiChip(label: 'Completadas', selected: _filter == 'COMPLETED', onTap: () => setState(() => _filter = 'COMPLETED')),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.sm),
              Expanded(
                child: async.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (_, _) => Center(child: Text('No pudimos cargar tus metas', style: context.text.bodyMedium)),
                  data: (goals) {
                    final items = _filter == 'ALL' ? goals : goals.where((g) => g.status == _filter).toList();
                    if (items.isEmpty) return const _EmptyGoals();
                    return RefreshIndicator(
                      onRefresh: () async => ref.invalidate(goalsProvider),
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(NubiSpace.lg, 0, NubiSpace.lg, 96),
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: NubiSpace.md),
                        itemBuilder: (_, i) => GoalCard(goal: items[i]),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GoalCard extends StatelessWidget {
  const GoalCard({super.key, required this.goal});
  final SavingsGoal goal;

  @override
  Widget build(BuildContext context) {
    final color = ColorHex.parse(goal.color);
    final tint = color.withValues(alpha: context.isDark ? 0.18 : 0.10);
    final barFill = LinearGradient(
      colors: [color, Color.lerp(color, Colors.white, 0.25)!],
    );

    return NubiCard(
      color: tint,
      onTap: () => context.push(NubiRoutes.goalDetail(goal.id), extra: goal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.name,
                      style: context.text.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: NubiSpace.xs),
                    Text(
                      '${Money.format(goal.currentAmount)} de ${Money.format(goal.targetAmount)}',
                      style: context.text.bodySmall
                          ?.copyWith(color: context.colors.onSurfaceVariant),
                    ),
                    const SizedBox(height: NubiSpace.xxs),
                    Text(
                      goal.isCompleted
                          ? 'Lograda'
                          : Money.percent(goal.progressPercent, decimals: 0),
                      style: context.text.titleSmall
                          ?.copyWith(color: color, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: NubiSpace.md),
              NubiIconBadge(
                icon: NubiIcons.resolve(goal.icon),
                color: color,
                size: 64,
                radius: NubiRadius.card,
              ),
            ],
          ),
          const SizedBox(height: NubiSpace.md),
          NubiProgressBar(value: goal.progressPercent / 100, gradient: barFill),
        ],
      ),
    );
  }
}

class _EmptyGoals extends StatelessWidget {
  const _EmptyGoals();

  @override
  Widget build(BuildContext context) {
    return const NubiEmptyState(
      icon: PhosphorIconsRegular.target,
      title: 'Aún no tienes metas',
      message: 'Crea tu primera meta de ahorro y celebra cada avance.',
    );
  }
}