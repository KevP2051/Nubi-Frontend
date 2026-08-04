import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/icons/nubi_icons.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/utils/color_hex.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/api_error.dart';
import '../../../core/widgets/nubi_amount_field.dart';
import '../../../core/widgets/nubi_app_bar.dart';
import '../../../core/widgets/nubi_button.dart';
import '../../../core/widgets/nubi_gradient_background.dart';
import '../../../core/widgets/nubi_icon_badge.dart';
import '../../../core/widgets/nubi_pickers.dart';
import '../../../core/widgets/nubi_snackbar.dart';
import '../../../core/widgets/nubi_text_field.dart';
import '../application/goal_actions.dart';
import '../data/models/savings_goal.dart';

class GoalFormScreen extends ConsumerStatefulWidget {
  const GoalFormScreen({super.key, this.initial});
  final SavingsGoal? initial;

  @override
  ConsumerState<GoalFormScreen> createState() => _GoalFormScreenState();
}

class _GoalFormScreenState extends ConsumerState<GoalFormScreen> {
  late final _name = TextEditingController(text: widget.initial?.name ?? '');
  late final _amount = TextEditingController(text: widget.initial?.targetAmount.toStringAsFixed(0) ?? '');
  late DateTime? _date = Dates.tryParse(widget.initial?.targetDate);
  late String _icon = widget.initial?.icon ?? 'piggy-bank';
  late String _color = widget.initial?.color ?? nubiCategoryPalette.first;

  bool _busy = false;
  String? _nameError;
  String? _amountError;

  bool get _isEdit => widget.initial != null;

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? DateTime.now().add(const Duration(days: 90)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final nameError = Validators.required(_name.text, message: 'Ponle un nombre');
    final amount = parseAmount(_amount.text);
    setState(() {
      _nameError = nameError;
      _amountError = amount == null ? 'Ingresa un objetivo mayor a 0' : null;
    });
    if (_busy || nameError != null || amount == null) return;

    setState(() => _busy = true);
    final actions = ref.read(goalActionsProvider);
    final date = _date?.toIso8601String().split('T').first;
    final error = _isEdit
        ? await actions.update(widget.initial!.id, name: _name.text.trim(), targetAmount: amount, targetDate: date, icon: _icon, color: _color, status: widget.initial!.status)
        : await actions.create(name: _name.text.trim(), targetAmount: amount, targetDate: date, icon: _icon, color: _color);
    if (!mounted) return;
    setState(() => _busy = false);

    if (error != null) {
      showApiError(context, error, onField: (f, m) {
        setState(() {
          if (f == 'name') _nameError = m;
          if (f == 'targetAmount') _amountError = m;
        });
      });
      return;
    }
    NubiSnackbar.show(context, message: _isEdit ? 'Meta actualizada' : 'Meta creada', tone: NubiSnackTone.success);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final color = ColorHex.parse(_color);
    return Scaffold(
      appBar: NubiAppBar(title: _isEdit ? 'Editar meta' : 'Nueva meta'),
      body: NubiGradientBackground(
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(NubiSpace.lg),
            children: [
              Center(child: NubiIconBadge(icon: NubiIcons.resolve(_icon), color: color, size: 72)),
              const SizedBox(height: NubiSpace.lg),
              Center(
                child: Text(
                  'Objetivo',
                  style: context.text.labelMedium
                      ?.copyWith(color: context.colors.onSurfaceVariant),
                ),
              ),
              const SizedBox(height: NubiSpace.xs),
              NubiAmountField(controller: _amount, error: _amountError),
              const SizedBox(height: NubiSpace.lg),
              NubiTextField(
                controller: _name,
                label: 'Nombre',
                hint: 'Ej: Viaje a Japón',
                errorText: _nameError,
                onChanged: (_) => _nameError == null ? null : setState(() => _nameError = null),
              ),
              const SizedBox(height: NubiSpace.md),
              Text('Fecha objetivo (opcional)', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.xs),
              GestureDetector(
                onTap: _pickDate,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  height: NubiSizes.inputHeight,
                  padding: const EdgeInsets.symmetric(horizontal: NubiSpace.md),
                  decoration: BoxDecoration(color: context.colors.surfaceContainerHighest, borderRadius: BorderRadius.circular(NubiRadius.input)),
                  child: Row(
                    children: [
                      const Icon(PhosphorIconsRegular.calendarBlank, size: NubiIconSize.md),
                      const SizedBox(width: NubiSpace.sm),
                      Expanded(child: Text(_date == null ? 'Sin fecha' : Dates.longDate(_date!.toIso8601String()), style: context.text.bodyLarge)),
                      if (_date != null)
                        GestureDetector(onTap: () => setState(() => _date = null), child: const Icon(Icons.close, size: 18)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: NubiSpace.md),
              Text('Ícono', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.sm),
              NubiIconPicker(selected: _icon, color: color, onSelected: (i) => setState(() => _icon = i)),
              const SizedBox(height: NubiSpace.md),
              Text('Color', style: context.text.labelMedium),
              const SizedBox(height: NubiSpace.sm),
              NubiColorPicker(selected: _color, onSelected: (c) => setState(() => _color = c)),
              const SizedBox(height: NubiSpace.xl),
              NubiButton(label: 'Guardar', busy: _busy, onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}