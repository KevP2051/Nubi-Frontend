import 'package:flutter/material.dart';

import '../theme/nubi_colors.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

class NubiSpinner extends StatelessWidget {
  const NubiSpinner({super.key, this.size = 28, this.color, this.strokeWidth = 3});

  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation(color ?? NubiColors.primary),
      ),
    );
  }
}

class NubiLoadingOverlay extends StatelessWidget {
  const NubiLoadingOverlay({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black.withValues(alpha: 0.45),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(NubiSpace.lg),
          decoration: BoxDecoration(
            color: context.colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(NubiRadius.dialog),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const NubiSpinner(),
              if (message != null) ...[
                const SizedBox(height: NubiSpace.md),
                Text(message!, style: context.text.bodyMedium),
              ],
            ],
          ),
        ),
      ),
    );
  }
}