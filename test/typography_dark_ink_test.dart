import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/theme/nubi_colors.dart';
import 'package:nubi/core/theme/nubi_typography.dart';

void main() {
  test('every text slot takes the theme ink, including the un-restyled ones',
      () {
    final dark = NubiTypography.textTheme(
        NubiColors.darkTextPrimary, NubiColors.darkTextSecondary);

    // titleSmall / headlineMedium / headlineLarge / displaySmall are not
    // re-styled by NubiTypography. They used to keep the light seed's near-black
    // ink and disappeared on dark surfaces.
    for (final style in [
      dark.titleSmall,
      dark.headlineMedium,
      dark.headlineLarge,
      dark.displaySmall,
      dark.titleMedium,
      dark.bodyMedium,
    ]) {
      expect(style?.color, NubiColors.darkTextPrimary);
    }

    // The two deliberately-muted slots keep their own color.
    expect(dark.bodySmall?.color, NubiColors.darkTextSecondary);
    expect(dark.labelSmall?.color, NubiColors.darkTextSecondary);
  });

  test('light theme still gets light-mode ink', () {
    final light = NubiTypography.textTheme(
        NubiColors.lightTextPrimary, NubiColors.lightTextSecondary);
    expect(light.titleSmall?.color, NubiColors.lightTextPrimary);
    expect(light.bodySmall?.color, NubiColors.lightTextSecondary);
  });
}
