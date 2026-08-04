import 'package:flutter/material.dart';

import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

class NubiEmptyState extends StatelessWidget {
  const NubiEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.action,
    this.tint,
  });

  final IconData icon;
  final String title;
  final String? message;

  final Widget? action;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final color = tint ?? context.colors.primary;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(NubiSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: context.isDark ? 0.16 : 0.09),
              ),
              child: Icon(icon, size: 36, color: color),
            ),
            const SizedBox(height: NubiSpace.lg),
            Text(
              title,
              style: context.text.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              const SizedBox(height: NubiSpace.xs),
              Text(
                message!,
                style: context.text.bodyMedium
                    ?.copyWith(color: context.colors.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: NubiSpace.lg),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}