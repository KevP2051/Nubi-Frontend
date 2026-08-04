import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/icons/nubi_icons.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/color_hex.dart';
import '../../../../core/widgets/nubi_amount_field.dart';
import '../../../../core/widgets/nubi_button.dart';
import '../../../../core/widgets/nubi_text_field.dart';
import '../../../categories/data/models/category.dart';
import '../../../transactions/presentation/widgets/category_picker.dart';
import '../../data/models/template.dart';

class TemplateItemDraft {
  const TemplateItemDraft({
    required this.categoryId,
    this.amount,
    required this.description,
    this.dayOfMonth,
  });

  final String categoryId;
  final double? amount;
  final String description;
  final int? dayOfMonth;
}

class TemplateItemSheet extends ConsumerStatefulWidget {
  const TemplateItemSheet({super.key, this.initial});
  final TemplateItem? initial;

  @override
  ConsumerState<TemplateItemSheet> createState() => _TemplateItemSheetState();
}

class _TemplateItemSheetState extends ConsumerState<TemplateItemSheet> {
  late final _amount = TextEditingController(
      text: widget.initial?.amount?.toStringAsFixed(0) ?? '');
  late final _description =
      TextEditingController(text: widget.initial?.description ?? '');
  late final _day = TextEditingController(
      text: widget.initial?.dayOfMonth?.toString() ?? '');

  late bool _fixedAmount = widget.initial?.hasFixedAmount ?? true;

  late String? _categoryId = widget.initial?.categoryId;
  late String? _categoryName = widget.initial?.categoryName;
  late String? _categoryIcon = widget.initial?.categoryIcon;
  late String? _categoryColor = widget.initial?.categoryColor;

  String? _amountError;
  String? _categoryError;
  String? _descriptionError;
  String? _dayError;

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    _day.dispose();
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
    final amount = _fixedAmount ? parseAmount(_amount.text) : null;
    final description = _description.text.trim();
    final dayText = _day.text.trim();
    final day = dayText.isEmpty ? null : int.tryParse(dayText);

    setState(() {
      _amountError =
          _fixedAmount && amount == null ? 'Ingresa un monto mayor a 0' : null;
      _categoryError = _categoryId == null ? 'Elige una categoría' : null;
      _descriptionError =
          description.isEmpty ? 'La descripción es obligatoria' : null;
      _dayError = dayText.isNotEmpty && (day == null || day < 1 || day > 31)
          ? 'Debe estar entre 1 y 31'
          : null;
    });

    if (_categoryId == null ||
        description.isEmpty ||
        _dayError != null ||
        (_fixedAmount && amount == null)) {
      return;
    }

    Navigator.of(context).pop(TemplateItemDraft(
      categoryId: _categoryId!,
      amount: amount,
      description: description,
      dayOfMonth: day,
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
        SwitchListTile(
          value: _fixedAmount,
          onChanged: (v) => setState(() {
            _fixedAmount = v;
            if (!v) _amountError = null;
          }),
          contentPadding: EdgeInsets.zero,
          title: Text('Importe fijo', style: context.text.bodyLarge),
          subtitle: Text(
            _fixedAmount
                ? 'Siempre cuesta lo mismo'
                : 'Varía cada mes — se pedirá al aplicar',
            style: context.text.bodySmall,
          ),
        ),
        if (_fixedAmount) ...[
          const SizedBox(height: NubiSpace.xs),
          NubiAmountField(controller: _amount, error: _amountError),
        ],
        const SizedBox(height: NubiSpace.md),
        GestureDetector(
          onTap: _pick,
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
                if (_categoryId != null) ...[
                  Icon(NubiIcons.resolve(_categoryIcon!),
                      color: ColorHex.parse(_categoryColor!)),
                  const SizedBox(width: NubiSpace.sm),
                  Expanded(
                      child:
                          Text(_categoryName!, style: context.text.bodyLarge)),
                ] else
                  Expanded(
                    child: Text('Elige una categoría',
                        style: context.text.bodyLarge
                            ?.copyWith(color: context.colors.onSurfaceVariant)),
                  ),
                Icon(Icons.chevron_right,
                    color: context.colors.onSurfaceVariant),
              ],
            ),
          ),
        ),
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
        NubiTextField(
          controller: _day,
          label: 'Día del mes (opcional)',
          hint: '15',
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          errorText: _dayError,
          helperText: 'Se recorta al mes destino: el 31 cae el 30 en abril.',
        ),
        const SizedBox(height: NubiSpace.lg),
        NubiButton(label: 'Guardar', onPressed: _submit),
      ],
    );
  }
}