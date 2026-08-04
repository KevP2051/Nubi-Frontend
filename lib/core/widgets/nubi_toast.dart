import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../theme/nubi_colors.dart';
import '../theme/nubi_motion.dart';
import '../theme/nubi_semantics.dart';
import '../theme/nubi_shadows.dart';
import '../theme/nubi_tokens.dart';

enum NubiToastTone { neutral, success, error }

class NubiToast {
  const NubiToast._();

  static void show(
    BuildContext context, {
    required String message,
    NubiToastTone tone = NubiToastTone.neutral,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.of(context);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => _ToastWidget(
        message: message,
        tone: tone,
        duration: duration,
        onDismissed: () => entry.remove(),
      ),
    );
    overlay.insert(entry);
  }
}

class _ToastWidget extends StatefulWidget {
  const _ToastWidget({
    required this.message,
    required this.tone,
    required this.duration,
    required this.onDismissed,
  });

  final String message;
  final NubiToastTone tone;
  final Duration duration;
  final VoidCallback onDismissed;

  @override
  State<_ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<_ToastWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: NubiDuration.medium,
    reverseDuration: NubiDuration.exit,
  );

  @override
  void initState() {
    super.initState();
    _controller.forward();
    Future.delayed(widget.duration, _dismiss);
  }

  Future<void> _dismiss() async {
    if (!mounted) return;
    await _controller.reverse();
    widget.onDismissed();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(parent: _controller, curve: NubiCurves.easeOut);
    final (icon, color) = _style(widget.tone);

    return Positioned(
      top: MediaQuery.paddingOf(context).top + NubiSpace.xs,
      left: NubiSpace.md,
      right: NubiSpace.md,
      child: IgnorePointer(
        child: FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, -0.4),
              end: Offset.zero,
            ).animate(curved),
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: NubiSpace.md,
                  vertical: NubiSpace.sm,
                ),
                decoration: BoxDecoration(
                  color: context.colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(NubiRadius.button),
                  boxShadow: NubiShadows.card(Theme.of(context).brightness),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, color: color, size: NubiIconSize.md),
                    const SizedBox(width: NubiSpace.sm),
                    Flexible(
                      child: Text(widget.message, style: context.text.bodyMedium),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  (IconData, Color) _style(NubiToastTone tone) => switch (tone) {
        NubiToastTone.neutral => (PhosphorIconsFill.info, NubiColors.accent),
        NubiToastTone.success => (PhosphorIconsFill.checkCircle, NubiColors.success),
        NubiToastTone.error => (PhosphorIconsFill.warningCircle, NubiColors.error),
      };
}