import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../data/models/report.dart';

class BalanceLineChart extends StatelessWidget {
  const BalanceLineChart({super.key, required this.evolution});

  final BalanceEvolution evolution;

  @override
  Widget build(BuildContext context) {
    final points = evolution.points;
    if (points.length < 2) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: NubiSpace.lg),
        child: Text(
          'Necesitamos al menos dos puntos para dibujar la curva',
          style: context.text.bodyMedium,
          textAlign: TextAlign.center,
        ),
      );
    }

    final spots = <FlSpot>[
      for (var i = 0; i < points.length; i++)
        FlSpot(i.toDouble(), points[i].balance),
    ];
    final values = points.map((p) => p.balance).toList();
    final minY = values.reduce((a, b) => a < b ? a : b);
    final maxY = values.reduce((a, b) => a > b ? a : b);

    final pad = (maxY - minY).abs() < 1 ? (maxY.abs() * 0.1 + 1) : (maxY - minY) * 0.1;

    final labelEvery = (points.length / 5).ceil();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Saldo inicial ${Money.format(evolution.openingBalance)}',
            style: context.text.bodySmall),
        const SizedBox(height: NubiSpace.sm),
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minY: minY - pad,
              maxY: maxY + pad,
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
                      if (i < 0 || i >= points.length) {
                        return const SizedBox.shrink();
                      }
                      if (i % labelEvery != 0 && i != points.length - 1) {
                        return const SizedBox.shrink();
                      }
                      return SideTitleWidget(
                        meta: meta,
                        child: Text(
                          Dates.dayMonth(points[i].date),
                          style: context.text.labelSmall,
                        ),
                      );
                    },
                  ),
                ),
              ),
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipItems: (touched) => [
                    for (final t in touched)
                      LineTooltipItem(
                        Money.format(points[t.x.toInt()].balance),
                        context.text.labelMedium ?? const TextStyle(),
                      ),
                  ],
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  barWidth: 3,
                  color: context.nubi.positive,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    color: context.nubi.positive.withValues(alpha: 0.12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}