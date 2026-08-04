import 'package:flutter/material.dart';

import '../theme/nubi_motion.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

class NubiSegmentedControl<T> extends StatelessWidget {
  const NubiSegmentedControl({
    super.key,
    required this.segments,
    required this.value,
    required this.onChanged,
  });

  final List<NubiSegment<T>> segments;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final index = segments.indexWhere((s) => s.value == value);
    final selected = index < 0 ? 0 : index;

    return LayoutBuilder(
      builder: (context, constraints) {
        final segWidth = constraints.maxWidth / segments.length;
        return Container(
          height: 44,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: context.colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(NubiRadius.pill),
            border: Border.all(color: context.colors.outline),
          ),
          child: Stack(
            children: [
              AnimatedAlign(
                duration: NubiDuration.medium,
                curve: NubiCurves.easeInOut,
                alignment: Alignment(
                  segments.length == 1 ? 0 : (selected / (segments.length - 1)) * 2 - 1,
                  0,
                ),
                child: Container(
                  width: segWidth - 8,
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(NubiRadius.pill),
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < segments.length; i++)
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onChanged(segments[i].value),
                        child: Center(
                          child: Text(
                            segments[i].label,
                            style: context.text.labelMedium?.copyWith(
                              color: i == selected
                                  ? Colors.white
                                  : context.colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class NubiSegment<T> {
  const NubiSegment({required this.value, required this.label});
  final T value;
  final String label;
}