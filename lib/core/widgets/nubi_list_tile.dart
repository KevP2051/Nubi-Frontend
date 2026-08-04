import 'package:flutter/material.dart';

import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';
import 'nubi_icon_badge.dart';
import 'nubi_pressable.dart';

class NubiListTile extends StatelessWidget {
  const NubiListTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return NubiPressable(
      onTap: onTap,
      borderRadius: BorderRadius.circular(NubiRadius.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: NubiSpace.xs),
        child: Row(
          children: [
            NubiIconBadge(icon: icon, color: iconColor),
            const SizedBox(width: NubiSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleMedium,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: NubiSpace.sm),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}