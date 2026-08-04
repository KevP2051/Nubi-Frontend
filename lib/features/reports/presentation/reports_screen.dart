import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/enums/granularity.dart';
import '../../../core/enums/transaction_type.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_chip.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_segmented_control.dart';
import '../../../core/widgets/nubi_tag.dart';
import '../data/models/report.dart';
import '../data/reports_api.dart';
import 'widgets/balance_line_chart.dart';
import 'widgets/category_donut.dart';
import 'widgets/monthly_bars.dart';

enum _Preset { thisMonth, last3, thisYear, custom }

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  _Preset _preset = _Preset.thisMonth;
  late DateTime _from;
  late DateTime _to;
  Granularity _granularity = Granularity.day;
  TransactionType _breakdownType = TransactionType.expense;

  @override
  void initState() {
    super.initState();
    _applyPreset(_Preset.thisMonth);
  }

  void _applyPreset(_Preset preset) {
    final now = DateTime.now();
    switch (preset) {
      case _Preset.thisMonth:
        _from = DateTime(now.year, now.month);
        _to = DateTime(now.year, now.month + 1, 0);
        _granularity = Granularity.day;
      case _Preset.last3:
        _from = DateTime(now.year, now.month - 2);
        _to = DateTime(now.year, now.month + 1, 0);
        _granularity = Granularity.week;
      case _Preset.thisYear:
        _from = DateTime(now.year);
        _to = DateTime(now.year, 12, 31);
        _granularity = Granularity.month;
      case _Preset.custom:
        break;
    }
    _preset = preset;
  }

  Future<void> _pickRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDateRange: DateTimeRange(start: _from, end: _to),
    );
    if (picked == null) return;
    setState(() {
      _from = picked.start;
      _to = picked.end;
      _preset = _Preset.custom;
    });
  }

  String _iso(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final range = (from: _iso(_from), to: _iso(_to));
    final breakdown = _breakdownType == TransactionType.expense
        ? ref.watch(expensesByCategoryProvider(range))
        : ref.watch(incomeByCategoryProvider(range));
    final evolution = ref.watch(balanceEvolutionProvider(
        (from: range.from, to: range.to, granularity: _granularity)));
    final comparison = ref.watch(
        monthlyComparisonProvider((year: DateTime.now().year, months: 12)));
    final trend = ref
        .watch(trendProvider((type: _breakdownType, months: 12)));

    return Scaffold(
      appBar: const NubiAppBar(title: 'Reportes'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
                NubiSpace.lg, NubiSpace.sm, NubiSpace.lg, NubiSpace.xxl),
            children: [

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    NubiChip(
                      label: 'Este mes',
                      selected: _preset == _Preset.thisMonth,
                      onTap: () =>
                          setState(() => _applyPreset(_Preset.thisMonth)),
                    ),
                    const SizedBox(width: NubiSpace.xs),
                    NubiChip(
                      label: '3 meses',
                      selected: _preset == _Preset.last3,
                      onTap: () => setState(() => _applyPreset(_Preset.last3)),
                    ),
                    const SizedBox(width: NubiSpace.xs),
                    NubiChip(
                      label: 'Este año',
                      selected: _preset == _Preset.thisYear,
                      onTap: () =>
                          setState(() => _applyPreset(_Preset.thisYear)),
                    ),
                    const SizedBox(width: NubiSpace.xs),
                    NubiChip(
                      label: 'Personalizado',
                      icon: PhosphorIconsRegular.calendarBlank,
                      selected: _preset == _Preset.custom,
                      onTap: _pickRange,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.xs),
              Text(
                '${Dates.longDate(_iso(_from))} — ${Dates.longDate(_iso(_to))}',
                style: context.text.bodySmall,
              ),
              const SizedBox(height: NubiSpace.md),

              NubiCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Por categoría', style: context.text.titleMedium),
                    const SizedBox(height: NubiSpace.sm),
                    NubiSegmentedControl<TransactionType>(
                      value: _breakdownType,
                      onChanged: (v) => setState(() => _breakdownType = v),
                      segments: const [
                        NubiSegment(
                            value: TransactionType.expense, label: 'Gastos'),
                        NubiSegment(
                            value: TransactionType.income, label: 'Ingresos'),
                      ],
                    ),
                    const SizedBox(height: NubiSpace.md),
                    breakdown.when(
                      loading: () => const _ChartLoading(),
                      error: (_, _) => const _ChartError(),
                      data: (b) => CategoryDonut(breakdown: b),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.md),

              NubiCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text('Evolución del balance',
                              style: context.text.titleMedium),
                        ),
                        DropdownButton<Granularity>(
                          value: _granularity,
                          underline: const SizedBox.shrink(),
                          items: [
                            for (final g in Granularity.values)
                              DropdownMenuItem(value: g, child: Text(g.label)),
                          ],
                          onChanged: (v) =>
                              v == null ? null : setState(() => _granularity = v),
                        ),
                      ],
                    ),
                    const SizedBox(height: NubiSpace.sm),
                    evolution.when(
                      loading: () => const _ChartLoading(),
                      error: (_, _) => const _ChartError(),
                      data: (e) => BalanceLineChart(evolution: e),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.md),

              trend.when(
                loading: () => const NubiCard(child: _ChartLoading()),
                error: (_, _) => const NubiCard(child: _ChartError()),
                data: (t) => _TrendCard(trend: t),
              ),
              const SizedBox(height: NubiSpace.md),

              NubiCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Comparación mensual',
                        style: context.text.titleMedium),
                    const SizedBox(height: NubiSpace.xxs),
                    Text('Últimos 12 meses de ${DateTime.now().year}',
                        style: context.text.bodySmall),
                    const SizedBox(height: NubiSpace.sm),
                    comparison.when(
                      loading: () => const _ChartLoading(),
                      error: (_, _) => const _ChartError(),
                      data: (c) => MonthlyBars(comparison: c),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrendCard extends StatelessWidget {
  const _TrendCard({required this.trend});
  final Trend trend;

  @override
  Widget build(BuildContext context) {
    final isExpense = trend.type == TransactionType.expense;

    final good = trend.isRising ? !isExpense : (trend.isFalling ? isExpense : true);

    final (label, tone, icon) = switch (trend.direction) {
      'RISING' => (
          'Subiendo',
          good ? NubiTagTone.positive : NubiTagTone.negative,
          PhosphorIconsRegular.trendUp,
        ),
      'FALLING' => (
          'Bajando',
          good ? NubiTagTone.positive : NubiTagTone.negative,
          PhosphorIconsRegular.trendDown,
        ),
      _ => ('Estable', NubiTagTone.neutral, PhosphorIconsRegular.minus),
    };

    return NubiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  isExpense ? 'Tendencia de gastos' : 'Tendencia de ingresos',
                  style: context.text.titleMedium,
                ),
              ),
              Icon(icon, size: NubiIconSize.md),
              const SizedBox(width: NubiSpace.xs),
              NubiTag(label: label, tone: tone),
            ],
          ),
          const SizedBox(height: NubiSpace.xs),
          Text('Media del período ${Money.format(trend.average)}',
              style: context.text.bodyMedium),
          if (trend.changePercent != null)
            Text('Variación ${Money.percent(trend.changePercent!)}',
                style: context.text.bodySmall),
          const SizedBox(height: NubiSpace.xs),
          Text(
            'Compara la media de la primera mitad del período con la de la '
            'segunda. Por debajo del 5% se considera estable: lo demás sería '
            'anunciar ruido como tendencia.',
            style: context.text.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _ChartLoading extends StatelessWidget {
  const _ChartLoading();

  @override
  Widget build(BuildContext context) => const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
}

class _ChartError extends StatelessWidget {
  const _ChartError();

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 120,
        child: Center(
          child: Text('No pudimos cargar estos datos',
              style: context.text.bodyMedium),
        ),
      );
}