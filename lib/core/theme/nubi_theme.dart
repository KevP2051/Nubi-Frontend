import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'nubi_colors.dart';
import 'nubi_semantics.dart';
import 'nubi_tokens.dart';
import 'nubi_typography.dart';

class NubiTheme {
  const NubiTheme._();

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final textPrimary =
        isDark ? NubiColors.darkTextPrimary : NubiColors.lightTextPrimary;
    final textSecondary =
        isDark ? NubiColors.darkTextSecondary : NubiColors.lightTextSecondary;
    final card = isDark ? NubiColors.darkCard : NubiColors.lightCard;
    final surface = isDark ? NubiColors.darkSurface : NubiColors.lightSurface;
    final divider = isDark ? NubiColors.darkDivider : NubiColors.lightDivider;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: NubiColors.primary,
      onPrimary: Colors.white,
      primaryContainer: NubiColors.primary.withValues(alpha: isDark ? 0.24 : 0.12),
      onPrimaryContainer: isDark ? Colors.white : NubiColors.primary,
      secondary: NubiColors.secondary,
      onSecondary: Colors.white,
      secondaryContainer: NubiColors.secondary.withValues(alpha: isDark ? 0.24 : 0.12),
      onSecondaryContainer: isDark ? Colors.white : NubiColors.secondary,
      tertiary: NubiColors.accent,
      onTertiary: Colors.white,
      tertiaryContainer: NubiColors.accent.withValues(alpha: isDark ? 0.24 : 0.12),
      onTertiaryContainer: isDark ? Colors.white : NubiColors.accent,
      error: NubiColors.error,
      onError: Colors.white,
      errorContainer: NubiColors.error.withValues(alpha: isDark ? 0.24 : 0.12),
      onErrorContainer: isDark ? Colors.white : NubiColors.error,
      surface: surface,
      onSurface: textPrimary,

      surfaceContainerLowest:
          isDark ? NubiColors.darkSurfaceLowest : NubiColors.lightSurfaceLowest,
      surfaceContainerLow:
          isDark ? NubiColors.darkSurfaceLow : NubiColors.lightSurfaceLow,
      surfaceContainer: isDark
          ? NubiColors.darkSurfaceContainer
          : NubiColors.lightSurfaceContainer,
      surfaceContainerHigh:
          isDark ? NubiColors.darkSurfaceHigh : NubiColors.lightSurfaceHigh,
      surfaceContainerHighest: card,
      onSurfaceVariant: textSecondary,
      outline: divider,
      outlineVariant: divider,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: isDark ? NubiColors.lightSurface : NubiColors.darkSurface,
      onInverseSurface: isDark ? NubiColors.lightTextPrimary : Colors.white,
      inversePrimary: NubiColors.accent,
    );

    final textTheme = NubiTypography.textTheme(textPrimary, textSecondary);

    final base = ThemeData(
      brightness: brightness,
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor:
          isDark ? NubiColors.darkBackground : NubiColors.lightBackground,
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
    );

    return base.copyWith(
      extensions: [NubiSemantics.of(brightness)],
      cardTheme: CardThemeData(
        color: card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NubiRadius.card),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NubiRadius.dialog),
        ),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        modalBarrierColor: Colors.black.withValues(alpha: 0.45),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(NubiRadius.sheet)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? NubiColors.darkCard
            : NubiColors.primary.withValues(alpha: 0.04),
        hintStyle: textTheme.bodyMedium?.copyWith(color: textSecondary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: NubiSpace.md,
          vertical: NubiSpace.md,
        ),
        border: _inputBorder(divider),
        enabledBorder: _inputBorder(Colors.transparent),
        focusedBorder: _inputBorder(NubiColors.primary, width: 1.6),
        errorBorder: _inputBorder(NubiColors.error, width: 1.4),
        focusedErrorBorder: _inputBorder(NubiColors.error, width: 1.6),
        errorStyle: textTheme.labelSmall?.copyWith(color: NubiColors.error),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: NubiColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        highlightElevation: 0,
        shape: CircleBorder(),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: card,
        side: BorderSide(color: divider),
        labelStyle: textTheme.labelMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NubiRadius.pill),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: NubiSpace.sm,
          vertical: NubiSpace.xs,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? NubiColors.darkCard : NubiColors.lightTextPrimary,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
        actionTextColor: NubiColors.accent,
        elevation: 0,
        insetPadding: const EdgeInsets.all(NubiSpace.md),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(NubiRadius.button),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? NubiColors.darkSurface : NubiColors.lightSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 68,
        indicatorColor: NubiColors.primary.withValues(alpha: 0.14),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color: selected ? NubiColors.primary : textSecondary,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: NubiIconSize.md,
            color: selected ? NubiColors.primary : textSecondary,
          );
        }),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: NubiColors.primary,
        linearTrackColor: Color(0x00000000),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isDark ? NubiColors.lightTextPrimary : NubiColors.darkSurface,
          borderRadius: BorderRadius.circular(NubiRadius.sm),
        ),
        textStyle: textTheme.labelSmall?.copyWith(color: Colors.white),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(color: textPrimary),
      ),
      dividerTheme: DividerThemeData(color: divider, thickness: 1, space: 1),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  static OutlineInputBorder _inputBorder(Color color, {double width = 1}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(NubiRadius.input),
        borderSide: color == Colors.transparent
            ? BorderSide.none
            : BorderSide(color: color, width: width),
      );
}