import 'package:flutter/material.dart';

import '../theme/nubi_tokens.dart';

class NubiIconBadge extends StatelessWidget {
  const NubiIconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 44,
    this.radius = NubiRadius.sm,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(icon, color: color, size: size * 0.5),
    );
  }
}