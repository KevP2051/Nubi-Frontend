import 'package:flutter/material.dart';

import '../theme/nubi_motion.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_tokens.dart';

Future<T?> showNubiBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isDismissible = true,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isDismissible: isDismissible,
    isScrollControlled: isScrollControlled,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    transitionAnimationController: null,
    builder: (context) => _NubiSheetContainer(child: builder(context)),
  );
}

class _NubiSheetContainer extends StatelessWidget {
  const _NubiSheetContainer({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(NubiRadius.sheet),
        ),
      ),
      padding: EdgeInsets.only(
        left: NubiSpace.lg,
        right: NubiSpace.lg,
        top: NubiSpace.sm,
        bottom: MediaQuery.viewInsetsOf(context).bottom + NubiSpace.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: NubiSpace.md),
            decoration: BoxDecoration(
              color: context.colors.outline,
              borderRadius: BorderRadius.circular(NubiRadius.pill),
            ),
          ),
          Flexible(child: child),
        ],
      ),
    );
  }
}

const Curve nubiSheetCurve = NubiCurves.drawer;