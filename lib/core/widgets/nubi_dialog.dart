import 'package:flutter/material.dart';

import '../theme/nubi_motion.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';
import 'nubi_button.dart';

Future<T?> showNubiDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    transitionDuration: NubiDuration.medium,
    pageBuilder: (context, _, _) => Center(
      child: Padding(
        padding: const EdgeInsets.all(NubiSpace.lg),
        child: Material(
          color: Colors.transparent,
          child: builder(context),
        ),
      ),
    ),
    transitionBuilder: (context, anim, _, child) {
      final curved = CurvedAnimation(parent: anim, curve: NubiCurves.easeOut);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween(begin: 0.95, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}

Future<bool> showNubiConfirm({
  required BuildContext context,
  required String title,
  required String message,
  String confirmLabel = 'Confirmar',
  String cancelLabel = 'Cancelar',
  bool destructive = false,
}) async {
  final result = await showNubiDialog<bool>(
    context: context,
    builder: (context) => Container(
      padding: const EdgeInsets.all(NubiSpace.lg),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(NubiRadius.dialog),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: context.text.titleLarge, textAlign: TextAlign.center),
          const SizedBox(height: NubiSpace.xs),
          Text(
            message,
            style: context.text.bodyMedium
                ?.copyWith(color: context.colors.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: NubiSpace.lg),
          NubiButton(
            label: confirmLabel,
            variant: destructive
                ? NubiButtonVariant.danger
                : NubiButtonVariant.primary,
            onPressed: () => Navigator.of(context).pop(true),
          ),
          const SizedBox(height: NubiSpace.xs),
          NubiButton(
            label: cancelLabel,
            variant: NubiButtonVariant.ghost,
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    ),
  );
  return result ?? false;
}