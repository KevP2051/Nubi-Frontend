import 'package:flutter/material.dart';

import '../../../../core/theme/nubi_colors.dart';
import '../../../../core/theme/nubi_motion.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';

class PasswordStrengthBar extends StatelessWidget {
  const PasswordStrengthBar({super.key, required this.password});

  final String password;

  static int scoreOf(String p) {
    if (p.isEmpty) return 0;
    var s = 0;
    if (p.length >= 8) s++;
    if (p.length >= 12) s++;
    if (RegExp(r'[A-Z]').hasMatch(p) && RegExp(r'[a-z]').hasMatch(p)) s++;
    if (RegExp(r'[0-9]').hasMatch(p)) s++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) s++;
    return s.clamp(0, 4);
  }

  @override
  Widget build(BuildContext context) {
    if (password.isEmpty) return const SizedBox.shrink();

    final score = scoreOf(password);
    final (label, color) = switch (score) {
      <= 1 => ('Débil', NubiColors.error),
      2 => ('Media', NubiColors.warning),
      3 => ('Buena', NubiColors.accent),
      _ => ('Fuerte', NubiColors.success),
    };

    return Padding(
      padding: const EdgeInsets.only(top: NubiSpace.xs),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: List.generate(4, (i) {
                final filled = i < score;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i == 3 ? 0 : 4),
                    child: AnimatedContainer(
                      duration: NubiDuration.fast,
                      curve: NubiCurves.easeOut,
                      height: 4,
                      decoration: BoxDecoration(
                        color: filled
                            ? color
                            : context.colors.outline.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(NubiRadius.pill),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(width: NubiSpace.sm),
          Text.rich(
            TextSpan(
              text: 'Seguridad: ',
              style: context.text.labelSmall,
              children: [
                TextSpan(
                  text: label,
                  style: context.text.labelSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}