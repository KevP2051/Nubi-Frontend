import 'package:flutter/material.dart';

import '../theme/nubi_motion.dart';
import '../theme/nubi_semantics.dart';

class NubiProgressBar extends StatelessWidget {
  const NubiProgressBar({
    super.key,
    required this.value,
    this.height = 8,
    this.gradient,
    this.trackColor,
  });

  final double value;
  final double height;
  final Gradient? gradient;
  final Color? trackColor;

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    final fillGradient = gradient ?? context.nubi.gradientPrimary;

    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: Stack(
        children: [
          Container(
            height: height,
            color: trackColor ?? context.colors.outline.withValues(alpha: 0.5),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: clamped),
                duration: context.reduceMotion ? Duration.zero : NubiDuration.slow,
                curve: NubiCurves.easeOut,
                builder: (context, v, _) => Container(
                  height: height,
                  width: constraints.maxWidth * v,
                  decoration: BoxDecoration(
                    gradient: fillGradient,
                    borderRadius: BorderRadius.circular(height),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}