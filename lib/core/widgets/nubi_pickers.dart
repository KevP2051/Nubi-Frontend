import 'package:flutter/material.dart';

import '../icons/nubi_icons.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';
import '../utils/color_hex.dart';

const nubiCategoryPalette = <String>[
  '#7B4DFF', '#FF5FA2', '#34D6E7', '#2DD4A8', '#FFB347', '#FF6B81',
  '#4CAF50', '#FF9800', '#2196F3', '#795548', '#9C27B0', '#00BCD4',
  '#3F51B5', '#E91E63', '#607D8B', '#009688',
];

class NubiIconPicker extends StatelessWidget {
  const NubiIconPicker({super.key, required this.selected, required this.onSelected, required this.color});

  final String? selected;
  final ValueChanged<String> onSelected;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: NubiSpace.sm,
      runSpacing: NubiSpace.sm,
      children: [
        for (final name in NubiIcons.names)
          _Cell(
            selected: name == selected,
            selectedColor: color,
            onTap: () => onSelected(name),
            child: Icon(
              NubiIcons.resolve(name),
              size: NubiIconSize.md,
              color: name == selected ? Colors.white : context.colors.onSurface,
            ),
          ),
      ],
    );
  }
}

class NubiColorPicker extends StatelessWidget {
  const NubiColorPicker({super.key, required this.selected, required this.onSelected});

  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: NubiSpace.sm,
      runSpacing: NubiSpace.sm,
      children: [
        for (final hex in nubiCategoryPalette)
          GestureDetector(
            onTap: () => onSelected(hex),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: ColorHex.parse(hex),
                shape: BoxShape.circle,
                border: hex == selected
                    ? Border.all(color: context.colors.onSurface, width: 3)
                    : null,
              ),
              child: hex == selected
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : null,
            ),
          ),
      ],
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.child, required this.selected, required this.selectedColor, required this.onTap});
  final Widget child;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: selected ? selectedColor : context.colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(NubiRadius.sm),
          border: Border.all(color: context.colors.outline),
        ),
        child: child,
      ),
    );
  }
}