import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../data/models/report.dart';

class MonthlyBars extends StatelessWidget {
  const MonthlyBars({super.key, required this.comparison});

  final MonthlyComparison comparison;

  @override
  Widget build(BuildContext context) {
    final months = comparison.months;
    if (months.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: NubiSpace.lg),
        child: Text('Sin datos para estos meses',
            style: context.text.bodyMedium, textAlign: TextAlign.center),
      );
    }

    final maxValue = months
        .map((m) => m.income > m.expense ? m.income : m.expense)
        .reduce((a, b) => a > b ? a : b);
    final labelEvery = (months.length / 6).ceil();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,

              maxY: maxValue <= 0 ? 1 : maxValue * 1.15,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                leftTitles:
                    const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 28,
                    getTitlesWidget: (value, meta) {
                      final i = value.toInt();
                      if (i < 0 || i >= months.length) {
                        return const SizedBox.shrink();
                      }
                      if (i % labelEvery != 0 && i != months.length - 1) {
                        return const SizedBox.shrink();
                      }

                      final parts = months[i].label.split('-');
                      return SideTitleWidget(
                        meta: meta,
                        child: Text(
                          parts.length == 2 ? parts[1] : months[i].label,
                          style: context.text.labelSmall,
                        ),
                      );
                    },
                  ),
                ),
              ),
              barGroups: [
                for (var i = 0; i < months.length; i++)
                  BarChartGroupData(
                    x: i,
                    barsSpace: 2,
                    barRods: [
                      BarChartRodData(
                        toY: months[i].income,
                        color: context.nubi.income,
                        width: 6,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      BarChartRodData(
                        toY: months[i].expense,
                        color: context.nubi.expense,
                        width: 6,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: NubiSpace.sm),
        Row(
          children: [
            _Swatch(color: context.nubi.income, label: 'Ingresos'),
            const SizedBox(width: NubiSpace.md),
            _Swatch(color: context.nubi.expense, label: 'Gastos'),
          ],
        ),
        const Divider(height: NubiSpace.lg),
        Text('Medias del período', style: context.text.titleSmall),
        const SizedBox(height: NubiSpace.xs),
        _AverageRow(
            label: 'Ingreso medio',
            value: Money.format(comparison.averages.income)),
        _AverageRow(
            label: 'Gasto medio',
            value: Money.format(comparison.averages.expense)),
        _AverageRow(
            label: 'Neto medio', value: Money.format(comparison.averages.net)),
        _AverageRow(
          label: 'Tasa de ahorro',

          value: comparison.averages.savingsRate == null
              ? 'Sin ingresos'
              : Money.percent(comparison.averages.savingsRate!),
          hint: (comparison.averages.savingsRate ?? 0) < 0
              ? 'Gastas más de lo que entra'
              : null,
        ),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: NubiSpace.xxs),
        Text(label, style: context.text.bodySmall),
      ],
    );
  }
}

class _AverageRow extends StatelessWidget {
  const _AverageRow({required this.label, required this.value, this.hint});
  final String label;
  final String value;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.xxs),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.text.bodyMedium),
                if (hint != null)
                  Text(hint!,
                      style: context.text.bodySmall
                          ?.copyWith(color: context.nubi.negative)),
              ],
            ),
          ),
          Text(value, style: context.text.titleSmall),
        ],
      ),
    );
  }
}