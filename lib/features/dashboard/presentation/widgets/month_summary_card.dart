import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/nubi_card.dart';
import '../../data/models/dashboard_response.dart';
import 'section_header.dart';

class MonthSummaryCard extends StatelessWidget {
  const MonthSummaryCard({super.key, required this.month, required this.onSeeAll});

  final PeriodSummary month;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return NubiCard(
      child: Column(
        children: [
          SectionHeader(
            title: 'Resumen del mes',
            actionLabel: 'Ver todo',
            onAction: onSeeAll,
          ),
          const SizedBox(height: NubiSpace.md),
          _Row(
            icon: PhosphorIconsFill.arrowCircleDown,
            color: context.nubi.positive,
            label: 'Ingresos',
            amount: Money.format(month.income),
          ),
          const SizedBox(height: NubiSpace.sm),
          _Row(
            icon: PhosphorIconsFill.arrowCircleUp,
            color: context.nubi.negative,
            label: 'Gastos',
            amount: Money.format(month.expense),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.color,
    required this.label,
    required this.amount,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: NubiIconSize.md),
        const SizedBox(width: NubiSpace.sm),
        Expanded(child: Text(label, style: context.text.bodyLarge)),
        Text(
          amount,
          style: context.text.titleMedium?.copyWith(color: color),
        ),
      ],
    );
  }
}