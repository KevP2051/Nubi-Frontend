import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/nubi_motion.dart';
import '../theme/nubi_semantics.dart';

class NubiEntrance extends StatelessWidget {
  const NubiEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.offsetY = 10,
  });

  final Widget child;
  final int index;
  final double offsetY;

  static List<Widget> stagger(List<Widget> blocks, {int from = 0}) => [
        for (var i = 0; i < blocks.length; i++)
          NubiEntrance(index: from + i, child: blocks[i]),
      ];

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) {
      return child.animate().fadeIn(duration: NubiDuration.fast);
    }
    final delay = Duration(milliseconds: 40 * index);
    return child
        .animate()
        .fadeIn(delay: delay, duration: NubiDuration.medium, curve: NubiCurves.easeOut)
        .slideY(
          begin: offsetY / 100,
          end: 0,
          delay: delay,
          duration: NubiDuration.medium,
          curve: NubiCurves.easeOut,
        );
  }
}