import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../../core/icons/nubi_icons.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/color_hex.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/nubi_card.dart';
import '../../../../core/widgets/nubi_list_tile.dart';
import '../../../../core/widgets/nubi_tag.dart';
import '../../data/models/dashboard_response.dart';
import 'section_header.dart';

class UpcomingSection extends StatelessWidget {
  const UpcomingSection({
    super.key,
    required this.items,
    required this.pendingCount,
  });

  final List<UpcomingItem> items;

  final int pendingCount;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty && pendingCount == 0) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Se viene',
          actionLabel: 'Ver todo',
          onAction: () => context.push(NubiRoutes.recurring),
        ),
        if (pendingCount > 0) ...[
          NubiCard(
            onTap: () => context.push(NubiRoutes.recurringPending),
            padding: const EdgeInsets.symmetric(
                horizontal: NubiSpace.md, vertical: NubiSpace.sm),
            child: Row(
              children: [
                Icon(PhosphorIconsRegular.bellRinging,
                    size: NubiIconSize.md, color: context.nubi.gold),
                const SizedBox(width: NubiSpace.sm),
                Expanded(
                  child: Text(
                    pendingCount == 1
                        ? '1 movimiento espera tu confirmación'
                        : '$pendingCount movimientos esperan tu confirmación',
                    style: context.text.bodyMedium,
                  ),
                ),
                Icon(Icons.chevron_right,
                    color: context.colors.onSurfaceVariant),
              ],
            ),
          ),
          const SizedBox(height: NubiSpace.xs),
        ],
        for (final item in items.take(3))
          NubiListTile(
            icon: NubiIcons.resolve(item.categoryIcon),
            iconColor: ColorHex.parse(item.categoryColor),
            title: item.description,
            subtitle: _when(item.daysUntil, item.nextOccurrenceDate),
            onTap: () =>
                context.push(NubiRoutes.recurringDetail(item.recurringId)),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(Money.format(item.amount), style: context.text.titleSmall),

                if (item.autoPost) ...[
                  const SizedBox(width: NubiSpace.xs),
                  const NubiTag(label: 'Auto', tone: NubiTagTone.brand),
                ],
              ],
            ),
          ),
      ],
    );
  }

  static String _when(int daysUntil, String date) => switch (daysUntil) {
        <= 0 => 'Hoy',
        1 => 'Mañana',
        _ => 'En $daysUntil días · ${Dates.dayMonth(date)}',
      };
}