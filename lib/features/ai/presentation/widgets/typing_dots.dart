import 'package:flutter/material.dart';

import '../../../../core/theme/nubi_semantics.dart';

class TypingDots extends StatefulWidget {
  const TypingDots({super.key, this.color});

  final Color? color;

  @override
  State<TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<TypingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  static const _dots = 3;
  static const _size = 7.0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !context.reduceMotion) _controller.repeat();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? context.colors.onSurfaceVariant;

    return SizedBox(
      height: _size * 2,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < _dots; i++) ...[
            if (i > 0) const SizedBox(width: 5),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final phase = (_controller.value - i / _dots) % 1.0;
                final wave = phase < 0.5
                    ? Curves.easeInOut.transform(phase * 2)
                    : Curves.easeInOut.transform((1 - phase) * 2);
                return Opacity(
                  opacity: 0.35 + wave * 0.65,
                  child: Container(
                    width: _size,
                    height: _size,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}