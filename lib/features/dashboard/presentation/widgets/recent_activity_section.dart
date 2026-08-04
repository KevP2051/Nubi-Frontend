import 'package:flutter/material.dart';

import '../../../../core/icons/nubi_icons.dart';
import '../../../../core/theme/nubi_semantics.dart';
import '../../../../core/theme/nubi_tokens.dart';
import '../../../../core/utils/color_hex.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/nubi_card.dart';
import '../../../../core/widgets/nubi_list_tile.dart';
import '../../data/models/dashboard_response.dart';
import 'section_header.dart';

class RecentActivitySection extends StatelessWidget {
  const RecentActivitySection({
    super.key,
    required this.items,
    required this.onSeeAll,
  });

  final List<RecentTransaction> items;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: 'Movimientos recientes',
          actionLabel: 'Ver todo',
          onAction: onSeeAll,
        ),
        const SizedBox(height: NubiSpace.sm),
        NubiCard(
          padding: const EdgeInsets.symmetric(
            horizontal: NubiSpace.md,
            vertical: NubiSpace.xs,
          ),
          child: Column(
            children: [
              for (final t in items)
                NubiListTile(
                  icon: NubiIcons.resolve(t.categoryIcon),
                  iconColor: ColorHex.parse(t.categoryColor),
                  title: t.description,
                  subtitle: t.categoryName,
                  trailing: Text(
                    (t.isIncome ? '+' : '-') + Money.format(t.amount),
                    style: context.text.titleMedium?.copyWith(
                      color: t.isIncome ? context.nubi.income : context.colors.onSurface,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}