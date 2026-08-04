import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../../core/theme/nubi_colors.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/nubi_card.dart';
import '../../../../core/widgets/nubi_icon_badge.dart';
import '../../../../core/widgets/nubi_progress_bar.dart';
import '../../../../core/widgets/nubi_tag.dart';
import '../../data/models/dashboard_response.dart';

class BudgetSummaryCard extends StatelessWidget {
  const BudgetSummaryCard({
    super.key,
    required this.budget,
    required this.monthName,
    required this.onCreate,
    required this.onTap,
  });

  final BudgetProgress? budget;
  final String monthName;
  final VoidCallback onCreate;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final b = budget;
    if (b == null) return _empty(context);

    final (tone, gradient) = switch (b.status) {
      'EXCEEDED' => (NubiTagTone.negative, const LinearGradient(colors: [NubiColors.error, NubiColors.secondary])),
      'WARNING' => (NubiTagTone.warning, const LinearGradient(colors: [NubiColors.warning, NubiColors.secondary])),
      _ => (NubiTagTone.positive, const LinearGradient(colors: [NubiColors.success, NubiColors.accent])),
    };

    return NubiCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Presupuesto de $monthName', style: context.text.titleMedium),
              ),
              if (b.hasOverall)
                NubiTag(
                  label: Money.percent(b.usedPercent!.clamp(0, 999).toDouble(),
                      decimals: 0),
                  tone: tone,
                ),
            ],
          ),
          const SizedBox(height: NubiSpace.xs),

          if (b.hasOverall) ...[
            Text(
              '${Money.format(b.spent!)} de ${Money.format(b.limitAmount!)}',
              style: context.text.bodySmall,
            ),
            const SizedBox(height: NubiSpace.sm),
            NubiProgressBar(value: b.usedPercent! / 100, gradient: gradient),
          ] else
            Text(
              b.exceededCategories > 0
                  ? '${b.exceededCategories} ${b.exceededCategories == 1 ? 'categoría excedida' : 'categorías excedidas'}'
                  : 'Vas al día con tus límites por categoría',
              style: context.text.bodySmall?.copyWith(
                color: b.exceededCategories > 0
                    ? context.nubi.negative
                    : context.colors.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }

  Widget _empty(BuildContext context) {
    return NubiCard(
      onTap: onCreate,
      child: Row(
        children: [
          NubiIconBadge(
            icon: PhosphorIconsRegular.wallet,
            color: NubiColors.primary,
            size: 48,
          ),
          const SizedBox(width: NubiSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Crea tu presupuesto', style: context.text.titleMedium),
                const SizedBox(height: NubiSpace.xxs),
                Text(
                  'Define cuánto gastar este mes y te avisamos si te pasas.',
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: NubiSpace.xs),
          Icon(
            PhosphorIconsRegular.caretRight,
            size: NubiIconSize.md,
            color: context.colors.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}