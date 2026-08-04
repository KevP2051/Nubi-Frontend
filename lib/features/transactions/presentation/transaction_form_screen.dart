import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/enums/transaction_type.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_amount_field.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_segmented_control.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../../ai/data/history_category_suggester.dart';
import '../../ai/presentation/category_suggestion_chips.dart';
import '../../categories/data/categories_api.dart';
import '../../categories/data/models/category.dart';
import '../application/transaction_actions.dart';
import '../data/models/transaction.dart';
import 'widgets/category_picker.dart';

class TransactionFormScreen extends ConsumerStatefulWidget {
  const TransactionFormScreen({super.key, this.initial});

  final TransactionResponse? initial;

  @override
  ConsumerState<TransactionFormScreen> createState() => _TransactionFormScreenState();
}

class _TransactionFormScreenState extends ConsumerState<TransactionFormScreen> {
  late TransactionType _type =
      widget.initial?.type ?? TransactionType.expense;
  late Category? _category = widget.initial?.category;
  late DateTime _date =
      DateTime.tryParse(widget.initial?.transactionDate ?? '') ?? DateTime.now();
  late final _amount = TextEditingController(
      text: widget.initial != null ? widget.initial!.amount.toStringAsFixed(0) : '');
  late final _description =
      TextEditingController(text: widget.initial?.description ?? '');
  late final _notes = TextEditingController(text: widget.initial?.notes ?? '');

  bool _busy = false;
  String? _amountError;
  String? _categoryError;
  String? _descriptionError;

  List<Category> _suggestions = const [];
  Timer? _suggestDebounce;

  static const _suggestDelay = Duration(milliseconds: 300);

  bool get _isEdit => widget.initial != null;

  @override
  void dispose() {
    _suggestDebounce?.cancel();
    _amount.dispose();
    _description.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _setType(TransactionType t) {
    setState(() {
      _type = t;
      if (_category != null && _category!.type != t) _category = null;

      _suggestions = const [];
    });
    _scheduleSuggest();
  }

  Future<void> _pickCategory() async {
    final picked = await pickCategory(context, ref, type: _type);
    if (picked != null) {
      setState(() {
        _category = picked;
        _categoryError = null;
        _suggestions = const [];
      });
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2015),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _scheduleSuggest() {
    _suggestDebounce?.cancel();
    _suggestDebounce = Timer(_suggestDelay, _refreshSuggestions);
  }

  Future<void> _refreshSuggestions() async {
    if (_category != null) return;

    final suggestions = await ref
        .read(categorySuggesterProvider)
        .suggest(description: _description.text, type: _type);

    final byId = {
      for (final c in ref.read(categoriesProvider).value ?? const <Category>[])
        c.id: c,
    };
    final resolved = [
      for (final s in suggestions)
        if (byId[s.categoryId] case final Category c) c,
    ];

    if (!mounted || _category != null) return;
    setState(() => _suggestions = resolved);
  }

  double? get _amountValue => parseAmount(_amount.text);

  bool _validate() {
    final amount = _amountValue;
    setState(() {
      _amountError = amount == null ? 'Ingresa un monto mayor a 0' : null;
      _categoryError = _category == null ? 'Elige una categoría' : null;
      _descriptionError = Validators.required(_description.text, message: 'Añade una descripción');
    });
    return _amountError == null && _categoryError == null && _descriptionError == null;
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (_busy || !_validate()) return;

    setState(() => _busy = true);
    final actions = ref.read(transactionActionsProvider);
    final date = _date.toIso8601String().split('T').first;
    final error = _isEdit
        ? await actions.update(
            widget.initial!.id,
            category: _category!,
            amount: _amountValue!,
            transactionDate: date,
            description: _description.text.trim(),
            notes: _notes.text,
          )
        : await actions.create(
            category: _category!,
            amount: _amountValue!,
            transactionDate: date,
            description: _description.text.trim(),
            notes: _notes.text,
          );
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showApiError(context, error, onField: (f, m) {
        setState(() {
          if (f == 'amount') _amountError = m;
          if (f == 'categoryId') _categoryError = m;
          if (f == 'description') _descriptionError = m;
        });
      });
      return;
    }
    NubiSnackbar.show(
      context,
      message: _isEdit ? 'Movimiento actualizado' : 'Movimiento registrado',
      tone: NubiSnackTone.success,
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NubiAppBar(title: _isEdit ? 'Editar movimiento' : 'Nueva transacción'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              NubiSegmentedControl<TransactionType>(
                value: _type,
                onChanged: _setType,
                segments: const [
                  NubiSegment(value: TransactionType.expense, label: 'Gasto'),
                  NubiSegment(value: TransactionType.income, label: 'Ingreso'),
                ],
              ),
              const SizedBox(height: NubiSpace.lg),
              NubiAmountField(controller: _amount, error: _amountError),
              const SizedBox(height: NubiSpace.lg),
              _FieldLabel('Categoría', error: _categoryError),
              CategorySelectorField(category: _category, onTap: _pickCategory),
              const SizedBox(height: NubiSpace.md),
              _FieldLabel('Fecha'),
              _DateField(date: _date, onTap: _pickDate),
              const SizedBox(height: NubiSpace.md),
              NubiTextField(
                controller: _description,
                label: 'Descripción',
                hint: 'Ej: Mercado de la semana',
                leadingIcon: PhosphorIconsRegular.textAa,
                errorText: _descriptionError,
                onChanged: (_) {
                  if (_descriptionError != null) {
                    setState(() => _descriptionError = null);
                  }
                  _scheduleSuggest();
                },
              ),
              CategorySuggestionChips(
                suggestions: _suggestions,
                onPick: (category) => setState(() {
                  _category = category;
                  _categoryError = null;
                  _suggestions = const [];
                }),
              ),
              const SizedBox(height: NubiSpace.md),
              NubiTextField(
                controller: _notes,
                label: 'Nota (opcional)',
                hint: 'Añade un detalle',
                leadingIcon: PhosphorIconsRegular.note,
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

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text, {this.error});
  final String text;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: NubiSpace.xs, left: 2),
      child: Text(
        error ?? text,
        style: context.text.labelMedium?.copyWith(
          color: error != null ? context.colors.error : null,
        ),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.date, required this.onTap});
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: NubiSizes.inputHeight,
        padding: const EdgeInsets.symmetric(horizontal: NubiSpace.md),
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(NubiRadius.input),
        ),
        child: Row(
          children: [
            const Icon(PhosphorIconsRegular.calendarBlank, size: NubiIconSize.md),
            const SizedBox(width: NubiSpace.sm),
            Expanded(child: Text(Dates.longDate(date.toIso8601String()), style: context.text.bodyLarge)),
          ],
        ),
      ),
    );
  }
}