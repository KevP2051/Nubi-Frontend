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
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_dialog.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_tag.dart';
import '../application/recurring_actions.dart';
import '../data/models/recurring_transaction.dart';
import '../data/recurring_api.dart';

class RecurringDetailScreen extends ConsumerWidget {
  const RecurringDetailScreen({super.key, required this.id});
  final String id;

  Future<void> _toggle(
      BuildContext context, WidgetRef ref, RecurringTransaction rule) async {
    final error =
        await ref.read(recurringActionsProvider).setActive(rule.id, !rule.active);
    if (!context.mounted) return;
    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(
      context,
      message: rule.active ? 'Regla pausada' : 'Regla reanudada',
      tone: NubiSnackTone.success,
    );
  }

  Future<void> _delete(
      BuildContext context, WidgetRef ref, RecurringTransaction rule) async {
    final confirmed = await showNubiConfirm(
      context: context,
      title: 'Eliminar regla',
      message: 'Los movimientos ya generados se conservan: fueron gastos '
          'reales. Dejas de pagar, no finges que nunca pagaste.',
      confirmLabel: 'Eliminar',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    final error = await ref.read(recurringActionsProvider).delete(rule.id);
    if (!context.mounted) return;
    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(context,
        message: 'Regla eliminada', tone: NubiSnackTone.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(recurringRuleProvider(id));
    final occurrences = ref.watch(ruleOccurrencesProvider(id));

    return Scaffold(
      appBar: NubiAppBar(
        title: 'Regla',
        actions: [
          async.maybeWhen(

            data: (rule) => rule == null
                ? const SizedBox.shrink()
                : PopupMenuButton<String>(
                    onSelected: (v) {
                      if (v == 'edit') {
                        context.push(NubiRoutes.recurringEdit(rule.id),
                            extra: rule);
                      } else if (v == 'delete') {
                        _delete(context, ref, rule);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'edit', child: Text('Editar')),
                      PopupMenuItem(value: 'delete', child: Text('Eliminar')),
                    ],
                  ),
            orElse: () => const SizedBox.shrink(),
          ),
        ],
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar la regla',
                  style: context.text.bodyMedium),
            ),
            data: (rule) => rule == null
                ? Center(
                    child: Text('Esta regla ya no existe',
                        style: context.text.bodyMedium))
                : ListView(
              padding: const EdgeInsets.all(NubiSpace.lg),
              children: [
                NubiCard(
                  child: Column(
                    children: [
                      NubiIconBadge(
                        icon: NubiIcons.resolve(rule.category.icon),
                        color: ColorHex.parse(rule.category.color),
                        size: 64,
                      ),
                      const SizedBox(height: NubiSpace.sm),
                      Text(rule.description, style: context.text.titleLarge),
                      Text(
                        Money.format(rule.amount),
                        style: context.text.headlineMedium?.copyWith(
                          color: rule.isIncome
                              ? context.nubi.income
                              : context.nubi.expense,
                        ),
                      ),
                      const SizedBox(height: NubiSpace.xs),
                      Wrap(
                        spacing: NubiSpace.xs,
                        alignment: WrapAlignment.center,
                        children: [
                          NubiTag(label: rule.cadence),
                          if (rule.autoPost)
                            const NubiTag(
                                label: 'Automática', tone: NubiTagTone.brand)
                          else
                            const NubiTag(
                                label: 'Pide confirmación',
                                tone: NubiTagTone.warning),
                          if (!rule.active)
                            const NubiTag(
                                label: 'Pausada', tone: NubiTagTone.neutral),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: NubiSpace.md),
                NubiCard(
                  child: Column(
                    children: [
                      _Row(
                          label: 'Categoría', value: rule.category.name),
                      _Row(
                          label: 'Inicio',
                          value: Dates.longDate(rule.startDate)),
                      if (rule.endDate != null)
                        _Row(
                            label: 'Fin',
                            value: Dates.longDate(rule.endDate!)),
                      if (rule.active && rule.nextOccurrenceDate != null)
                        _Row(
                            label: 'Próximo',
                            value:
                                Dates.longDate(rule.nextOccurrenceDate!)),
                      _Row(
                        label: 'Generadas',
                        value: rule.maxOccurrences == null
                            ? '${rule.occurrencesCreated}'
                            : '${rule.occurrencesCreated} de ${rule.maxOccurrences}',
                      ),
                      if (rule.notes != null && rule.notes!.isNotEmpty)
                        _Row(label: 'Notas', value: rule.notes!),
                    ],
                  ),
                ),
                const SizedBox(height: NubiSpace.md),
                NubiButton(
                  label: rule.active ? 'Pausar' : 'Reanudar',
                  variant: NubiButtonVariant.secondary,
                  icon: rule.active
                      ? PhosphorIconsRegular.pause
                      : PhosphorIconsRegular.play,
                  onPressed: () => _toggle(context, ref, rule),
                ),
                if (!rule.active)
                  Padding(
                    padding: const EdgeInsets.only(top: NubiSpace.xs),
                    child: Text(
                      'Al reanudar, la próxima fecha se recalcula desde hoy: '
                      'una regla pausada seis meses no te suelta seis recibos '
                      'de golpe.',
                      style: context.text.bodySmall,
                    ),
                  ),
                const SizedBox(height: NubiSpace.lg),
                Text('Historial', style: context.text.titleMedium),
                const SizedBox(height: NubiSpace.xs),
                occurrences.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.all(NubiSpace.md),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (_, _) => Text('No pudimos cargar el historial',
                      style: context.text.bodyMedium),
                  data: (items) => items.isEmpty
                      ? Text('Todavía no se ha generado ninguna repetición.',
                          style: context.text.bodyMedium)
                      : Column(
                          children: [
                            for (final o in items) _OccurrenceRow(occurrence: o),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: context.text.bodyMedium)),
          Flexible(
            child: Text(value,
                style: context.text.titleSmall, textAlign: TextAlign.end),
          ),
        ],
      ),
    );
  }
}

class _OccurrenceRow extends StatelessWidget {
  const _OccurrenceRow({required this.occurrence});
  final Occurrence occurrence;

  @override
  Widget build(BuildContext context) {
    final (label, tone) = switch (occurrence.status) {
      'CONFIRMED' => ('Confirmada', NubiTagTone.positive),
      'SKIPPED' => ('Descartada', NubiTagTone.neutral),
      _ => ('Pendiente', NubiTagTone.warning),
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(Dates.longDate(occurrence.scheduledDate),
                style: context.text.bodyMedium),
          ),
          NubiTag(label: label, tone: tone),
          const SizedBox(width: NubiSpace.xs),
          Text(Money.format(occurrence.amount),
              style: context.text.titleSmall),
        ],
      ),
    );
  }
}