import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/icons/nubi_icons.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_chip.dart';
import '../../../core/widgets/nubi_empty_state.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_list_tile.dart';
import '../../../core/widgets/nubi_tag.dart';
import '../data/models/recurring_transaction.dart';
import '../data/recurring_api.dart';

enum _Filter { all, active, paused }

class RecurringScreen extends ConsumerStatefulWidget {
  const RecurringScreen({super.key});

  @override
  ConsumerState<RecurringScreen> createState() => _RecurringScreenState();
}

class _RecurringScreenState extends ConsumerState<RecurringScreen> {
  _Filter _filter = _Filter.all;

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(recurringRulesProvider);
    final pending = ref.watch(pendingOccurrencesProvider);

    return Scaffold(
      appBar: const NubiAppBar(title: 'Recurrentes'),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(NubiRoutes.recurringNew),
        child: const Icon(PhosphorIconsBold.plus),
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar tus reglas',
                  style: context.text.bodyMedium),
            ),
            data: (rules) {
              final visible = switch (_filter) {
                _Filter.all => rules,
                _Filter.active => rules.where((r) => r.active).toList(),
                _Filter.paused => rules.where((r) => !r.active).toList(),
              };
              final pendingCount =
                  pending.maybeWhen(data: (p) => p.length, orElse: () => 0);

              return ListView(
                padding: const EdgeInsets.fromLTRB(
                    NubiSpace.lg, NubiSpace.sm, NubiSpace.lg, 96),
                children: [
                  if (pendingCount > 0) ...[
                    _PendingBanner(count: pendingCount),
                    const SizedBox(height: NubiSpace.md),
                  ],
                  Row(
                    children: [
                      NubiChip(
                        label: 'Todas',
                        selected: _filter == _Filter.all,
                        onTap: () => setState(() => _filter = _Filter.all),
                      ),
                      const SizedBox(width: NubiSpace.xs),
                      NubiChip(
                        label: 'Activas',
                        selected: _filter == _Filter.active,
                        onTap: () => setState(() => _filter = _Filter.active),
                      ),
                      const SizedBox(width: NubiSpace.xs),
                      NubiChip(
                        label: 'Pausadas',
                        selected: _filter == _Filter.paused,
                        onTap: () => setState(() => _filter = _Filter.paused),
                      ),
                    ],
                  ),
                  const SizedBox(height: NubiSpace.sm),
                  if (rules.isEmpty)
                    const _EmptyRecurring()
                  else if (visible.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(NubiSpace.lg),
                      child: Text('Nada con este filtro',
                          style: context.text.bodyMedium,
                          textAlign: TextAlign.center),
                    )
                  else
                    for (final rule in visible) _RuleRow(rule: rule),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PendingBanner extends StatelessWidget {
  const _PendingBanner({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) {
    return NubiCard(
      onTap: () => context.push(NubiRoutes.recurringPending),
      child: Row(
        children: [
          Icon(PhosphorIconsRegular.bellRinging,
              size: NubiIconSize.lg, color: context.nubi.gold),
          const SizedBox(width: NubiSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count == 1
                      ? '1 movimiento espera tu confirmación'
                      : '$count movimientos esperan tu confirmación',
                  style: context.text.titleSmall,
                ),
                Text('Revísalos antes de que toquen tu balance',
                    style: context.text.bodySmall),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: context.colors.onSurfaceVariant),
        ],
      ),
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.rule});
  final RecurringTransaction rule;

  @override
  Widget build(BuildContext context) {
    final next = rule.nextOccurrenceDate;
    return Opacity(
      opacity: rule.active ? 1 : 0.55,
      child: NubiListTile(
        icon: NubiIcons.resolve(rule.category.icon),
        iconColor: ColorHex.parse(rule.category.color),
        title: rule.description,
        subtitle: next == null || !rule.active
            ? rule.cadence
            : '${rule.cadence} · próximo ${Dates.dayMonth(next)}',
        onTap: () => context.push(NubiRoutes.recurringDetail(rule.id)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              Money.format(rule.amount),
              style: context.text.titleSmall?.copyWith(
                color: rule.isIncome ? context.nubi.income : context.nubi.expense,
              ),
            ),
            if (!rule.active) ...[
              const SizedBox(width: NubiSpace.xs),
              const NubiTag(label: 'Pausada', tone: NubiTagTone.neutral),
            ],
          ],
        ),
      ),
    );
  }
}

class _EmptyRecurring extends StatelessWidget {
  const _EmptyRecurring();

  @override
  Widget build(BuildContext context) {
    return const NubiEmptyState(
      icon: PhosphorIconsRegular.arrowsClockwise,
      title: 'Sin movimientos recurrentes',
      message: 'Si pagas Netflix todos los meses, créalo una vez como regla '
          'y Nubi lo registra solo.',
    );
  }
}