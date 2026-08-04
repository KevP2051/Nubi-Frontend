import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../theme/nubi_colors.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

class NubiAmountField extends StatefulWidget {
  const NubiAmountField({super.key, required this.controller, this.error});

  final TextEditingController controller;
  final String? error;

  @override
  State<NubiAmountField> createState() => _NubiAmountFieldState();
}

class _NubiAmountFieldState extends State<NubiAmountField> {
  final _focus = FocusNode();
  final _formatter = _CopInputFormatter();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_onFocusChange);
  }

  void _onFocusChange() => setState(() {});

  @override
  void dispose() {
    _focus.removeListener(_onFocusChange);
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = context.text.displayMedium;
    final hasError = widget.error != null;
    final lineColor = hasError
        ? context.colors.error
        : _focus.hasFocus
            ? NubiColors.primary
            : context.colors.outline;

    return Column(
      children: [
        Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            padding: const EdgeInsets.fromLTRB(
                NubiSpace.md, 0, NubiSpace.md, NubiSpace.xs),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: lineColor, width: 2)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  r'$',
                  style: style?.copyWith(color: context.colors.onSurfaceVariant),
                ),
                const SizedBox(width: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 40, maxWidth: 220),
                  child: IntrinsicWidth(
                    child: TextField(
                      controller: widget.controller,
                      focusNode: _focus,
                      textAlign: TextAlign.left,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [_formatter],
                      style: style,
                      decoration: InputDecoration(
                        isCollapsed: true,
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        hintText: '0',
                        hintStyle: style?.copyWith(
                            color: context.colors.onSurfaceVariant),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: NubiSpace.xs),
          Text(
            widget.error!,
            style: context.text.labelSmall?.copyWith(color: context.colors.error),
          ),
        ],
      ],
    );
  }
}

class _CopInputFormatter extends TextInputFormatter {
  final NumberFormat _grouped = NumberFormat.decimalPattern('es_CO');

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final raw = newValue.text;
    if (raw.isEmpty) return newValue;

    final commaIndex = raw.indexOf(',');
    String digits;
    String? dec;
    if (commaIndex >= 0) {
      digits = raw.substring(0, commaIndex).replaceAll(RegExp(r'[^0-9]'), '');
      dec = raw.substring(commaIndex + 1).replaceAll(RegExp(r'[^0-9]'), '');
      if (dec.length > 2) dec = dec.substring(0, 2);
    } else {
      digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    }

    digits = digits.replaceFirst(RegExp(r'^0+(?=\d)'), '');

    String out;
    if (digits.isEmpty) {
      out = dec != null ? '0' : '';
    } else {
      out = _grouped.format(int.parse(digits));
    }
    if (dec != null) out = '$out,$dec';

    return TextEditingValue(
      text: out,
      selection: TextSelection.collapsed(offset: out.length),
    );
  }
}

double? parseAmount(String text, {bool allowZero = false}) {
  final cleaned = text.trim();
  if (cleaned.isEmpty) return null;

  final lastDot = cleaned.lastIndexOf('.');
  final lastComma = cleaned.lastIndexOf(',');

  final String normalized;
  if (lastDot >= 0 && lastComma >= 0) {
    normalized = lastComma > lastDot
        ? cleaned.replaceAll('.', '').replaceAll(',', '.')
        : cleaned.replaceAll(',', '');
  } else if (lastComma >= 0) {
    normalized = cleaned.replaceAll(',', '.');
  } else if (lastDot >= 0 && _groupingPattern.hasMatch(cleaned)) {
    normalized = cleaned.replaceAll('.', '');
  } else {
    normalized = cleaned;
  }

  final v = double.tryParse(normalized);
  if (v == null || v < 0) return null;
  return (v == 0 && !allowZero) ? null : v;
}

final _groupingPattern = RegExp(r'^\d{1,3}(\.\d{3})+$');