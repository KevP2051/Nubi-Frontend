import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/icons/nubi_icons.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/color_hex.dart';
import '../../../../core/utils/formatters.dart';
import '../../data/models/report.dart';

class CategoryDonut extends StatelessWidget {
  const CategoryDonut({super.key, required this.breakdown});

  final CategoryBreakdown breakdown;

  @override
  Widget build(BuildContext context) {
    final slices = breakdown.categories;
    if (slices.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: NubiSpace.lg),
        child: Text('Sin movimientos en este rango',
            style: context.text.bodyMedium, textAlign: TextAlign.center),
      );
    }

    final shown = slices.take(6).toList();
    final rest = slices.skip(6).toList();
    final restTotal = rest.fold<double>(0, (sum, s) => sum + s.total);
    final restPercent = rest.fold<double>(0, (sum, s) => sum + s.percent);

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 58,
                  sections: [
                    for (final s in shown)
                      PieChartSectionData(
                        value: s.total,
                        color: ColorHex.parse(s.color),
                        radius: 26,
                        showTitle: false,
                      ),
                    if (rest.isNotEmpty)
                      PieChartSectionData(
                        value: restTotal,
                        color: context.colors.outlineVariant,
                        radius: 26,
                        showTitle: false,
                      ),
                  ],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Total', style: context.text.bodySmall),
                  Text(Money.format(breakdown.total),
                      style: context.text.titleMedium),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: NubiSpace.md),
        for (final s in shown) _LegendRow(slice: s),
        if (rest.isNotEmpty)
          _PlainLegendRow(
            color: context.colors.outlineVariant,
            name: 'Otras ${rest.length}',
            total: restTotal,
            percent: restPercent,
          ),
      ],
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({required this.slice});
  final CategorySlice slice;

  @override
  Widget build(BuildContext context) {
    final color = ColorHex.parse(slice.color);
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.sm),
      child: Row(
        children: [
          Icon(NubiIcons.resolve(slice.icon), color: color, size: NubiIconSize.md),
          const SizedBox(width: NubiSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(slice.name, style: context.text.bodyLarge),
                Text(
                  '${slice.transactionCount} '
                  '${slice.transactionCount == 1 ? "movimiento" : "movimientos"} '
                  '· media ${Money.format(slice.average)}',
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(Money.format(slice.total), style: context.text.titleSmall),
              Text(Money.percent(slice.percent), style: context.text.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlainLegendRow extends StatelessWidget {
  const _PlainLegendRow({
    required this.color,
    required this.name,
    required this.total,
    required this.percent,
  });

  final Color color;
  final String name;
  final double total;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.sm),
      child: Row(
        children: [
          Container(
            width: NubiIconSize.md,
            height: NubiIconSize.md,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: NubiSpace.sm),
          Expanded(child: Text(name, style: context.text.bodyLarge)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(Money.format(total), style: context.text.titleSmall),
              Text(Money.percent(percent), style: context.text.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}