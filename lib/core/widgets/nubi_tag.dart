import 'package:flutter/material.dart';

import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

enum NubiTagTone { neutral, positive, negative, warning, brand }

class NubiTag extends StatelessWidget {
  const NubiTag({
    super.key,
    required this.label,
    this.tone = NubiTagTone.neutral,
    this.icon,
  });

  final String label;
  final NubiTagTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final color = _color(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: NubiSpace.xs,
        vertical: NubiSpace.xxs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(NubiRadius.xs),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: NubiSpace.xxs),
          ],
          Text(
            label,
            style: context.text.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Color _color(BuildContext context) => switch (tone) {
        NubiTagTone.neutral => context.colors.onSurfaceVariant,
        NubiTagTone.positive => context.nubi.positive,
        NubiTagTone.negative => context.nubi.negative,
        NubiTagTone.warning => context.nubi.warning,
        NubiTagTone.brand => context.colors.primary,
      };
}