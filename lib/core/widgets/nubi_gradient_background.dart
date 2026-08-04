import 'package:flutter/material.dart';

import '../theme/nubi_colors.dart';
import 'nubi_blob.dart';

enum NubiBackdrop { plain, blobs }

class NubiGradientBackground extends StatefulWidget {
  const NubiGradientBackground({
    super.key,
    required this.child,
    this.backdrop = NubiBackdrop.plain,
  });

  final Widget child;
  final NubiBackdrop backdrop;

  @override
  State<NubiGradientBackground> createState() => _NubiGradientBackgroundState();
}

class _NubiGradientBackgroundState extends State<NubiGradientBackground> {

  final _scrolled = ValueNotifier<double>(0);

  @override
  void dispose() {
    _scrolled.dispose();
    super.dispose();
  }

  bool _track(ScrollMetrics metrics) {
    if (metrics.axis == Axis.vertical) _scrolled.value = metrics.pixels;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final base = isDark ? NubiColors.darkBackground : NubiColors.lightBackground;

    Widget content = Stack(
      children: [
        ..._decorations(context),
        Positioned.fill(child: widget.child),
      ],
    );

    if (widget.backdrop == NubiBackdrop.blobs) {

      content = NotificationListener<ScrollMetricsNotification>(
        onNotification: (n) => _track(n.metrics),
        child: NotificationListener<ScrollNotification>(
          onNotification: (n) => _track(n.metrics),
          child: content,
        ),
      );
    }

    return ColoredBox(color: base, child: content);
  }

  List<Widget> _decorations(BuildContext context) {
    if (widget.backdrop == NubiBackdrop.plain) return const [];

    final (from, to) = NubiBlobs.colorsFor(context);
    return [
      Positioned.fill(
        child: IgnorePointer(
          child: ValueListenableBuilder<double>(
            valueListenable: _scrolled,
            builder: (_, offset, blobs) => Transform.translate(
              offset: Offset(0, -offset),
              child: blobs,
            ),
            child: NubiBlobs(
              left: NubiBlobs.cloudLeft,
              right: NubiBlobs.cloudRight,
              from: from,
              to: to,
            ),
          ),
        ),
      ),
    ];
  }
}