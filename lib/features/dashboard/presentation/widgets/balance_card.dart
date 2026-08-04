import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/nubi_card.dart';
import '../../data/models/dashboard_response.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key, required this.balance, required this.month});

  final BalanceSummary balance;
  final PeriodSummary month;

  @override
  Widget build(BuildContext context) {

    final change = month.vsPrevious?.incomeChangePercent;
    final negative = balance.current < 0;
    final ink = context.colors.onPrimary;

    return NubiCard(
      gradient: context.nubi.gradientBalance,
      padding: const EdgeInsets.all(NubiSpace.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Balance total',
                  style: context.text.bodyMedium
                      ?.copyWith(color: ink.withValues(alpha: 0.75)),
                ),
              ),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: ink.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(NubiRadius.sm),
                ),
                child: Icon(PhosphorIconsFill.wallet, size: 18, color: ink),
              ),
            ],
          ),
          const SizedBox(height: NubiSpace.sm),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              Money.format(balance.current),
              maxLines: 1,
              style: context.text.displaySmall?.copyWith(
                color: ink,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,

                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(height: NubiSpace.sm),
          if (negative)
            _Pill(
              icon: PhosphorIconsFill.warning,
              label: 'En negativo. ¿Te falta registrar algún ingreso?',
            )
          else if (change != null)
            _Pill(
              icon: change >= 0
                  ? PhosphorIconsFill.trendUp
                  : PhosphorIconsFill.trendDown,
              label: '${Money.percent(change)} vs el mes pasado',
            )
          else
            Text(
              'Tu dinero disponible hoy',
              style: context.text.bodySmall
                  ?.copyWith(color: ink.withValues(alpha: 0.75)),
            ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ink = context.colors.onPrimary;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: NubiSpace.sm,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: ink.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(NubiRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: ink),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: context.text.labelMedium?.copyWith(color: ink),
            ),
          ),
        ],
      ),
    );
  }
}