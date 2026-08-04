import 'package:flutter/material.dart';

import '../theme/nubi_colors.dart';

typedef BlobPuff = ({double x, double y, double r});

typedef BlobShape = ({List<BlobPuff> puffs, double aspect});

class NubiBlobs extends StatelessWidget {
  const NubiBlobs({
    super.key,
    required this.left,
    required this.right,
    required this.from,
    required this.to,
  });

  static const cloudLeft = (
    puffs: <BlobPuff>[
      (x: 0.12, y: 0.54, r: 0.21),
      (x: 0.34, y: 0.36, r: 0.27),
      (x: 0.61, y: 0.27, r: 0.27),
      (x: 0.86, y: 0.44, r: 0.22),
      (x: 0.47, y: 0.58, r: 0.24),
    ],
    aspect: 0.82,
  );

  static const cloudRight = (
    puffs: <BlobPuff>[
      (x: 0.70, y: 0.30, r: 0.30),
      (x: 0.29, y: 0.43, r: 0.29),
      (x: 0.64, y: 0.72, r: 0.30),
    ],
    aspect: 1.02,
  );

  final BlobShape left;
  final BlobShape right;

  final Color from;
  final Color to;

  static (Color, Color) colorsFor(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return dark
        ? (
            NubiColors.primary.withValues(alpha: 0.85),
            const Color(0xFF9B6DFF).withValues(alpha: 0.22),
          )
        : (
            const Color(0xFF9B72FF).withValues(alpha: 0.80),
            const Color(0xFFE9D9FF).withValues(alpha: 0.28),
          );
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _BlobsPainter(
        left: left,
        right: right,
        from: from,
        to: to,
      ),
    );
  }
}

class _BlobsPainter extends CustomPainter {
  const _BlobsPainter({
    required this.left,
    required this.right,
    required this.from,
    required this.to,
  });

  final BlobShape left;
  final BlobShape right;
  final Color from;
  final Color to;

  static const _blur = 0.006;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final w = size.width;
    final leftW = w * 0.54;
    final rightW = w * 0.40;

    _mass(
      canvas,
      shape: left,
      width: leftW,
      origin: Offset(-w * 0.16, -leftW * left.aspect * 0.40),
      lightFromLeft: true,
    );
    _mass(
      canvas,
      shape: right,
      width: rightW,
      origin: Offset(w - rightW + w * 0.11, -rightW * right.aspect * 0.10),
      lightFromLeft: false,
    );
  }

  void _mass(
    Canvas canvas, {
    required BlobShape shape,
    required double width,
    required Offset origin,
    required bool lightFromLeft,
  }) {

    var path = Path();
    for (final p in shape.puffs) {
      path = Path.combine(
        PathOperation.union,
        path,
        Path()
          ..addOval(Rect.fromCircle(
            center: origin + Offset(p.x * width, p.y * width),
            radius: p.r * width,
          )),
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: lightFromLeft ? Alignment.topLeft : Alignment.topRight,
          end: lightFromLeft ? Alignment.bottomRight : Alignment.bottomLeft,
          colors: [from, to],
        ).createShader(path.getBounds())
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, width * _blur),
    );
  }

  @override
  bool shouldRepaint(_BlobsPainter old) =>
      old.from != from ||
      old.to != to ||
      old.left != left ||
      old.right != right;
}