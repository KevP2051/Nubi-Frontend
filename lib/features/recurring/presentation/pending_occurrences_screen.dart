import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_empty_state.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../application/recurring_actions.dart';
import '../data/models/recurring_transaction.dart';
import '../data/recurring_api.dart';

class PendingOccurrencesScreen extends ConsumerWidget {
  const PendingOccurrencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(pendingOccurrencesProvider);

    return Scaffold(
      appBar: const NubiAppBar(title: 'Por confirmar'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: async.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Text('No pudimos cargar los pendientes',
                  style: context.text.bodyMedium),
            ),
            data: (items) {
              if (items.isEmpty) {
                return NubiEmptyState(
                  icon: PhosphorIconsRegular.checkCircle,

                  tint: context.nubi.positive,
                  title: 'Todo al día',
                  message: 'No hay movimientos esperando tu confirmación.',
                );
              }
              return ListView(
                padding: const EdgeInsets.all(NubiSpace.lg),
                children: [
                  for (final o in items) _PendingCard(occurrence: o),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PendingCard extends ConsumerStatefulWidget {
  const _PendingCard({required this.occurrence});
  final Occurrence occurrence;

  @override
  ConsumerState<_PendingCard> createState() => _PendingCardState();
}

class _PendingCardState extends ConsumerState<_PendingCard> {
  bool _busy = false;

  Future<void> _act({required bool confirm}) async {
    setState(() => _busy = true);
    final actions = ref.read(recurringActionsProvider);
    final o = widget.occurrence;
    final error = confirm
        ? await actions.confirm(o.id, ruleId: o.recurringTransactionId)
        : await actions.skip(o.id, ruleId: o.recurringTransactionId);
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(
      context,
      message: confirm ? 'Movimiento creado' : 'Ocurrencia descartada',
      tone: NubiSnackTone.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.occurrence;
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.md),
      child: NubiCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(o.description, style: context.text.titleSmall),
                      Text('Programado para ${Dates.longDate(o.scheduledDate)}',
                          style: context.text.bodySmall),
                    ],
                  ),
                ),
                Text(Money.format(o.amount), style: context.text.titleMedium),
              ],
            ),
            const SizedBox(height: NubiSpace.md),
            Row(
              children: [
                Expanded(
                  child: NubiButton(
                    label: 'Descartar',
                    variant: NubiButtonVariant.secondary,
                    size: NubiButtonSize.small,
                    busy: _busy,
                    onPressed: () => _act(confirm: false),
                  ),
                ),
                const SizedBox(width: NubiSpace.sm),
                Expanded(
                  child: NubiButton(
                    label: 'Confirmar',
                    size: NubiButtonSize.small,
                    busy: _busy,
                    onPressed: () => _act(confirm: true),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}