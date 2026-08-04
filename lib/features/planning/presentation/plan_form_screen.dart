import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/enums/transaction_type.dart';
import '../../../core/icons/nubi_icons.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_amount_field.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_list_tile.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../../categories/data/models/category.dart';
import '../../transactions/presentation/widgets/category_picker.dart';
import '../application/plan_actions.dart';
import '../data/models/monthly_plan.dart';
import '../data/plans_api.dart';

class PlanFormScreen extends ConsumerStatefulWidget {
  const PlanFormScreen({super.key, this.initial, this.period});
  final MonthlyPlan? initial;

  final DateTime? period;

  @override
  ConsumerState<PlanFormScreen> createState() => _PlanFormScreenState();
}

class _PlanFormScreenState extends ConsumerState<PlanFormScreen> {
  late DateTime _period = widget.initial != null
      ? DateTime(widget.initial!.year, widget.initial!.month)
      : (widget.period ?? DateTime(DateTime.now().year, DateTime.now().month));

  late final _income = TextEditingController(
      text: widget.initial?.expectedIncome.toStringAsFixed(0) ?? '');
  late final _expense = TextEditingController(
      text: widget.initial?.expectedExpense.toStringAsFixed(0) ?? '');
  late final _savings = TextEditingController(
      text: widget.initial?.expectedSavings.toStringAsFixed(0) ?? '');
  late final _notes =
      TextEditingController(text: widget.initial?.notes ?? '');

  final List<PlanLineDraft> _lines = [];

  bool _busy = false;
  String? _incomeError;
  String? _expenseError;
  String? _savingsError;

  bool get _isEdit => widget.initial != null;

  double get _linedExpense => _sum(TransactionType.expense);
  double get _linedIncome => _sum(TransactionType.income);

  double _sum(TransactionType type) => _lines
      .where((l) => l.type == type)
      .fold(0.0, (sum, l) => sum + l.expectedAmount);

  @override
  void dispose() {
    _income.dispose();
    _expense.dispose();
    _savings.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _shiftMonth(int delta) =>
      setState(() => _period = DateTime(_period.year, _period.month + delta));

  Future<void> _addLine() async {
    final draft = await showModalBottomSheet<PlanLineDraft>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _LineSheet(),
    );
    if (draft == null || !mounted) return;
    if (_lines.any((l) => l.categoryId == draft.categoryId)) {

      NubiSnackbar.show(context,
          message: '${draft.categoryName} ya está en el plan.',
          tone: NubiSnackTone.warning);
      return;
    }
    setState(() => _lines.add(draft));
  }

  void _useSum(TextEditingController field, double sum) {
    setState(() {
      field.text = sum.toStringAsFixed(0);
      _incomeError = null;
      _expenseError = null;
    });
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();

    final income = _parseTotal(_income, _linedIncome);
    final expense = _parseTotal(_expense, _linedExpense);
    final savings = _parseTotal(_savings, null, derivable: !_isEdit);

    setState(() {
      _incomeError = income.error;
      _expenseError = expense.error;
      _savingsError = savings.error;
    });
    if (_busy || income.invalid || expense.invalid || savings.invalid) return;

    setState(() => _busy = true);
    final actions = ref.read(planActionsProvider);
    final notes = _notes.text.trim();
    final error = _isEdit
        ? await actions.update(
            widget.initial!.id,
            year: widget.initial!.year,
            month: widget.initial!.month,
            expectedIncome: income.value!,
            expectedExpense: expense.value!,
            expectedSavings: savings.value!,
            notes: notes,
          )
        : await actions.create(
            year: _period.year,
            month: _period.month,
            expectedIncome: income.value,
            expectedExpense: expense.value,
            expectedSavings: savings.value,
            items: _lines,
            notes: notes,
          );
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showApiError(context, error, onField: (f, m) {
        setState(() {
          if (f == 'expectedIncome') _incomeError = m;
          if (f == 'expectedExpense') _expenseError = m;
          if (f == 'expectedSavings') _savingsError = m;
        });
      });
      return;
    }
    NubiSnackbar.show(
      context,
      message: _isEdit ? 'Plan actualizado' : 'Plan creado',
      tone: NubiSnackTone.success,
    );
    context.pop();
  }

  _Total _parseTotal(TextEditingController field, double? sum,
      {bool derivable = true}) {
    if (field.text.trim().isEmpty) {
      final canDerive = derivable && !_isEdit && (sum == null || sum > 0);
      return canDerive
          ? const _Total(null, null)
          : const _Total(null, 'Ingresa un monto válido');
    }
    final parsed = parseAmount(field.text, allowZero: true);
    return parsed == null
        ? const _Total(null, 'Ingresa un monto válido')
        : _Total(parsed, null);
  }

  @override
  Widget build(BuildContext context) {
    final iso =
        '${_period.year}-${_period.month.toString().padLeft(2, '0')}-01';
    final month = Dates.monthName(iso);

    return Scaffold(
      appBar: NubiAppBar(title: _isEdit ? 'Editar plan' : 'Planificar el mes'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              Text('Mes', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.xs),
              _MonthField(
                label: '${month[0].toUpperCase()}${month.substring(1)} '
                    '${_period.year}',

                onPrev: _isEdit ? null : () => _shiftMonth(-1),
                onNext: _isEdit ? null : () => _shiftMonth(1),
              ),
              const SizedBox(height: NubiSpace.lg),

              if (!_isEdit) ...[
                _LinesSection(
                  lines: _lines,
                  onAdd: _addLine,
                  onRemove: (l) => setState(() => _lines.remove(l)),
                ),
                const SizedBox(height: NubiSpace.lg),
              ],

              Text('Ingresos esperados', style: context.text.labelMedium),
              NubiAmountField(controller: _income, error: _incomeError),
              _SumHint(
                sum: _linedIncome,
                label: 'Tus líneas de ingreso suman',
                onUse: () => _useSum(_income, _linedIncome),
              ),
              const SizedBox(height: NubiSpace.md),

              Text('Gastos esperados', style: context.text.labelMedium),
              NubiAmountField(controller: _expense, error: _expenseError),
              _SumHint(
                sum: _linedExpense,
                label: 'Tus líneas de gasto suman',
                onUse: () => _useSum(_expense, _linedExpense),
              ),
              const SizedBox(height: NubiSpace.md),

              Text('Ahorro esperado', style: context.text.labelMedium),
              NubiAmountField(controller: _savings, error: _savingsError),
              if (!_isEdit)
                Padding(
                  padding: const EdgeInsets.only(top: NubiSpace.xxs),
                  child: Text(
                    'Si lo dejas vacío, guardamos lo que sobre entre ingresos y gastos.',
                    style: context.text.bodySmall,
                  ),
                ),
              const SizedBox(height: NubiSpace.md),

              NubiTextField(
                controller: _notes,
                label: 'Notas (opcional)',
                hint: 'Ej: mes con prima',
              ),
              const SizedBox(height: NubiSpace.xl),
              NubiButton(label: 'Guardar', busy: _busy, onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}

class _Total {
  const _Total(this.value, this.error);
  final double? value;
  final String? error;
  bool get invalid => error != null;
}

class _LinesSection extends StatelessWidget {
  const _LinesSection(
      {required this.lines, required this.onAdd, required this.onRemove});

  final List<PlanLineDraft> lines;
  final VoidCallback onAdd;
  final ValueChanged<PlanLineDraft> onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
                child: Text('Gastos e ingresos que esperas',
                    style: context.text.labelMedium)),
            TextButton.icon(
              onPressed: onAdd,
              icon: const Icon(PhosphorIconsBold.plus, size: 16),
              label: const Text('Añadir'),
            ),
          ],
        ),
        if (lines.isEmpty)
          Text(
            'Opcional. Si los detallas, los totales de abajo se calculan solos '
            'y luego puedes ampliarlos para dejarte margen.',
            style: context.text.bodySmall,
          )
        else
          for (final l in lines)
            NubiListTile(
              icon: NubiIcons.resolve(l.categoryIcon),
              iconColor: ColorHex.parse(l.categoryColor),
              title: l.categoryName,
              subtitle: l.description,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    Money.format(l.expectedAmount),
                    style: context.text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: l.type == TransactionType.income
                          ? context.nubi.income
                          : context.nubi.expense,
                    ),
                  ),
                  IconButton(
                    onPressed: () => onRemove(l),
                    icon: const Icon(PhosphorIconsRegular.trash,
                        size: NubiIconSize.sm),
                    color: context.colors.onSurfaceVariant,
                    tooltip: 'Quitar ${l.categoryName}',
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

class _SumHint extends StatelessWidget {
  const _SumHint(
      {required this.sum, required this.label, required this.onUse});

  final double sum;
  final String label;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    if (sum <= 0) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: NubiSpace.xxs),
      child: Row(
        children: [
          Expanded(
            child: Text('$label ${Money.format(sum)}',
                style: context.text.bodySmall),
          ),
          TextButton(
            onPressed: onUse,
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: NubiSpace.xs),
            ),
            child: const Text('Usar'),
          ),
        ],
      ),
    );
  }
}

class _LineSheet extends ConsumerStatefulWidget {
  const _LineSheet();

  @override
  ConsumerState<_LineSheet> createState() => _LineSheetState();
}

class _LineSheetState extends ConsumerState<_LineSheet> {
  final _amount = TextEditingController();
  final _description = TextEditingController();
  Category? _category;
  String? _amountError;
  String? _categoryError;

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    super.dispose();
  }

  void _submit() {
    final amount = parseAmount(_amount.text);
    final category = _category;
    setState(() {
      _amountError = amount == null ? 'Ingresa un monto mayor a 0' : null;
      _categoryError = category == null ? 'Elige una categoría' : null;
    });
    if (amount == null || category == null) return;
    Navigator.of(context).pop(PlanLineDraft(
      categoryId: category.id,
      categoryName: category.name,
      categoryIcon: category.icon,
      categoryColor: category.color,
      type: category.type,
      expectedAmount: amount,
      description: _description.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = _category;
    return Padding(
      padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: const BorderRadius.vertical(
              top: Radius.circular(NubiRadius.sheet)),
        ),
        padding: const EdgeInsets.all(NubiSpace.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Nueva línea',
                style: context.text.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: NubiSpace.md),
            NubiAmountField(controller: _amount, error: _amountError),
            const SizedBox(height: NubiSpace.md),
            GestureDetector(
              onTap: () async {
                final picked = await pickCategory(context, ref);
                if (picked != null) {
                  setState(() {
                    _category = picked;
                    _categoryError = null;
                  });
                }
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                height: NubiSizes.inputHeight,
                padding:
                    const EdgeInsets.symmetric(horizontal: NubiSpace.sm),
                decoration: BoxDecoration(
                  color: context.colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(NubiRadius.input),
                  border: Border.all(
                    color: _categoryError != null
                        ? context.colors.error
                        : context.colors.outline,
                  ),
                ),
                child: Row(
                  children: [
                    if (c != null)
                      NubiIconBadge(
                        icon: NubiIcons.resolve(c.icon),
                        color: ColorHex.parse(c.color),
                        size: 36,
                      )
                    else
                      Icon(PhosphorIconsRegular.tag,
                          size: NubiIconSize.md,
                          color: context.colors.onSurfaceVariant),
                    const SizedBox(width: NubiSpace.sm),
                    Expanded(
                      child: Text(
                        c?.name ?? 'Selecciona una categoría',
                        style: context.text.bodyLarge?.copyWith(
                            color: c == null
                                ? context.colors.onSurfaceVariant
                                : null),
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
            if (_categoryError != null) ...[
              const SizedBox(height: NubiSpace.xxs),
              Text(_categoryError!,
                  style: context.text.labelSmall
                      ?.copyWith(color: context.colors.error)),
            ],
            const SizedBox(height: NubiSpace.md),
            NubiTextField(
              controller: _description,
              label: 'Descripción (opcional)',
              hint: 'Ej: arriendo',
            ),
            const SizedBox(height: NubiSpace.lg),
            NubiButton(label: 'Añadir', onPressed: _submit),
          ],
        ),
      ),
    );
  }
}

class _MonthField extends StatelessWidget {
  const _MonthField({required this.label, this.onPrev, this.onNext});

  final String label;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: NubiSizes.inputHeight,
      padding: const EdgeInsets.symmetric(horizontal: NubiSpace.xs),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(NubiRadius.input),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onPrev,
            icon: const Icon(PhosphorIconsRegular.caretLeft),
          ),
          Expanded(
            child: Text(label,
                style: context.text.bodyLarge, textAlign: TextAlign.center),
          ),
          IconButton(
            onPressed: onNext,
            icon: const Icon(PhosphorIconsRegular.caretRight),
          ),
        ],
      ),
    );
  }
}