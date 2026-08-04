import 'package:flutter/material.dart';

import '../theme/nubi_semantics.dart';
import '../theme/nubi_shadows.dart';
import '../theme/nubi_tokens.dart';
import 'nubi_pressable.dart';

class NubiCard extends StatelessWidget {
  const NubiCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(NubiSpace.lg),
    this.onTap,
    this.gradient,
    this.color,
    this.radius = NubiRadius.card,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Gradient? gradient;

  final Color? color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    final fill = gradient;

    final container = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: fill == null ? (color ?? context.colors.surfaceContainerHighest) : null,
        gradient: fill,
        borderRadius: borderRadius,
        boxShadow: fill == null
            ? NubiShadows.card(Theme.of(context).brightness)
            : NubiShadows.glow(
                fill.colors.first,
                opacity: context.isDark ? 0.35 : 0.25,
              ),
      ),
      child: child,
    );

    if (onTap == null) return container;
    return NubiPressable(
      onTap: onTap,
      borderRadius: borderRadius,
      child: container,
    );
  }
}