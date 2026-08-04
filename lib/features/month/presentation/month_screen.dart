import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/enums/transaction_type.dart';
import '../../../core/icons/nubi_icons.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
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
import '../../../core/widgets/nubi_tag.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../../budgets/application/budget_actions.dart';
import '../../budgets/data/budgets_api.dart';
import '../../budgets/data/month_tracking_repository.dart';
import '../../budgets/data/models/budget.dart';
import '../../categories/data/models/category.dart';
import '../../dashboard/data/dashboard_api.dart';
import '../../dashboard/data/models/dashboard_response.dart';
import '../../planning/application/plan_actions.dart';
import '../../planning/data/models/monthly_plan.dart';
import '../../planning/data/plans_api.dart';
import '../../transactions/presentation/widgets/category_picker.dart';

class MonthScreen extends ConsumerStatefulWidget {
  const MonthScreen({super.key});

  @override
  ConsumerState<MonthScreen> createState() => _MonthScreenState();
}

enum _Tab { plan, tracking }

class _MonthScreenState extends ConsumerState<MonthScreen> {
  late DateTime _period = DateTime(DateTime.now().year, DateTime.now().month);
  _Tab _tab = _Tab.plan;

  PlanPeriod get _key => (year: _period.year, month: _period.month);

  void _shiftMonth(int delta) =>
      setState(() => _period = DateTime(_period.year, _period.month + delta));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NubiAppBar(title: 'Mi mes', showBack: false),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              _MonthSwitcher(
                period: _period,
                onPrev: () => _shiftMonth(-1),
                onNext: () => _shiftMonth(1),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: NubiSpace.lg),
                child: NubiSegmentedControl<_Tab>(
                  value: _tab,
                  onChanged: (v) => setState(() => _tab = v),
                  segments: const [
                    NubiSegment(value: _Tab.plan, label: 'Plan'),
                    NubiSegment(value: _Tab.tracking, label: 'Seguimiento'),
                  ],
                ),
              ),
              const SizedBox(height: NubiSpace.md),
              Expanded(
                child: _tab == _Tab.plan
                    ? _PlanTab(period: _key)
                    : _TrackingTab(period: _key),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MonthSwitcher extends StatelessWidget {
  const _MonthSwitcher(
      {required this.period, required this.onPrev, required this.onNext});
  final DateTime period;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final label = DateFormat('MMMM y', 'es').format(period);
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: NubiSpace.lg, vertical: NubiSpace.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
              onPressed: onPrev,
              icon: const Icon(PhosphorIconsRegular.caretLeft)),
          Text(label[0].toUpperCase() + label.substring(1),
              style: context.text.titleMedium),
          IconButton(
              onPressed: onNext,
              icon: const Icon(PhosphorIconsRegular.caretRight)),
        ],
      ),
    );
  }
}

class _PlanTab extends ConsumerWidget {
  const _PlanTab({required this.period});
  final PlanPeriod period;

  Future<void> _addItem(BuildContext context, WidgetRef ref, String planId) async {
    final result = await showNubiBottomSheet<_ItemDraft>(
      context: context,
      builder: (_) => const _PlanItemSheet(),
    );
    if (result == null || !context.mounted) return;
    final error = await ref.read(planActionsProvider).addItem(
          planId,
          period: period,
          categoryId: result.categoryId,
          expectedAmount: result.amount,
          description: result.description,
        );
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  Future<void> _editItem(BuildContext context, WidgetRef ref, String planId,
      MonthlyPlanItem item) async {
    final result = await showNubiBottomSheet<_ItemDraft>(
      context: context,
      builder: (_) => _PlanItemSheet(initial: item),
    );
    if (result == null || !context.mounted) return;
    final error = await ref.read(planActionsProvider).updateItem(
          planId,
          item.id,
          period: period,
          categoryId: result.categoryId,
          expectedAmount: result.amount,
          description: result.description,
        );
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  Future<void> _removeItem(BuildContext context, WidgetRef ref, String planId,
      MonthlyPlanItem item) async {
    final confirmed = await showNubiConfirm(
      context: context,
      title: 'Quitar línea',
      message: '¿Quitar "${item.categoryName}" del plan? '
          'También dejará de tener seguimiento.',
      confirmLabel: 'Quitar',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    final error = await ref
        .read(planActionsProvider)
        .removeItem(planId, item.id, period: period);
    if (!context.mounted) return;
    if (error != null) showApiError(context, error);
  }

  Future<void> _deletePlan(
      BuildContext context, WidgetRef ref, MonthlyPlan plan) async {
    final confirmed = await showNubiConfirm(
      context: context,
      title: 'Eliminar el plan del mes',
      message: 'Se borra el pronóstico y su seguimiento. '
          'Tus movimientos no se tocan.',
      confirmLabel: 'Eliminar',
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    final error =
        await ref.read(planActionsProvider).delete(plan.id, period: period);
    if (!context.mounted) return;
    if (error != null) {
      showApiError(context, error);
      return;
    }
    NubiSnackbar.show(context,
        message: 'Plan eliminado', tone: NubiSnackTone.success);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(planByPeriodProvider(period));

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(
          child: Text('No pudimos cargar el plan',
              style: context.text.bodyMedium)),

      data: (plan) => plan == null
          ? _NoPlanYet(period: period)
          : ListView(
        padding: const EdgeInsets.fromLTRB(
            NubiSpace.lg, 0, NubiSpace.lg, NubiSpace.xl),
        children: [
          _PlanSummaryCard(plan: plan),
          if (plan.warnings.isNotEmpty) ...[
            const SizedBox(height: NubiSpace.md),
            _WarningsCard(warnings: plan.warnings),
          ],
          const SizedBox(height: NubiSpace.md),
          NubiButton(
            label: 'Ver plan contra realidad',
            variant: NubiButtonVariant.secondary,
            icon: PhosphorIconsRegular.chartLineUp,
            onPressed: () => context
                .push(NubiRoutes.planExecution(period.year, period.month)),
          ),
          const SizedBox(height: NubiSpace.lg),
          Row(
            children: [
              Expanded(
                  child:
                      Text('Por categoría', style: context.text.titleMedium)),
              TextButton.icon(
                  onPressed: () => _addItem(context, ref, plan.id),
                  icon: const Icon(PhosphorIconsBold.plus, size: 16),
                  label: const Text('Añadir'),
                ),
            ],
          ),
          if (plan.items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: NubiSpace.md),
              child: Text(
                'Sin líneas. Añade categorías de gasto para ponerles un tope '
                'y verlas en Seguimiento.',
                style: context.text.bodyMedium,
              ),
            )
          else
            for (final item in plan.items)
              NubiListTile(
                icon: NubiIcons.resolve(item.categoryIcon),
                iconColor: ColorHex.parse(item.categoryColor),
                title: item.categoryName,
                subtitle: planItemSubtitle(item, plan),
                onTap: () => _editItem(context, ref, plan.id, item),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      Money.format(item.expectedAmount),
                      style: context.text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: item.type == TransactionType.income
                            ? context.nubi.income
                            : context.nubi.expense,
                      ),
                    ),
                    IconButton(
                        onPressed: () =>
                            _removeItem(context, ref, plan.id, item),
                        icon: const Icon(PhosphorIconsRegular.trash,
                            size: NubiIconSize.sm),
                        color: context.colors.onSurfaceVariant,
                        tooltip: 'Quitar ${item.categoryName} del plan',
                      ),
                  ],
                ),
              ),
          const SizedBox(height: NubiSpace.xl),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () => context.push(
                    NubiRoutes.planEdit(period.year, period.month),
                    extra: plan),
                child: const Text('Editar montos del mes'),
              ),
              TextButton(
                onPressed: () => _deletePlan(context, ref, plan),
                child: Text('Eliminar',
                    style: context.text.labelMedium
                        ?.copyWith(color: context.nubi.negative)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String? planItemSubtitle(MonthlyPlanItem item, MonthlyPlan plan) {
  final income = item.type == TransactionType.income;
  final total = income ? plan.expectedIncome : plan.expectedExpense;
  final description = item.description;
  final parts = <String>[
    if (description != null && description.isNotEmpty) description,
    if (total > 0)
      '${Money.percent(item.expectedAmount / total * 100, decimals: 0)} '
          '${income ? 'del ingreso previsto' : 'del gasto previsto'}',
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}

class _PlanSummaryCard extends StatelessWidget {
  const _PlanSummaryCard({required this.plan});
  final MonthlyPlan plan;

  @override
  Widget build(BuildContext context) {
    return NubiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Balance proyectado', style: context.text.bodyMedium),
          const SizedBox(height: NubiSpace.xxs),
          Text(Money.format(plan.projectedBalance),
              style: context.text.headlineMedium),
          const SizedBox(height: NubiSpace.md),
          _Line(
            label: 'Ingresos esperados',
            value: plan.expectedIncome,
            color: context.nubi.income,
            hint: planMarginHint(plan, TransactionType.income),
          ),
          _Line(
            label: 'Gastos esperados',
            value: plan.expectedExpense,
            color: context.nubi.expense,
            hint: planMarginHint(plan, TransactionType.expense),
          ),
          _Line(
              label: 'Ahorro esperado',
              value: plan.expectedSavings,
              color: context.nubi.gold),
          if (plan.notes != null && plan.notes!.isNotEmpty) ...[
            const SizedBox(height: NubiSpace.sm),
            Text(plan.notes!, style: context.text.bodySmall),
          ],
          if (plan.updatedAt != null) ...[
            const SizedBox(height: NubiSpace.sm),
            Text('Actualizado el ${Dates.longDay(plan.updatedAt!)}',
                style: context.text.labelSmall),
          ],
        ],
      ),
    );
  }
}

String? planMarginHint(MonthlyPlan plan, TransactionType type) {
  final lined = plan.plannedItems(type);
  if (lined <= 0) return null;
  final total =
      type == TransactionType.income ? plan.expectedIncome : plan.expectedExpense;
  final margin = total - lined;
  final detail = '${Money.format(lined)} detallados';
  return margin > 0 ? '$detail · ${Money.format(margin)} de margen' : detail;
}

class _Line extends StatelessWidget {
  const _Line(
      {required this.label,
      required this.value,
      required this.color,
      this.hint});

  final String label;
  final double value;
  final Color color;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final hintText = hint;
    if (hintText != null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: NubiSpace.xs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _row(context),
            Text(hintText, style: context.text.labelSmall),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.xs),
      child: _row(context),
    );
  }

  Widget _row(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: context.text.bodyMedium)),
        Text(Money.format(value),
            style: context.text.titleSmall?.copyWith(color: color)),
      ],
    );
  }
}

class _WarningsCard extends StatelessWidget {
  const _WarningsCard({required this.warnings});
  final List<String> warnings;

  @override
  Widget build(BuildContext context) {
    final tint = context.nubi.warning;
    return Container(
      padding: const EdgeInsets.all(NubiSpace.md),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: context.isDark ? 0.14 : 0.10),
        borderRadius: BorderRadius.circular(NubiRadius.card),
        border: Border.all(color: tint.withValues(alpha: 0.32)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(PhosphorIconsFill.warning, size: NubiIconSize.md, color: tint),
          const SizedBox(width: NubiSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  warnings.length == 1
                      ? 'Revisa este número'
                      : 'Revisa estos números',
                  style: context.text.titleSmall,
                ),
                const SizedBox(height: NubiSpace.xxs),
                for (final (i, w) in warnings.indexed) ...[
                  if (i > 0) const SizedBox(height: NubiSpace.xs),
                  Text(w,
                      style: context.text.bodyMedium?.copyWith(height: 1.35)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoPlanYet extends StatelessWidget {
  const _NoPlanYet({required this.period});
  final PlanPeriod period;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(NubiSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NubiIconBadge(
                icon: PhosphorIconsRegular.compass,
                color: NubiColors.primary,
                size: 72),
            const SizedBox(height: NubiSpace.md),
            Text('Este mes no está planificado',
                style: context.text.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: NubiSpace.xxs),
            Text(
              'Di cuánto esperas ingresar, gastar y ahorrar. Nubi le hace '
              'seguimiento solo.',
              style: context.text.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: NubiSpace.lg),
            NubiButton(
              label: 'Planificar este mes',
              expand: false,

              onPressed: () => context.push(NubiRoutes.planNew,
                  extra: DateTime(period.year, period.month)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ItemDraft {
  const _ItemDraft({
    required this.categoryId,
    required this.amount,
    this.description,
  });

  final String categoryId;
  final double amount;
  final String? description;
}

class _PlanItemSheet extends ConsumerStatefulWidget {
  const _PlanItemSheet({this.initial});
  final MonthlyPlanItem? initial;

  @override
  ConsumerState<_PlanItemSheet> createState() => _PlanItemSheetState();
}

class _PlanItemSheetState extends ConsumerState<_PlanItemSheet> {
  late final _amount = TextEditingController(
      text: widget.initial?.expectedAmount.toStringAsFixed(0) ?? '');
  late final _description =
      TextEditingController(text: widget.initial?.description ?? '');

  late String? _categoryId = widget.initial?.categoryId;
  late String? _categoryName = widget.initial?.categoryName;
  late String? _categoryIcon = widget.initial?.categoryIcon;
  late String? _categoryColor = widget.initial?.categoryColor;

  String? _amountError;
  String? _categoryError;

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pick() async {

    final Category? picked = await pickCategory(context, ref);
    if (picked == null) return;
    setState(() {
      _categoryId = picked.id;
      _categoryName = picked.name;
      _categoryIcon = picked.icon;
      _categoryColor = picked.color;
      _categoryError = null;
    });
  }

  void _submit() {
    final amount = parseAmount(_amount.text);
    setState(() {
      _amountError = amount == null ? 'Ingresa un monto mayor a 0' : null;
      _categoryError = _categoryId == null ? 'Elige una categoría' : null;
    });
    if (amount == null || _categoryId == null) return;
    Navigator.of(context).pop(_ItemDraft(
      categoryId: _categoryId!,
      amount: amount,
      description: _description.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.initial == null ? 'Nueva línea' : 'Editar línea',
          style: context.text.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: NubiSpace.md),
        NubiAmountField(controller: _amount, error: _amountError),
        const SizedBox(height: NubiSpace.md),
        _CategorySelectorField(
          name: _categoryName,
          icon: _categoryIcon,
          color: _categoryColor,
          error: _categoryError,
          onTap: _pick,
        ),
        const SizedBox(height: NubiSpace.md),
        NubiTextField(
          controller: _description,
          label: 'Descripción (opcional)',
          hint: 'Ej: arriendo',
        ),
        const SizedBox(height: NubiSpace.lg),
        NubiButton(label: 'Guardar', onPressed: _submit),
      ],
    );
  }
}

class _CategorySelectorField extends StatelessWidget {
  const _CategorySelectorField({
    required this.name,
    required this.icon,
    required this.color,
    required this.error,
    required this.onTap,
  });

  final String? name;
  final String? icon;
  final String? color;
  final String? error;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final selected = name != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: NubiSizes.inputHeight,
            padding: const EdgeInsets.symmetric(horizontal: NubiSpace.sm),
            decoration: BoxDecoration(
              color: context.colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(NubiRadius.input),
              border: Border.all(
                color:
                    error != null ? context.colors.error : context.colors.outline,
              ),
            ),
            child: Row(
              children: [
                if (selected)
                  NubiIconBadge(
                    icon: NubiIcons.resolve(icon ?? 'tag'),
                    color: ColorHex.parse(color ?? '#7B4DFF'),
                    size: 36,
                  )
                else
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: context.colors.onSurface.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(NubiRadius.sm),
                    ),
                    child: Icon(PhosphorIconsRegular.tag,
                        size: NubiIconSize.sm,
                        color: context.colors.onSurfaceVariant),
                  ),
                const SizedBox(width: NubiSpace.sm),
                Expanded(
                  child: Text(
                    name ?? 'Selecciona una categoría',
                    style: context.text.bodyLarge?.copyWith(
                        color:
                            selected ? null : context.colors.onSurfaceVariant),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(PhosphorIconsRegular.caretRight,
                    size: NubiIconSize.sm,
                    color: context.colors.onSurfaceVariant),
              ],
            ),
          ),
        ),
        if (error != null) ...[
          const SizedBox(height: NubiSpace.xxs),
          Text(error!,
              style:
                  context.text.labelSmall?.copyWith(color: context.colors.error)),
        ],
      ],
    );
  }
}

Color _statusColor(String status) => switch (status) {
      'EXCEEDED' => NubiColors.error,
      'WARNING' => NubiColors.warning,
      _ => NubiColors.success,
    };

NubiTagTone _statusTone(String status) => switch (status) {
      'EXCEEDED' => NubiTagTone.negative,
      'WARNING' => NubiTagTone.warning,
      _ => NubiTagTone.positive,
    };

LinearGradient _solid(Color c) => LinearGradient(colors: [c, c]);

class _TrackingTab extends ConsumerWidget {
  const _TrackingTab({required this.period});
  final PlanPeriod period;

  Future<void> _editThreshold(BuildContext context, WidgetRef ref,
      BudgetView view, CategoryTracking c) async {
    final limit = view.budget.categoryLimits
        .where((l) => l.categoryId == c.categoryId)
        .firstOrNull;
    if (limit == null) return;

    final threshold = await showNubiBottomSheet<int>(
      context: context,
      builder: (_) => _ThresholdSheet(limit: limit),
    );
    if (threshold == null || !context.mounted) return;

    final error = await ref.read(budgetActionsProvider).updateThreshold(
          view.budget.id,
          limit.id,
          categoryId: limit.categoryId,
          limitAmount: limit.limitAmount,
          threshold: threshold,
        );
    if (context.mounted && error != null) showApiError(context, error);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(monthViewProvider((period.year, period.month)));

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => Center(
          child: Text('No pudimos cargar el seguimiento',
              style: context.text.bodyMedium)),

      data: (view) => view == null
          ? const _NoPlanToTrack()
          : _TrackingBody(
              view: view,
              period: period,
              onEditThreshold: (c) => _editThreshold(context, ref, view, c),
            ),
    );
  }
}

class _NoPlanToTrack extends StatelessWidget {
  const _NoPlanToTrack();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(NubiSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NubiIconBadge(
                icon: PhosphorIconsRegular.wallet,
                color: NubiColors.primary,
                size: 72),
            const SizedBox(height: NubiSpace.md),
            Text('Nada que seguir todavía',
                style: context.text.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: NubiSpace.xxs),
            Text(
              'Planifica el mes en la pestaña Plan y aquí verás cuánto llevas '
              'gastado de lo que esperabas.',
              style: context.text.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackingBody extends ConsumerWidget {
  const _TrackingBody({
    required this.view,
    required this.period,
    required this.onEditThreshold,
  });

  final BudgetView view;
  final PlanPeriod period;
  final ValueChanged<CategoryTracking> onEditThreshold;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = view.tracking;

    final execution = ref.watch(planExecutionProvider(period)).value;
    final plan = ref.watch(planByPeriodProvider(period)).value;
    final expenses = ref
        .watch(monthSpendingByCategoryProvider(
            (period.year, period.month, 'EXPENSE')))
        .value;
    final incomes = ref
        .watch(monthSpendingByCategoryProvider(
            (period.year, period.month, 'INCOME')))
        .value;

    final offPlanExpenses =
        offPlan(expenses, {for (final c in t.categories) c.categoryId});
    final incomeLines = plannedIncomeLines(execution, plan);
    final offPlanIncomes = offPlan(incomes, plannedIncomeCategories(plan));
    final offPlanIncomeTotal =
        offPlanIncomes.fold(0.0, (sum, c) => sum + c.total);

    return ListView(
      padding:
          const EdgeInsets.fromLTRB(NubiSpace.lg, 0, NubiSpace.lg, NubiSpace.xl),
      children: [
        _Overview(tracking: t),
        if (execution != null) ...[
          const SizedBox(height: NubiSpace.md),
          _IncomeOverview(income: execution.income),
        ],
        const SizedBox(height: NubiSpace.xl),
        Text('Gastos por categoría', style: context.text.titleMedium),
        const SizedBox(height: NubiSpace.md),
        if (t.categories.isEmpty)
          Text(
            'Tu plan no tiene líneas de gasto. Añádelas en la pestaña Plan '
            'para hacerles seguimiento.',
            style: context.text.bodySmall
                ?.copyWith(color: context.colors.onSurfaceVariant),
          )
        else
          for (final c in t.categories)
            _CategoryTrackingCard(c: c, onTap: () => onEditThreshold(c)),
        if (t.unbudgetedSpending > 0) ...[
          const SizedBox(height: NubiSpace.md),
          _OffPlanSection(
            title: 'Gastos fuera del plan',
            hint: 'Categorías sin línea en tu plan. Añádelas en la pestaña '
                'Plan para ponerles un tope.',
            items: offPlanExpenses,
            total: t.unbudgetedSpending,
            amountColor: context.nubi.negative,
          ),
        ],
        if (incomeLines.isNotEmpty || offPlanIncomes.isNotEmpty) ...[
          const SizedBox(height: NubiSpace.xl),
          Text('Ingresos por categoría', style: context.text.titleMedium),
          const SizedBox(height: NubiSpace.md),
          for (final c in incomeLines) _IncomeCategoryRow(item: c),
          if (offPlanIncomes.isNotEmpty)
            _OffPlanSection(
              title: 'Ingresos fuera del plan',
              hint: 'Entró dinero por categorías que no planificaste. Añádelas '
                  'en la pestaña Plan para contarlo desde el principio.',
              items: offPlanIncomes,
              total: offPlanIncomeTotal,
              amountColor: context.nubi.income,
            ),
        ],
      ],
    );
  }
}

List<CategorySpendingItem> offPlan(
    List<CategorySpendingItem>? breakdown, Set<String>? planned) {
  if (breakdown == null || planned == null) return const [];
  return [
    for (final c in breakdown)
      if (!planned.contains(c.categoryId)) c,
  ];
}

Set<String>? plannedIncomeCategories(MonthlyPlan? plan) => plan == null
    ? null
    : {
        for (final i in plan.items)
          if (i.type == TransactionType.income) i.categoryId,
      };

List<CategoryComparison> plannedIncomeLines(
    PlanExecution? execution, MonthlyPlan? plan) {
  final income = plannedIncomeCategories(plan) ?? const <String>{};
  return [
    for (final c in execution?.byCategory ?? const <CategoryComparison>[])
      if (income.contains(c.categoryId)) c,
  ];
}

class _IncomeOverview extends StatelessWidget {
  const _IncomeOverview({required this.income});
  final PlanComparison income;

  @override
  Widget build(BuildContext context) {
    final pct = income.achievementPercent;
    final color = context.nubi.income;
    final short = income.expected - income.actual;

    return NubiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Ingresado este mes',
                    style: context.text.bodySmall
                        ?.copyWith(color: context.colors.onSurfaceVariant)),
              ),
              if (pct != null)
                NubiTag(
                  label: Money.percent(pct, decimals: 0),
                  tone: pct >= 100
                      ? NubiTagTone.positive
                      : NubiTagTone.neutral,
                ),
            ],
          ),
          const SizedBox(height: NubiSpace.xs),
          Text(Money.format(income.actual),
              style: context.text.displayMedium?.copyWith(color: color)),
          if (income.expected > 0) ...[
            Text('de ${Money.format(income.expected)} que esperabas',
                style: context.text.bodyMedium
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: NubiSpace.md),
            NubiProgressBar(
              value: ((pct ?? 0) / 100).clamp(0.0, 1.0),
              gradient: _solid(color),
              height: 8,
            ),
            if (short > 0) ...[
              const SizedBox(height: NubiSpace.xs),
              Text('Te faltan ${Money.format(short)} por ingresar',
                  style: context.text.labelSmall),
            ],
          ],
        ],
      ),
    );
  }
}

class _OffPlanSection extends StatelessWidget {
  const _OffPlanSection({
    required this.title,
    required this.hint,
    required this.items,
    required this.total,
    required this.amountColor,
  });

  final String title;
  final String hint;
  final List<CategorySpendingItem> items;
  final double total;
  final Color amountColor;

  @override
  Widget build(BuildContext context) {
    return NubiCard(
      padding: const EdgeInsets.all(NubiSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: context.text.titleSmall)),
              Text(Money.format(total),
                  style:
                      context.text.titleMedium?.copyWith(color: amountColor)),
            ],
          ),
          const SizedBox(height: NubiSpace.xxs),
          Text(
            hint,
            style: context.text.bodySmall
                ?.copyWith(color: context.colors.onSurfaceVariant),
          ),
          for (final c in items) ...[
            const SizedBox(height: NubiSpace.sm),
            Row(
              children: [
                NubiIconBadge(
                    icon: NubiIcons.resolve(c.icon),
                    color: ColorHex.parse(c.color),
                    size: 32),
                const SizedBox(width: NubiSpace.sm),
                Expanded(
                  child: Text(c.name,
                      style: context.text.bodyLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ),
                const SizedBox(width: NubiSpace.sm),
                Text(Money.format(c.total), style: context.text.titleSmall),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _IncomeCategoryRow extends StatelessWidget {
  const _IncomeCategoryRow({required this.item});
  final CategoryComparison item;

  @override
  Widget build(BuildContext context) {
    final pct = item.achievementPercent;
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.sm),
      child: NubiCard(
        padding: const EdgeInsets.all(NubiSpace.md),
        child: Row(
          children: [
            NubiIconBadge(
                icon: NubiIcons.resolve(item.categoryIcon),
                color: ColorHex.parse(item.categoryColor),
                size: 40),
            const SizedBox(width: NubiSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.categoryName,
                      style: context.text.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(
                    '${Money.format(item.actual)} de '
                    '${Money.format(item.expected)}',
                    style: context.text.bodySmall
                        ?.copyWith(color: context.colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const SizedBox(width: NubiSpace.sm),
            NubiTag(
              label: pct == null ? '—' : Money.percent(pct, decimals: 0),
              tone: pct == null || pct >= 100
                  ? NubiTagTone.positive
                  : NubiTagTone.neutral,
            ),
          ],
        ),
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({required this.tracking});
  final BudgetTracking tracking;

  @override
  Widget build(BuildContext context) {
    final overall = tracking.overall;
    final double spent;
    final double limit;
    final double committed;
    final String status;
    if (overall != null) {
      spent = overall.spent;
      limit = overall.limitAmount;
      committed = overall.committed;
      status = overall.status;
    } else {
      spent = tracking.categories.fold(0.0, (s, c) => s + c.spent);
      limit = tracking.categories.fold(0.0, (s, c) => s + c.limitAmount);
      committed = tracking.categories.fold(0.0, (s, c) => s + c.committed);
      status = tracking.categories.any((c) => c.status == 'EXCEEDED')
          ? 'EXCEEDED'
          : tracking.categories.any((c) => c.status == 'WARNING')
              ? 'WARNING'
              : 'OK';
    }
    final hasLimit = limit > 0;
    final color = _statusColor(status);
    final pct = hasLimit ? (spent / limit * 100).clamp(0, 999).toDouble() : 0.0;

    return NubiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Gastado este mes',
                    style: context.text.bodySmall
                        ?.copyWith(color: context.colors.onSurfaceVariant)),
              ),
              if (hasLimit)
                NubiTag(
                  label: Money.percent(pct, decimals: 0),
                  tone: _statusTone(status),
                ),
            ],
          ),
          const SizedBox(height: NubiSpace.xs),
          Text(Money.format(spent), style: context.text.displayMedium),
          if (hasLimit) ...[
            Text('de ${Money.format(limit)} que planeaste',
                style: context.text.bodyMedium
                    ?.copyWith(color: context.colors.onSurfaceVariant)),
            const SizedBox(height: NubiSpace.md),
            NubiProgressBar(
                value: pct / 100, gradient: _solid(color), height: 8),
          ],
          if (committed > 0) ...[
            const SizedBox(height: NubiSpace.md),
            _CommittedNote(
              committed: committed,
              free: hasLimit ? limit - spent - committed : null,
            ),
          ],
          const SizedBox(height: NubiSpace.md),
          Text('Día ${tracking.daysElapsed} de ${tracking.daysInPeriod}',
              style: context.text.labelSmall),
        ],
      ),
    );
  }
}

class _CommittedNote extends StatelessWidget {
  const _CommittedNote({required this.committed, this.free});

  final double committed;

  final double? free;

  @override
  Widget build(BuildContext context) {
    final left = free;
    return Container(
      padding: const EdgeInsets.all(NubiSpace.sm),
      decoration: BoxDecoration(
        color: context.colors.onSurface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(NubiRadius.sm),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(PhosphorIconsRegular.arrowsClockwise,
              size: NubiIconSize.sm, color: context.colors.onSurfaceVariant),
          const SizedBox(width: NubiSpace.xs),
          Expanded(
            child: Text(
              left == null
                  ? '${Money.format(committed)} comprometidos en recurrentes que aún no vencen.'
                  : left >= 0
                      ? '${Money.format(committed)} comprometidos en recurrentes. '
                          'Te quedan ${Money.format(left)} libres.'
                      : '${Money.format(committed)} comprometidos en recurrentes: '
                          'con eso te pasarías por ${Money.format(-left)}.',
              style: context.text.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryTrackingCard extends StatelessWidget {
  const _CategoryTrackingCard({required this.c, required this.onTap});
  final CategoryTracking c;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(c.status);
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.sm),
      child: NubiCard(
        onTap: onTap,
        padding: const EdgeInsets.all(NubiSpace.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                NubiIconBadge(
                    icon: NubiIcons.resolve(c.categoryIcon),
                    color: ColorHex.parse(c.categoryColor),
                    size: 40),
                const SizedBox(width: NubiSpace.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.categoryName,
                          style: context.text.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text(
                        '${Money.format(c.spent)} de ${Money.format(c.limitAmount)}',
                        style: context.text.bodySmall
                            ?.copyWith(color: context.colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: NubiSpace.sm),
                NubiTag(
                    label: Money.percent(c.usedPercent, decimals: 0),
                    tone: _statusTone(c.status)),
              ],
            ),
            const SizedBox(height: NubiSpace.sm),
            NubiProgressBar(
                value: c.usedPercent / 100, gradient: _solid(color), height: 6),
            if (c.committed > 0) ...[
              const SizedBox(height: NubiSpace.xs),
              Row(
                children: [
                  Icon(PhosphorIconsRegular.arrowsClockwise,
                      size: 12, color: context.colors.onSurfaceVariant),
                  const SizedBox(width: NubiSpace.xxs),
                  Expanded(
                    child: Text(
                      '+ ${Money.format(c.committed)} por vencer',
                      style: context.text.labelSmall,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ThresholdSheet extends StatefulWidget {
  const _ThresholdSheet({required this.limit});
  final BudgetCategoryLimit limit;

  @override
  State<_ThresholdSheet> createState() => _ThresholdSheetState();
}

class _ThresholdSheetState extends State<_ThresholdSheet> {
  late int _threshold = widget.limit.alertThresholdPercent;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.limit.categoryName,
            style: context.text.titleLarge, textAlign: TextAlign.center),
        const SizedBox(height: NubiSpace.xxs),
        Text(
          'Tope de ${Money.format(widget.limit.limitAmount)}, según tu plan. '
          'Cámbialo en la pestaña Plan.',
          style: context.text.bodySmall
              ?.copyWith(color: context.colors.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: NubiSpace.lg),
        Row(
          children: [
            Expanded(
                child: Text('Avísame cuando llegue al',
                    style: context.text.bodyMedium)),
            Text('$_threshold%',
                style: context.text.titleMedium
                    ?.copyWith(color: context.colors.primary)),
          ],
        ),
        Slider(
          value: _threshold.toDouble(),
          min: 50,
          max: 100,
          divisions: 10,
          activeColor: context.colors.primary,
          label: '$_threshold%',
          onChanged: (v) => setState(() => _threshold = v.round()),
        ),
        const SizedBox(height: NubiSpace.md),
        NubiButton(
          label: 'Guardar',
          onPressed: () => Navigator.of(context).pop(_threshold),
        ),
      ],
    );
  }
}