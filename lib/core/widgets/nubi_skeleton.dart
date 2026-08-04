import 'package:flutter/material.dart';

import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

class NubiSkeleton extends StatefulWidget {
  const NubiSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.radius = NubiRadius.xs,
    this.shape = BoxShape.rectangle,
  });

  const NubiSkeleton.circle({super.key, required double size})
      : width = size,
        height = size,
        radius = 0,
        shape = BoxShape.circle;

  final double? width;
  final double height;
  final double radius;
  final BoxShape shape;

  @override
  State<NubiSkeleton> createState() => _NubiSkeletonState();
}

class _NubiSkeletonState extends State<NubiSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) {
      return _box(context, _baseColor(context), null);
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final base = _baseColor(context);
        final highlight = _highlightColor(context);
        final gradient = LinearGradient(
          begin: Alignment(-1 - 2 * _controller.value, 0),
          end: Alignment(1 - 2 * _controller.value, 0),
          colors: [base, highlight, base],
          stops: const [0.35, 0.5, 0.65],
        );
        return _box(context, base, gradient);
      },
    );
  }

  Widget _box(BuildContext context, Color base, Gradient? gradient) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: gradient == null ? base : null,
        gradient: gradient,
        shape: widget.shape,
        borderRadius: widget.shape == BoxShape.circle
            ? null
            : BorderRadius.circular(widget.radius),
      ),
    );
  }

  Color _baseColor(BuildContext context) => context.isDark
      ? Colors.white.withValues(alpha: 0.06)
      : Colors.black.withValues(alpha: 0.05);

  Color _highlightColor(BuildContext context) => context.isDark
      ? Colors.white.withValues(alpha: 0.12)
      : Colors.black.withValues(alpha: 0.02);
}