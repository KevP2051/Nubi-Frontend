import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/nubi_avatar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_dialog.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_pressable.dart';
import '../../../core/widgets/nubi_skeleton.dart';
import '../../auth/application/auth_controller.dart';
import '../../goals/data/goals_api.dart';
import '../../goals/data/models/savings_goal.dart';
import '../../user/data/user_api.dart';

class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showNubiConfirm(
      context: context,
      title: 'Cerrar sesión',
      message: '¿Seguro que quieres salir de tu cuenta?',
      confirmLabel: 'Cerrar sesión',
      destructive: true,
    );
    if (!confirmed) return;
    await ref.read(authControllerProvider).logout();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return NubiGradientBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
              NubiSpace.lg, NubiSpace.xl, NubiSpace.lg, NubiSpace.xl),
          children: [
            Row(
              children: [
                Expanded(child: Text('Perfil', style: context.text.headlineSmall)),
                _IconButton(
                  icon: PhosphorIconsRegular.gear,
                  onTap: () => context.push(NubiRoutes.settings),
                ),
              ],
            ),
            const SizedBox(height: NubiSpace.xl),
            user.when(
              loading: () => const _ProfileHeader(name: 'Tu cuenta', email: ''),
              error: (_, _) => const _ProfileHeader(name: 'Tu cuenta', email: ''),
              data: (u) =>
                  _ProfileHeader(name: u.fullName, email: u.email, initial: u.initial),
            ),
            const SizedBox(height: NubiSpace.xl),
            const _StatsCard(),
            const SizedBox(height: NubiSpace.lg),
            _MenuCard(
              items: [
                _MenuItem(PhosphorIconsRegular.squaresFour, 'Categorías',
                    () => context.push(NubiRoutes.categories)),

                _MenuItem(PhosphorIconsRegular.arrowsClockwise, 'Recurrentes',
                    () => context.push(NubiRoutes.recurring)),
                _MenuItem(PhosphorIconsRegular.chartPieSlice, 'Reportes',
                    () => context.push(NubiRoutes.reports)),
                _MenuItem(PhosphorIconsRegular.gear, 'Configuración',
                    () => context.push(NubiRoutes.settings)),
              ],
            ),
            const SizedBox(height: NubiSpace.xl),
            NubiButton(
              label: 'Cerrar sesión',
              variant: NubiButtonVariant.secondary,
              onPressed: () => _logout(context, ref),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return NubiPressable(
      onTap: onTap,
      borderRadius: BorderRadius.circular(NubiRadius.pill),
      child: Padding(
        padding: const EdgeInsets.all(NubiSpace.xxs),
        child: Icon(icon, size: 26, color: context.colors.onSurface),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.name, required this.email, this.initial = '?'});

  final String name;
  final String email;
  final String initial;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NubiAvatar(initial: initial, size: 96),
        const SizedBox(height: NubiSpace.md),
        Text(
          name,
          style: context.text.titleLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (email.isNotEmpty) ...[
          const SizedBox(height: NubiSpace.xxs),
          Text(
            email,
            style: context.text.bodySmall
                ?.copyWith(color: context.colors.onSurfaceVariant),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }
}

class _StatsCard extends ConsumerWidget {
  const _StatsCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider);
    return NubiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Estadísticas', style: context.text.titleMedium),
          const SizedBox(height: NubiSpace.md),
          goals.when(
            loading: () => const NubiSkeleton(height: 96, radius: NubiRadius.sm),
            error: (_, _) => Text('No pudimos cargar tus estadísticas',
                style: context.text.bodySmall),
            data: (list) => _grid(context, list),
          ),
        ],
      ),
    );
  }

  Widget _grid(BuildContext context, List<SavingsGoal> goals) {
    final active = goals.where((g) => g.isActive).length;
    final done = goals.where((g) => g.isCompleted).length;
    final saved = goals.fold<double>(0, (s, g) => s + g.currentAmount);
    final target = goals.fold<double>(0, (s, g) => s + g.targetAmount);
    return Column(
      children: [
        Row(
          children: [
            _Stat(label: 'Metas activas', value: '$active'),
            const SizedBox(width: NubiSpace.sm),
            _Stat(label: 'Metas cumplidas', value: '$done'),
          ],
        ),
        const SizedBox(height: NubiSpace.sm),
        Row(
          children: [
            _Stat(
              label: 'Ahorrado',
              value: Money.format(saved),
              color: NubiColors.success,
            ),
            const SizedBox(width: NubiSpace.sm),
            _Stat(label: 'Objetivo total', value: Money.format(target)),
          ],
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.color});
  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(NubiSpace.md),
        decoration: BoxDecoration(
          color: (color ?? context.colors.onSurface).withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(NubiRadius.sm),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: context.text.bodySmall
                  ?.copyWith(color: context.colors.onSurfaceVariant),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: NubiSpace.xxs),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: context.text.titleMedium?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem {
  const _MenuItem(this.icon, this.label, this.onTap);
  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.items});
  final List<_MenuItem> items;

  @override
  Widget build(BuildContext context) {
    return NubiCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              Divider(height: 1, indent: 56, color: context.colors.outline),
            _MenuRow(item: items[i]),
          ],
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.item});
  final _MenuItem item;

  @override
  Widget build(BuildContext context) {
    return NubiPressable(
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: NubiSpace.md, vertical: NubiSpace.md),
        child: Row(
          children: [
            Icon(item.icon, size: NubiIconSize.lg, color: NubiColors.primary),
            const SizedBox(width: NubiSpace.md),
            Expanded(child: Text(item.label, style: context.text.bodyLarge)),
            Icon(PhosphorIconsRegular.caretRight,
                size: NubiIconSize.sm, color: context.colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}