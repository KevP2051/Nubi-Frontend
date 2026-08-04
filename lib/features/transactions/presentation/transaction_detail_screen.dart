import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/icons/nubi_icons.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_dialog.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../application/transaction_actions.dart';
import '../data/models/transaction.dart';

class TransactionDetailScreen extends ConsumerWidget {
  const TransactionDetailScreen({super.key, required this.tx});

  final TransactionResponse tx;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await showNubiConfirm(
      context: context,
      title: 'Eliminar movimiento',
      message: '¿Seguro que quieres eliminar "${tx.description}"? Esta acción no se puede deshacer.',
      confirmLabel: 'Eliminar',
      destructive: true,
    );
    if (!ok) return;
    final error = await ref.read(transactionActionsProvider).delete(tx.id);
    if (!context.mounted) return;
    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(context, message: 'Movimiento eliminado', tone: NubiSnackTone.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = ColorHex.parse(tx.category.color);

    return Scaffold(
      appBar: const NubiAppBar(title: 'Detalle'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              Center(
                child: Column(
                  children: [
                    NubiIconBadge(icon: NubiIcons.resolve(tx.category.icon), color: color, size: 64),
                    const SizedBox(height: NubiSpace.md),
                    Text(
                      (tx.isIncome ? '+' : '-') + Money.format(tx.amount),
                      style: context.text.displayMedium?.copyWith(
                        color: tx.isIncome ? context.nubi.income : context.colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: NubiSpace.xxs),
                    Text(tx.description, style: context.text.titleMedium),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.lg),
              NubiCard(
                child: Column(
                  children: [
                    _Row(label: 'Categoría', value: tx.category.name),
                    _Row(label: 'Fecha', value: Dates.longDate(tx.transactionDate)),
                    _Row(label: 'Tipo', value: tx.isIncome ? 'Ingreso' : 'Gasto'),
                    _Row(label: 'Origen', value: _sourceLabel(tx)),
                    if (tx.notes != null && tx.notes!.isNotEmpty)
                      _Row(label: 'Nota', value: tx.notes!),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.lg),

              NubiButton(
                label: 'Eliminar movimiento',
                variant: NubiButtonVariant.danger,
                icon: PhosphorIconsRegular.trash,
                onPressed: () => _delete(context, ref),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _sourceLabel(TransactionResponse t) => switch (t.source.name) {
        'recurring' => 'Recurrente',
        'template' => 'Plantilla',
        'ai' => 'IA',
        'import' => 'Importado',
        _ => 'Manual',
      };
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: NubiSpace.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(label, style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant)),
          ),
          Expanded(child: Text(value, style: context.text.bodyLarge)),
        ],
      ),
    );
  }
}