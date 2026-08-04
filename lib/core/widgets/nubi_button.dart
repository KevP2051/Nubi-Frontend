import 'package:flutter/material.dart';

import '../theme/nubi_colors.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_shadows.dart';
import '../theme/nubi_tokens.dart';
import 'nubi_pressable.dart';

enum NubiButtonVariant { primary, secondary, ghost, danger }

enum NubiButtonSize { small, medium, large }

class NubiButton extends StatelessWidget {
  const NubiButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = NubiButtonVariant.primary,
    this.size = NubiButtonSize.large,
    this.icon,
    this.busy = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final NubiButtonVariant variant;
  final NubiButtonSize size;
  final IconData? icon;
  final bool busy;
  final bool expand;

  bool get _disabled => onPressed == null || busy;

  double get _height => switch (size) {
        NubiButtonSize.small => 42,
        NubiButtonSize.medium => 48,
        NubiButtonSize.large => NubiSizes.buttonHeight,
      };

  @override
  Widget build(BuildContext context) {
    final fg = _foreground(context);

    final content = Center(
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (busy)
            SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(fg),
              ),
            )
          else if (icon != null) ...[
            Icon(icon, size: NubiIconSize.sm, color: fg),
            const SizedBox(width: NubiSpace.xs),
          ],
          if (!busy)
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: context.text.labelLarge?.copyWith(color: fg),
              ),
            ),
        ],
      ),
    );

    return Opacity(
      opacity: _disabled ? 0.5 : 1,
      child: NubiPressable(
        onTap: _disabled ? null : onPressed,
        borderRadius: BorderRadius.circular(NubiRadius.button),
        child: Container(
          height: _height,
          padding: const EdgeInsets.symmetric(horizontal: NubiSpace.lg),
          decoration: _decoration(context),
          child: content,
        ),
      ),
    );
  }

  Color _foreground(BuildContext context) => switch (variant) {
        NubiButtonVariant.primary || NubiButtonVariant.danger => Colors.white,
        NubiButtonVariant.secondary || NubiButtonVariant.ghost => NubiColors.primary,
      };

  BoxDecoration _decoration(BuildContext context) {
    final radius = BorderRadius.circular(NubiRadius.button);
    switch (variant) {
      case NubiButtonVariant.primary:
        return BoxDecoration(
          color: NubiColors.primary,
          borderRadius: radius,
          boxShadow: _disabled
              ? null
              : NubiShadows.glow(NubiColors.primary, opacity: 0.22),
        );
      case NubiButtonVariant.danger:
        return BoxDecoration(
          color: NubiColors.error,
          borderRadius: radius,
          boxShadow: _disabled ? null : NubiShadows.glow(NubiColors.error, opacity: 0.3),
        );
      case NubiButtonVariant.secondary:
        return BoxDecoration(
          color: context.colors.surfaceContainerHighest,
          borderRadius: radius,
          border: Border.all(
            color: NubiColors.primary.withValues(alpha: 0.35),
            width: 1.5,
          ),
        );
      case NubiButtonVariant.ghost:
        return BoxDecoration(borderRadius: radius);
    }
  }
}

class NubiIconButton extends StatelessWidget {
  const NubiIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.filled = false,
    this.size = NubiSizes.minTouchTarget,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final bool filled;
  final double size;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null;
    final child = NubiPressable(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(size),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled ? NubiColors.primary : context.colors.surfaceContainerHighest,
          border: filled ? null : Border.all(color: context.colors.outline),
          boxShadow: filled && !disabled
              ? NubiShadows.glow(NubiColors.primary, opacity: 0.25)
              : null,
        ),
        child: Icon(
          icon,
          size: NubiIconSize.md,
          color: filled ? Colors.white : context.colors.onSurface,
        ),
      ),
    );

    if (tooltip == null) return child;
    return Tooltip(message: tooltip!, child: child);
  }
}