import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

class NubiTextField extends StatefulWidget {
  const NubiTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.leadingIcon,
    this.obscure = false,
    this.errorText,
    this.helperText,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.autofillHints,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final IconData? leadingIcon;
  final bool obscure;
  final String? errorText;
  final String? helperText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FocusNode? focusNode;

  @override
  State<NubiTextField> createState() => _NubiTextFieldState();
}

class _NubiTextFieldState extends State<NubiTextField> {
  late bool _obscured = widget.obscure;

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(widget.label!, style: context.text.labelMedium),
          const SizedBox(height: NubiSpace.xs),
        ],
        TextField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          obscureText: _obscured,
          enabled: widget.enabled,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          textCapitalization: widget.textCapitalization,
          inputFormatters: widget.inputFormatters,
          autofillHints: widget.autofillHints,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          style: context.text.bodyLarge,
          decoration: InputDecoration(
            hintText: widget.hint,
            errorText: hasError ? widget.errorText : null,
            prefixIcon: widget.leadingIcon == null
                ? null
                : Icon(widget.leadingIcon, size: NubiIconSize.md),
            suffixIcon: widget.obscure
                ? IconButton(
                    icon: Icon(
                      _obscured
                          ? PhosphorIconsRegular.eye
                          : PhosphorIconsRegular.eyeSlash,
                      size: NubiIconSize.md,
                    ),
                    onPressed: () => setState(() => _obscured = !_obscured),
                  )
                : null,
          ),
        ),
        if (widget.helperText != null && !hasError) ...[
          const SizedBox(height: NubiSpace.xxs),
          Padding(
            padding: const EdgeInsets.only(left: NubiSpace.xs),
            child: Text(widget.helperText!, style: context.text.labelSmall),
          ),
        ],
      ],
    );
  }
}