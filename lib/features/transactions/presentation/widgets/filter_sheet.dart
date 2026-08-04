import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/nubi_button.dart';
import '../../../../core/widgets/nubi_bottom_sheet.dart';
import '../../../../core/widgets/nubi_text_field.dart';
import '../../application/tx_filter.dart';

Future<TxFilter?> openFilterSheet(
  BuildContext context,
  WidgetRef ref,
  TxFilter current,
) {
  return showNubiBottomSheet<TxFilter>(
    context: context,
    builder: (context) => _FilterSheet(current: current, ref: ref),
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.current, required this.ref});
  final TxFilter current;
  final WidgetRef ref;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late DateTime? _from = widget.current.from;
  late DateTime? _to = widget.current.to;
  late final _min = TextEditingController(
      text: widget.current.minAmount?.toStringAsFixed(0) ?? '');
  late final _max = TextEditingController(
      text: widget.current.maxAmount?.toStringAsFixed(0) ?? '');

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  Future<void> _pickDate(bool isFrom) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: (isFrom ? _from : _to) ?? DateTime.now(),
      firstDate: DateTime(2015),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => isFrom ? _from = picked : (_to = picked));
  }

  void _apply() {
    Navigator.of(context).pop(TxFilter(
      type: widget.current.type,
      search: widget.current.search,
      categoryId: widget.current.categoryId,
      from: _from,
      to: _to,
      minAmount: double.tryParse(_min.text),
      maxAmount: double.tryParse(_max.text),
    ));
  }

  void _clear() => Navigator.of(context).pop(
      TxFilter(type: widget.current.type, search: widget.current.search));

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Filtros', style: context.text.titleLarge, textAlign: TextAlign.center),
        const SizedBox(height: NubiSpace.lg),
        Row(
          children: [
            Expanded(child: _DateField(label: 'Desde', date: _from, onTap: () => _pickDate(true))),
            const SizedBox(width: NubiSpace.sm),
            Expanded(child: _DateField(label: 'Hasta', date: _to, onTap: () => _pickDate(false))),
          ],
        ),
        const SizedBox(height: NubiSpace.md),
        Row(
          children: [
            Expanded(
              child: NubiTextField(
                controller: _min,
                label: 'Monto mín.',
                hint: '0',
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
            ),
            const SizedBox(width: NubiSpace.sm),
            Expanded(
              child: NubiTextField(
                controller: _max,
                label: 'Monto máx.',
                hint: '∞',
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
            ),
          ],
        ),
        const SizedBox(height: NubiSpace.lg),
        NubiButton(label: 'Aplicar filtros', onPressed: _apply),
        const SizedBox(height: NubiSpace.xs),
        NubiButton(label: 'Limpiar', variant: NubiButtonVariant.ghost, onPressed: _clear),
      ],
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.label, required this.date, required this.onTap});
  final String label;
  final DateTime? date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.text.labelMedium),
        const SizedBox(height: NubiSpace.xs),
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: NubiSizes.inputHeight,
            padding: const EdgeInsets.symmetric(horizontal: NubiSpace.md),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: context.colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(NubiRadius.input),
            ),
            child: Text(
              date == null
                  ? 'Cualquiera'
                  : Dates.relativeDay(date!.toIso8601String()),
              style: context.text.bodyLarge?.copyWith(
                color: date == null ? context.colors.onSurfaceVariant : context.colors.onSurface,
              ),
            ),
          ),
        ),
      ],
    );
  }
}