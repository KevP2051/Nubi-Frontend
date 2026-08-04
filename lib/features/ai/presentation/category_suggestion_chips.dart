import 'package:flutter/material.dart';

import '../../../core/theme/nubi_semantics.dart';
import '../../../core/theme/nubi_tokens.dart';
import '../../../core/icons/nubi_icons.dart';
import '../../../core/utils/color_hex.dart';
import '../../categories/data/models/category.dart';

class CategorySuggestionChips extends StatelessWidget {
  const CategorySuggestionChips({
    required this.suggestions,
    required this.onPick,
    super.key,
  });

  final List<Category> suggestions;
  final ValueChanged<Category> onPick;

  @override
  Widget build(BuildContext context) {
    if (suggestions.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: NubiSpace.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('¿Es alguna de estas?',
              style: context.text.labelMedium
                  ?.copyWith(color: context.colors.onSurfaceVariant)),
          const SizedBox(height: NubiSpace.xs),
          Wrap(
            spacing: NubiSpace.sm,
            runSpacing: NubiSpace.xs,
            children: [
              for (final category in suggestions)
                ActionChip(
                  avatar: Icon(
                    NubiIcons.resolve(category.icon),
                    size: NubiIconSize.sm,
                    color: ColorHex.parse(category.color),
                  ),
                  label: Text(category.name),
                  onPressed: () => onPick(category),
                ),
            ],
          ),
        ],
      ),
    );
  }
}