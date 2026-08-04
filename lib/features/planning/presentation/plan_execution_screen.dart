import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/icons/nubi_icons.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_progress_bar.dart';
import '../data/models/monthly_plan.dart';
import '../data/plans_api.dart';

class PlanExecutionScreen extends ConsumerWidget {
  const PlanExecutionScreen({
    super.key,
    required this.year,
    required this.month,
  });

  final int year;
  final int month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async =
        ref.watch(planExecutionProvider((year: year, month: month)));
    final iso = '$year-${month.toString().padLeft(2, '0')}-01';
    final m = Dates.monthName(iso);

    return Scaffold(
      appBar: NubiAppBar(
          title: 'Plan vs. real · ${m[0].toUpperCase()}${m.substring(1)}'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(NubiSpace.xl),
                child: Text(
                  'No pudimos cargar la comparación',
                  style: context.text.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            data: (x) => x == null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(NubiSpace.xl),
                      child: Text(
                        'Este mes no tiene planificación que comparar',
                        style: context.text.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : ListView(
              padding: const EdgeInsets.all(NubiSpace.lg),
              children: [
                _ComparisonCard(
                  label: 'Ingresos',
                  comparison: x.income,
                  color: context.nubi.income,

                  overIsGood: true,
                ),
                const SizedBox(height: NubiSpace.md),
                _ComparisonCard(
                  label: 'Gastos',
                  comparison: x.expense,
                  color: context.nubi.expense,
                  overIsGood: false,
                ),
                const SizedBox(height: NubiSpace.md),
                _ComparisonCard(
                  label: 'Ahorro',
                  comparison: x.savings,
                  color: context.nubi.gold,
                  overIsGood: true,
                ),
                if (x.byCategory.isNotEmpty) ...[
                  const SizedBox(height: NubiSpace.lg),
                  Text('Por categoría', style: context.text.titleMedium),
                  const SizedBox(height: NubiSpace.xs),
                  for (final c in x.byCategory) _CategoryRow(item: c),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ComparisonCard extends StatelessWidget {
  const _ComparisonCard({
    required this.label,
    required this.comparison,
    required this.color,
    required this.overIsGood,
  });

  final String label;
  final PlanComparison comparison;
  final Color color;
  final bool overIsGood;

  @override
  Widget build(BuildContext context) {
    final pct = comparison.achievementPercent;
    final over = comparison.deviation > 0;
    final good = over == overIsGood;

    return NubiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: context.text.titleSmall)),
              Text(

                pct == null ? '—' : Money.percent(pct, decimals: 0),
                style: context.text.titleMedium?.copyWith(color: color),
              ),
            ],
          ),
          const SizedBox(height: NubiSpace.xs),
          NubiProgressBar(
            value: pct == null ? 0 : (pct / 100),
          ),
          const SizedBox(height: NubiSpace.sm),
          Row(
            children: [
              Expanded(
                child: _Cell(
                    label: 'Planeado',
                    value: Money.format(comparison.expected)),
              ),
              Expanded(
                child: _Cell(
                    label: 'Real', value: Money.format(comparison.actual)),
              ),
              Expanded(
                child: _Cell(
                  label: 'Diferencia',
                  value: Money.signed(comparison.deviation),
                  color: comparison.deviation == 0
                      ? null
                      : (good ? context.nubi.positive : context.nubi.negative),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.text.bodySmall),
        const SizedBox(height: 2),
        Text(
          value,
          style: context.text.titleSmall?.copyWith(color: color),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.item});
  final CategoryComparison item;

  @override
  Widget build(BuildContext context) {
    final pct = item.achievementPercent;

    final over = item.deviation > 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.sm),
      child: Row(
        children: [
          Icon(NubiIcons.resolve(item.categoryIcon),
              color: ColorHex.parse(item.categoryColor)),
          const SizedBox(width: NubiSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.categoryName, style: context.text.bodyLarge),
                Text(
                  '${Money.format(item.actual)} de ${Money.format(item.expected)}',
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                pct == null ? '—' : Money.percent(pct, decimals: 0),
                style: context.text.titleSmall,
              ),
              if (item.deviation != 0)
                Text(
                  Money.signed(item.deviation),
                  style: context.text.bodySmall?.copyWith(
                    color:
                        over ? context.nubi.negative : context.nubi.positive,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}