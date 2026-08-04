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
import '../../../core/widgets/nubi_amount_field.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_bottom_sheet.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_card.dart';
import '../../../core/widgets/nubi_dialog.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_list_tile.dart';
import '../../../core/widgets/nubi_progress_bar.dart';
import '../../../core/widgets/nubi_segmented_control.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../application/goal_actions.dart';
import '../data/goals_api.dart';
import '../data/models/savings_goal.dart';

class GoalDetailScreen extends ConsumerWidget {
  const GoalDetailScreen({super.key, required this.initial});
  final SavingsGoal initial;

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final goal = ref.watch(goalsProvider).value?.where((g) => g.id == initial.id).firstOrNull ?? initial;
    final color = ColorHex.parse(goal.color);
    final contributions = ref.watch(contributionsProvider(goal.id));

    return Scaffold(
      appBar: NubiAppBar(
        title: 'Meta',
        actions: [
          IconButton(
            icon: const Icon(PhosphorIconsRegular.pencilSimple),
            onPressed: () => context.push(NubiRoutes.goalEdit(goal.id), extra: goal),
          ),
        ],
      ),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              Center(
                child: Column(
                  children: [
                    NubiIconBadge(icon: NubiIcons.resolve(goal.icon), color: color, size: 64),
                    const SizedBox(height: NubiSpace.sm),
                    Text(goal.name, style: context.text.titleLarge),
                    const SizedBox(height: NubiSpace.xs),
                    Text(
                      '${Money.format(goal.currentAmount)} de ${Money.format(goal.targetAmount)}',
                      style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.md),
              NubiCard(
                child: Column(
                  children: [
                    NubiProgressBar(value: goal.progressPercent / 100, height: 12),
                    const SizedBox(height: NubiSpace.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${Money.percent(goal.progressPercent, decimals: 0)} logrado', style: context.text.labelMedium),
                        Text('Faltan ${Money.format(goal.remainingAmount)}', style: context.text.labelMedium),
                      ],
                    ),
                    if (goal.requiredMonthlyContribution != null) ...[
                      const Divider(height: NubiSpace.lg),
                      _InfoRow(label: 'Aporte mensual sugerido', value: Money.format(goal.requiredMonthlyContribution!)),
                    ],
                    if (goal.daysRemaining != null)
                      _InfoRow(label: 'Días restantes', value: '${goal.daysRemaining}'),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.md),
              Row(
                children: [
                  Expanded(
                    child: NubiButton(
                      label: 'Aportar',
                      icon: PhosphorIconsBold.plus,
                      onPressed: () => _contribute(context, ref, goal, deposit: true),
                    ),
                  ),
                  const SizedBox(width: NubiSpace.sm),
                  Expanded(
                    child: NubiButton(
                      label: 'Retirar',
                      variant: NubiButtonVariant.secondary,
                      onPressed: () => _contribute(context, ref, goal, deposit: false),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: NubiSpace.lg),
              Text('Movimientos de la meta', style: context.text.titleMedium),
              const SizedBox(height: NubiSpace.xs),
              contributions.when(
                loading: () => const Padding(padding: EdgeInsets.all(NubiSpace.md), child: Center(child: CircularProgressIndicator())),
                error: (_, _) => Text('No pudimos cargar los movimientos', style: context.text.bodySmall),
                data: (list) => list.isEmpty
                    ? Padding(padding: const EdgeInsets.symmetric(vertical: NubiSpace.md), child: Text('Aún no hay aportes.', style: context.text.bodySmall))
                    : Column(
                        children: [
                          for (final c in list)
                            NubiListTile(
                              icon: c.isDeposit ? PhosphorIconsBold.arrowDown : PhosphorIconsBold.arrowUp,
                              iconColor: c.isDeposit ? context.nubi.positive : context.nubi.negative,
                              title: c.isDeposit ? 'Aporte' : 'Retiro',
                              subtitle: Dates.relativeDay(c.contributionDate),
                              trailing: Text(
                                (c.isDeposit ? '+' : '-') + Money.format(c.amount),
                                style: context.text.titleMedium?.copyWith(color: c.isDeposit ? context.nubi.positive : context.colors.onSurface),
                              ),
                              onTap: () => _deleteContribution(context, ref, goal.id, c.id),
                            ),
                        ],
                      ),
              ),
              const SizedBox(height: NubiSpace.lg),
              NubiButton(label: 'Eliminar meta', variant: NubiButtonVariant.ghost, onPressed: () => _deleteGoal(context, ref, goal)),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _contribute(BuildContext context, WidgetRef ref, SavingsGoal goal, {required bool deposit}) async {
    final result = await showNubiBottomSheet<_ContribResult>(
      context: context,
      builder: (_) => _ContributionSheet(deposit: deposit),
    );
    if (result == null) return;
    final error = await ref.read(goalActionsProvider).addContribution(
          goal.id,
          type: result.deposit ? 'DEPOSIT' : 'WITHDRAWAL',
          amount: result.amount,
          contributionDate: result.date,
          createTransaction: result.createTransaction,
        );
    if (context.mounted && error != null) showApiError(context, error);
  }

  Future<void> _deleteContribution(BuildContext context, WidgetRef ref, String goalId, String id) async {
    final ok = await showNubiConfirm(context: context, title: 'Eliminar aporte', message: 'Si movió dinero real, ese movimiento también se borra.', confirmLabel: 'Eliminar', destructive: true);
    if (!ok) return;
    final error = await ref.read(goalActionsProvider).deleteContribution(goalId, id);
    if (context.mounted && error != null) showApiError(context, error);
  }

  Future<void> _deleteGoal(BuildContext context, WidgetRef ref, SavingsGoal goal) async {
    final ok = await showNubiConfirm(context: context, title: 'Eliminar meta', message: '¿Eliminar "${goal.name}"? Los movimientos que ya generó se conservan.', confirmLabel: 'Eliminar', destructive: true);
    if (!ok) return;
    final error = await ref.read(goalActionsProvider).delete(goal.id);
    if (!context.mounted) return;
    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(context, message: 'Meta eliminada', tone: NubiSnackTone.success);
    context.pop();
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: NubiSpace.xxs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: context.text.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant)),
          Text(value, style: context.text.titleMedium),
        ],
      ),
    );
  }
}

class _ContribResult {
  const _ContribResult({required this.deposit, required this.amount, required this.date, required this.createTransaction});
  final bool deposit;
  final double amount;
  final String date;
  final bool createTransaction;
}

class _ContributionSheet extends StatefulWidget {
  const _ContributionSheet({required this.deposit});
  final bool deposit;

  @override
  State<_ContributionSheet> createState() => _ContributionSheetState();
}

class _ContributionSheetState extends State<_ContributionSheet> {
  late bool _deposit = widget.deposit;
  final _amount = TextEditingController();
  bool _createTransaction = true;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  String get _hint {
    if (!_createTransaction) return 'Solo se anota en la meta; tu balance no cambia.';
    return _deposit
        ? 'Se registra un gasto en "Ahorro": tu balance baja.'
        : 'Se registra un ingreso: el dinero vuelve a tu balance.';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NubiSegmentedControl<bool>(
          value: _deposit,
          onChanged: (v) => setState(() => _deposit = v),
          segments: const [
            NubiSegment(value: true, label: 'Aportar'),
            NubiSegment(value: false, label: 'Retirar'),
          ],
        ),
        const SizedBox(height: NubiSpace.lg),
        NubiAmountField(controller: _amount),
        const SizedBox(height: NubiSpace.md),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _createTransaction,
          onChanged: (v) => setState(() => _createTransaction = v),
          title: Text('Mover dinero de mi balance', style: context.text.bodyLarge),
          subtitle: Text(_hint, style: context.text.bodySmall),
        ),
        const SizedBox(height: NubiSpace.md),
        NubiButton(
          label: 'Confirmar',
          onPressed: () {
            final amount = parseAmount(_amount.text);
            if (amount == null) return;
            Navigator.of(context).pop(_ContribResult(
              deposit: _deposit,
              amount: amount,
              date: DateTime.now().toIso8601String().split('T').first,
              createTransaction: _createTransaction,
            ));
          },
        ),
      ],
    );
  }
}