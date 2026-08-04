import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../theme/nubi_colors.dart';
import '../theme/nubi_tokens.dart';

enum NubiSnackTone { neutral, success, error, warning }

class NubiSnackbar {
  const NubiSnackbar._();

  static void show(
    BuildContext context, {
    required String message,
    NubiSnackTone tone = NubiSnackTone.neutral,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final (icon, color) = _toneStyle(tone);

    final messenger = ScaffoldMessenger.of(context)..clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 4),
        content: Row(
          children: [
            Icon(icon, color: color, size: NubiIconSize.md),
            const SizedBox(width: NubiSpace.sm),
            Expanded(child: Text(message)),
          ],
        ),
        action: (actionLabel != null && onAction != null)
            ? SnackBarAction(label: actionLabel, onPressed: onAction)
            : null,
      ),
    );
  }

  static (IconData, Color) _toneStyle(NubiSnackTone tone) => switch (tone) {
        NubiSnackTone.neutral => (PhosphorIconsFill.info, NubiColors.accent),
        NubiSnackTone.success => (PhosphorIconsFill.checkCircle, NubiColors.success),
        NubiSnackTone.error => (PhosphorIconsFill.warningCircle, NubiColors.error),
        NubiSnackTone.warning => (PhosphorIconsFill.warning, NubiColors.warning),
      };
}