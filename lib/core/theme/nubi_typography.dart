import 'package:flutter/material.dart';

class NubiTypography {
  const NubiTypography._();

  static const fontFamily = 'Plus Jakarta Sans';

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  static TextTheme textTheme(Color primary, Color secondary) {

    final base = ThemeData(brightness: Brightness.light).textTheme.apply(
          fontFamily: fontFamily,
          bodyColor: primary,
          displayColor: primary,
        );

    TextStyle style(
      TextStyle? from, {
      required double size,
      required FontWeight weight,
      Color? color,
      double? height,
      double letterSpacing = 0,
    }) =>
        (from ?? const TextStyle()).copyWith(
          fontSize: size,
          fontWeight: weight,
          color: color ?? primary,
          height: height,
          letterSpacing: letterSpacing,
        );

    return base.copyWith(

      displayLarge: style(base.displayLarge,
          size: 34, weight: FontWeight.w700, height: 1.1, letterSpacing: -0.5)
          .copyWith(fontFeatures: _tabular),
      displayMedium: style(base.displayMedium,
          size: 28, weight: FontWeight.w700, height: 1.15, letterSpacing: -0.5)
          .copyWith(fontFeatures: _tabular),

      headlineSmall:
          style(base.headlineSmall, size: 22, weight: FontWeight.w700, height: 1.2),
      titleLarge:
          style(base.titleLarge, size: 18, weight: FontWeight.w600, height: 1.25),
      titleMedium:
          style(base.titleMedium, size: 16, weight: FontWeight.w600, height: 1.3),

      bodyLarge:
          style(base.bodyLarge, size: 15, weight: FontWeight.w500, height: 1.45),
      bodyMedium: style(base.bodyMedium,
          size: 14, weight: FontWeight.w400, color: primary, height: 1.45),
      bodySmall: style(base.bodySmall,
          size: 13, weight: FontWeight.w400, color: secondary, height: 1.4),

      labelLarge:
          style(base.labelLarge, size: 15, weight: FontWeight.w600, height: 1.2),
      labelMedium:
          style(base.labelMedium, size: 13, weight: FontWeight.w600, height: 1.2),
      labelSmall: style(base.labelSmall,
          size: 12, weight: FontWeight.w500, color: secondary, height: 1.2),
    );
  }

  static TextStyle amount({required Color color, double size = 34}) => TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        fontWeight: FontWeight.w700,
        color: color,
        letterSpacing: -0.5,
        fontFeatures: _tabular,
      );
}