import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/nubi_colors.dart';
import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/widgets/nubi_pressable.dart';
import '../application/assistant_controller.dart';

class AssistantEntryCard extends ConsumerWidget {
  const AssistantEntryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(assistantReadyProvider)) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: NubiSpace.md),
      child: NubiPressable(
        onTap: () => context.push(NubiRoutes.chat),
        child: Container(
          padding: const EdgeInsets.all(NubiSpace.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(NubiRadius.card),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                NubiColors.primary
                    .withValues(alpha: context.isDark ? 0.22 : 0.10),
                NubiColors.accent
                    .withValues(alpha: context.isDark ? 0.16 : 0.08),
              ],
            ),
            border: Border.all(
              color: NubiColors.primary
                  .withValues(alpha: context.isDark ? 0.30 : 0.16),
            ),
          ),
          child: Row(
            children: [
              const _SparkMark(),
              const SizedBox(width: NubiSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Habla con Nubi',
                      style: context.text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Pregúntale por tu mes. Responde sin conexión.',
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: NubiSpace.xs),
              Icon(
                PhosphorIconsRegular.caretRight,
                size: NubiIconSize.sm,
                color: context.colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SparkMark extends StatelessWidget {
  const _SparkMark();

  static const size = 40.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: NubiColors.gradientPrimary,
        borderRadius: BorderRadius.circular(size / 3),
      ),
      child: Icon(
        PhosphorIconsFill.sparkle,
        size: size * 0.5,
        color: Colors.white,
      ),
    );
  }
}