import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/nubi_colors.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

class NubiOtpField extends StatefulWidget {
  const NubiOtpField({
    super.key,
    this.length = 6,
    this.onCompleted,
    this.onChanged,
    this.hasError = false,
    this.enabled = true,
    this.autofocus = true,
  });

  final int length;
  final ValueChanged<String>? onCompleted;
  final ValueChanged<String>? onChanged;

  final bool hasError;
  final bool enabled;
  final bool autofocus;

  @override
  State<NubiOtpField> createState() => NubiOtpFieldState();
}

class NubiOtpFieldState extends State<NubiOtpField> {
  late final List<TextEditingController> _controllers =
      List.generate(widget.length, (_) => TextEditingController());

  late final List<FocusNode> _nodes = List.generate(
    widget.length,
    (i) => FocusNode(onKeyEvent: (_, event) => _onKey(i, event)),
  );

  @override
  void initState() {
    super.initState();
    for (final node in _nodes) {
      node.addListener(_onFocusChanged);
    }
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _nodes) {
      n.removeListener(_onFocusChanged);
      n.dispose();
    }
    super.dispose();
  }

  String get _value => _controllers.map((c) => c.text).join();

  void clear() {
    for (final c in _controllers) {
      c.clear();
    }
    _nodes.first.requestFocus();
    widget.onChanged?.call('');
    setState(() {});
  }

  void _handleInput(int index, String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');

    if (digits.length > 1) {
      _distribute(digits, from: index);
      return;
    }

    _controllers[index].text = digits;
    if (digits.isEmpty) {
      _moveBack(index);
    } else if (index < widget.length - 1) {
      _nodes[index + 1].requestFocus();
    } else {
      _nodes[index].unfocus();
    }
    _emit();
  }

  void _distribute(String digits, {required int from}) {
    for (var i = from; i < widget.length; i++) {
      final offset = i - from;
      _controllers[i].text = offset < digits.length ? digits[offset] : '';
    }
    final landing = (from + digits.length).clamp(0, widget.length - 1);
    if (_value.length == widget.length) {
      _nodes[landing].unfocus();
    } else {
      _nodes[landing].requestFocus();
    }
    _emit();
  }

  void _moveBack(int index) {
    if (index > 0) _nodes[index - 1].requestFocus();
  }

  KeyEventResult _onKey(int index, KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.backspace) {
      return KeyEventResult.ignored;
    }
    if (_controllers[index].text.isNotEmpty || index == 0) {
      return KeyEventResult.ignored;
    }
    _controllers[index - 1].clear();
    _nodes[index - 1].requestFocus();
    _emit();
    return KeyEventResult.handled;
  }

  void _emit() {
    setState(() {});
    final value = _value;
    widget.onChanged?.call(value);
    if (value.length == widget.length) widget.onCompleted?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.length, (i) {
        return Padding(
          padding: EdgeInsets.only(
            right: i == widget.length - 1 ? 0 : NubiSpace.xs,
          ),
          child: _Box(
            controller: _controllers[i],
            focusNode: _nodes[i],
            enabled: widget.enabled,
            hasError: widget.hasError,

            autofocus: widget.autofocus && i == 0,
            isFirst: i == 0,
            onChanged: (v) => _handleInput(i, v),
          ),
        );
      }),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.hasError,
    required this.autofocus,
    required this.isFirst,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool enabled;
  final bool hasError;
  final bool autofocus;
  final bool isFirst;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final filled = controller.text.isNotEmpty;
    final focused = focusNode.hasFocus;

    final Color border;
    if (hasError) {
      border = context.colors.error;
    } else if (focused) {
      border = NubiColors.primary;
    } else if (filled) {
      border = context.colors.onSurface.withValues(alpha: 0.24);
    } else {
      border = context.colors.outline;
    }

    return SizedBox(
      width: 48,
      height: 56,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(NubiRadius.sm),
          border: Border.all(
            color: border,
            width: focused || hasError ? 1.8 : 1,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [

            if (!filled)
              Text(
                '–',
                style: context.text.titleLarge?.copyWith(
                  color: context.colors.onSurfaceVariant.withValues(alpha: 0.5),
                ),
              ),
            TextField(
              controller: controller,
              focusNode: focusNode,
              enabled: enabled,
              autofocus: autofocus,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,

              style: context.text.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: hasError ? context.colors.error : null,
              ),
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              autofillHints: isFirst ? const [AutofillHints.oneTimeCode] : null,
              showCursor: false,
              decoration: const InputDecoration(
                counterText: '',
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                filled: false,
              ),
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}