import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../../core/theme/nubi_colors.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/widgets/nubi_card.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({
    super.key,
    required this.onIncome,
    required this.onExpense,
    required this.onGoals,
    required this.onMore,
  });

  final VoidCallback onIncome;
  final VoidCallback onExpense;
  final VoidCallback onGoals;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final actions = [
      _Action(icon: PhosphorIconsBold.arrowDown, label: 'Ingreso', color: NubiColors.success, onTap: onIncome),
      _Action(icon: PhosphorIconsBold.arrowUp, label: 'Gasto', color: NubiColors.secondary, onTap: onExpense),
      _Action(icon: PhosphorIconsBold.target, label: 'Metas', color: NubiColors.accent, onTap: onGoals),
      _Action(icon: PhosphorIconsBold.dotsThreeOutline, label: 'Más', color: NubiColors.primary, onTap: onMore),
    ];
    return Row(
      children: [
        for (var i = 0; i < actions.length; i++) ...[
          if (i > 0) const SizedBox(width: NubiSpace.sm),
          Expanded(child: actions[i]),
        ],
      ],
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return NubiCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        vertical: NubiSpace.md,
        horizontal: NubiSpace.xs,
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.16),
            ),
            child: Icon(icon, color: color, size: NubiIconSize.lg),
          ),
          const SizedBox(height: NubiSpace.sm),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.labelMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}