import 'package:flutter/material.dart';

import '../theme/nubi_motion.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';
import 'nubi_pressable.dart';

class NubiChip extends StatelessWidget {
  const NubiChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return NubiPressable(
      onTap: onTap,
      borderRadius: BorderRadius.circular(NubiRadius.pill),
      child: AnimatedContainer(
        duration: NubiDuration.fast,
        curve: NubiCurves.easeOut,
        padding: const EdgeInsets.symmetric(
          horizontal: NubiSpace.md,
          vertical: NubiSpace.xs + 2,
        ),
        decoration: BoxDecoration(
          color: selected
              ? context.colors.primary
              : context.colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(NubiRadius.pill),
          border: selected ? null : Border.all(color: context.colors.outline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: NubiIconSize.sm,
                color: selected ? Colors.white : context.colors.onSurfaceVariant,
              ),
              const SizedBox(width: NubiSpace.xxs),
            ],
            Text(
              label,
              style: context.text.labelMedium?.copyWith(
                color: selected ? Colors.white : context.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}