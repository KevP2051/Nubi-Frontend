import 'package:flutter/material.dart';

class NubiColors {
  const NubiColors._();

  static const primary = Color(0xFF7B4DFF);
  static const secondary = Color(0xFFFF5FA2);
  static const accent = Color(0xFF34D6E7);
  static const success = Color(0xFF2DD4A8);
  static const warning = Color(0xFFFFB347);
  static const error = Color(0xFFFF6B81);

  static const gold = Color(0xFFFFC44D);

  static const lightBackground = Color(0xFFF8F8FD);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightTextPrimary = Color(0xFF1F2030);
  static const lightTextSecondary = Color(0xFF77798A);
  static const lightDivider = Color(0xFFECECF5);

  static const lightSurfaceLowest = Color(0xFFFFFFFF);
  static const lightSurfaceLow = Color(0xFFFAFAFE);
  static const lightSurfaceContainer = Color(0xFFF4F4FB);
  static const lightSurfaceHigh = Color(0xFFEFEFF8);

  static const darkBackground = Color(0xFF0D0D18);
  static const darkSurface = Color(0xFF161624);
  static const darkCard = Color(0xFF1B1B2C);
  static const darkTextPrimary = Color(0xFFFFFFFF);
  static const darkTextSecondary = Color(0xFFA6A9C2);
  static const darkDivider = Color(0xFF2A2B40);

  static const darkSurfaceLowest = Color(0xFF0A0A14);
  static const darkSurfaceLow = Color(0xFF12121F);
  static const darkSurfaceContainer = Color(0xFF161624);
  static const darkSurfaceHigh = Color(0xFF222235);

  static const gradientBalance = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, Color(0xFF5B2FD6)],
  );

  static const gradientBalanceDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF553A9E), Color(0xFF412887)],
  );

  static const brandFillDark = Color(0xFF553A9E);

  static const accentInk = Color(0xFF158D9E);

  static const gradientPrimary = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF6D3BFF), Color(0xFFA445F7), Color(0xFFFF7A59)],
  );
  static const gradientSecondary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, primary],
  );
  static const gradientDecorative = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [warning, secondary],
  );

  static Color tint(Color color, {double opacity = 0.14}) =>
      color.withValues(alpha: opacity);
}