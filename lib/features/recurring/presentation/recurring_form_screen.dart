import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/enums/frequency.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_amount_field.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../../categories/data/models/category.dart';
import '../../transactions/presentation/widgets/category_picker.dart';
import '../application/recurring_actions.dart';
import '../data/models/recurring_transaction.dart';

class RecurringFormScreen extends ConsumerStatefulWidget {
  const RecurringFormScreen({super.key, this.initial});
  final RecurringTransaction? initial;

  @override
  ConsumerState<RecurringFormScreen> createState() =>
      _RecurringFormScreenState();
}

class _RecurringFormScreenState extends ConsumerState<RecurringFormScreen> {
  late final _amount = TextEditingController(
      text: widget.initial?.amount.toStringAsFixed(0) ?? '');
  late final _description =
      TextEditingController(text: widget.initial?.description ?? '');
  late final _notes = TextEditingController(text: widget.initial?.notes ?? '');
  late final _interval = TextEditingController(
      text: (widget.initial?.intervalCount ?? 1).toString());
  late final _maxOccurrences = TextEditingController(
      text: widget.initial?.maxOccurrences?.toString() ?? '');

  late Frequency _frequency = widget.initial?.frequency ?? Frequency.monthly;
  late DateTime _startDate =
      Dates.tryParse(widget.initial?.startDate) ?? DateTime.now();
  late DateTime? _endDate = Dates.tryParse(widget.initial?.endDate);
  late bool _autoPost = widget.initial?.autoPost ?? false;

  Category? _category;
  late String? _categoryId = widget.initial?.category.id;

  bool _busy = false;
  String? _amountError;
  String? _descriptionError;
  String? _categoryError;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    _category = widget.initial?.category;
  }

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    _notes.dispose();
    _interval.dispose();
    _maxOccurrences.dispose();
    super.dispose();
  }

  Future<void> _pickCategory() async {

    final picked = await pickCategory(context, ref);
    if (picked == null) return;
    setState(() {
      _category = picked;
      _categoryId = picked.id;
      _categoryError = null;
    });
  }

  Future<void> _pickStart() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,

      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _startDate = picked);
  }

  Future<void> _pickEnd() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? _startDate.add(const Duration(days: 365)),
      firstDate: _startDate,
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _endDate = picked);
  }

  String _iso(DateTime d) => d.toIso8601String().split('T').first;

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final amount = parseAmount(_amount.text);
    final description = _description.text.trim();
    final interval = int.tryParse(_interval.text.trim()) ?? 1;
    final maxText = _maxOccurrences.text.trim();
    final max = maxText.isEmpty ? null : int.tryParse(maxText);

    setState(() {
      _amountError = amount == null ? 'Ingresa un monto mayor a 0' : null;
      _descriptionError =
          description.isEmpty ? 'La descripción es obligatoria' : null;
      _categoryError = _categoryId == null ? 'Elige una categoría' : null;
    });
    if (_busy || amount == null || description.isEmpty || _categoryId == null) {
      return;
    }

    setState(() => _busy = true);
    final actions = ref.read(recurringActionsProvider);
    final notes = _notes.text.trim();
    final error = _isEdit
        ? await actions.update(
            widget.initial!.id,
            categoryId: _categoryId!,
            amount: amount,
            description: description,
            notes: notes,
            frequency: _frequency,
            intervalCount: interval,
            endDate: _endDate == null ? null : _iso(_endDate!),
            maxOccurrences: max,
            autoPost: _autoPost,
          )
        : await actions.create(
            categoryId: _categoryId!,
            amount: amount,
            description: description,
            notes: notes,
            frequency: _frequency,
            intervalCount: interval,
            startDate: _iso(_startDate),
            endDate: _endDate == null ? null : _iso(_endDate!),
            maxOccurrences: max,
            autoPost: _autoPost,
          );
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showApiError(context, error, onField: (f, m) {
        setState(() {
          if (f == 'amount') _amountError = m;
          if (f == 'description') _descriptionError = m;
          if (f == 'categoryId') _categoryError = m;
        });
      });
      return;
    }
    NubiSnackbar.show(
      context,
      message: _isEdit ? 'Regla actualizada' : 'Regla creada',
      tone: NubiSnackTone.success,
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NubiAppBar(title: _isEdit ? 'Editar regla' : 'Nueva regla'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              NubiAmountField(controller: _amount, error: _amountError),
              const SizedBox(height: NubiSpace.md),

              CategorySelectorField(
                  category: _category, onTap: _pickCategory),
              if (_categoryError != null)
                Padding(
                  padding: const EdgeInsets.only(top: NubiSpace.xxs),
                  child: Text(_categoryError!,
                      style: context.text.labelSmall
                          ?.copyWith(color: context.colors.error)),
                ),
              const SizedBox(height: NubiSpace.md),

              NubiTextField(
                controller: _description,
                label: 'Descripción',
                hint: 'Ej: Netflix',
                errorText: _descriptionError,
              ),
              const SizedBox(height: NubiSpace.md),

              Text('Frecuencia', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.xs),
              DropdownButtonFormField<Frequency>(
                initialValue: _frequency,
                items: [
                  for (final f in Frequency.values)
                    DropdownMenuItem(value: f, child: Text(f.label)),
                ],
                onChanged: (v) =>
                    v == null ? null : setState(() => _frequency = v),
              ),
              const SizedBox(height: NubiSpace.md),

              NubiTextField(
                controller: _interval,
                label: 'Cada cuántos períodos',
                hint: '1',
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                helperText: 'Ej: 2 con frecuencia mensual = cada 2 meses.',
              ),
              const SizedBox(height: NubiSpace.md),

              Text('Inicio', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.xs),
              _DateField(
                label: Dates.longDate(_iso(_startDate)),

                onTap: _isEdit ? null : _pickStart,
              ),
              if (_isEdit)
                Padding(
                  padding: const EdgeInsets.only(top: NubiSpace.xxs),
                  child: Text(
                    'El inicio no se puede cambiar. Para eso, pausa esta '
                    'regla y crea otra.',
                    style: context.text.bodySmall,
                  ),
                ),
              const SizedBox(height: NubiSpace.md),

              Text('Fin (opcional)', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.xs),
              _DateField(
                label: _endDate == null
                    ? 'Sin fecha de fin'
                    : Dates.longDate(_iso(_endDate!)),
                onTap: _pickEnd,
                onClear:
                    _endDate == null ? null : () => setState(() => _endDate = null),
              ),
              const SizedBox(height: NubiSpace.md),

              NubiTextField(
                controller: _maxOccurrences,
                label: 'Máximo de repeticiones (opcional)',
                hint: 'Sin límite',
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
              const SizedBox(height: NubiSpace.md),

              SwitchListTile(
                value: _autoPost,
                onChanged: (v) => setState(() => _autoPost = v),
                contentPadding: EdgeInsets.zero,
                title: Text('Registrar automáticamente',
                    style: context.text.bodyLarge),
                subtitle: Text(
                  _autoPost
                      ? 'El movimiento se crea solo, sin preguntarte.'
                      : 'Cada repetición queda pendiente para que la confirmes.',
                  style: context.text.bodySmall,
                ),
              ),
              const SizedBox(height: NubiSpace.md),

              NubiTextField(
                controller: _notes,
                label: 'Notas (opcional)',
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

class _DateField extends StatelessWidget {
  const _DateField({required this.label, this.onTap, this.onClear});

  final String label;
  final VoidCallback? onTap;
  final VoidCallback? onClear;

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
            const Icon(PhosphorIconsRegular.calendarBlank,
                size: NubiIconSize.md),
            const SizedBox(width: NubiSpace.sm),
            Expanded(child: Text(label, style: context.text.bodyLarge)),
            if (onClear != null)
              GestureDetector(
                  onTap: onClear, child: const Icon(Icons.close, size: 18)),
          ],
        ),
      ),
    );
  }
}