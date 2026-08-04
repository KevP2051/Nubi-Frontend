import 'package:flutter/material.dart';

import '../theme/nubi_motion.dart';
import '../theme/nubi_semantics.dart';

class NubiPressable extends StatefulWidget {
  const NubiPressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.pressedScale = 0.97,
    this.borderRadius,
    this.enableFeedback = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double pressedScale;
  final BorderRadius? borderRadius;
  final bool enableFeedback;

  @override
  State<NubiPressable> createState() => _NubiPressableState();
}

class _NubiPressableState extends State<NubiPressable> {
  bool _pressed = false;

  bool get _interactive => widget.onTap != null || widget.onLongPress != null;

  void _setPressed(bool value) {
    if (!_interactive) return;
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final scale = (!_interactive || context.reduceMotion || !_pressed)
        ? 1.0
        : widget.pressedScale;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) => _setPressed(false),
      onTapCancel: () => _setPressed(false),
      child: AnimatedScale(
        scale: scale,
        duration: NubiDuration.press,
        curve: NubiCurves.easeOut,
        child: widget.child,
      ),
    );
  }
}