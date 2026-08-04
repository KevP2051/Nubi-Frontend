import 'package:flutter/material.dart';

import 'nubi_colors.dart';

@immutable
class NubiSemantics extends ThemeExtension<NubiSemantics> {
  const NubiSemantics({
    required this.income,
    required this.expense,
    required this.positive,
    required this.negative,
    required this.warning,
    required this.gold,
    required this.gradientPrimary,
    required this.gradientSecondary,
    required this.gradientDecorative,
    required this.gradientBalance,
    required this.brandFill,
    required this.accentInk,
  });

  final Color income;

  final Color expense;

  final Color positive;
  final Color negative;
  final Color warning;
  final Color gold;

  final Gradient gradientPrimary;
  final Gradient gradientSecondary;
  final Gradient gradientDecorative;

  final Gradient gradientBalance;
  final Color brandFill;
  final Color accentInk;

  factory NubiSemantics.of(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return NubiSemantics(
      income: NubiColors.success,
      expense: dark ? NubiColors.darkTextPrimary : NubiColors.lightTextPrimary,
      positive: NubiColors.success,
      negative: NubiColors.error,
      warning: NubiColors.warning,
      gold: NubiColors.gold,
      gradientPrimary: NubiColors.gradientPrimary,
      gradientSecondary: NubiColors.gradientSecondary,
      gradientDecorative: NubiColors.gradientDecorative,
      gradientBalance: dark
          ? NubiColors.gradientBalanceDark
          : NubiColors.gradientBalance,
      brandFill: dark ? NubiColors.brandFillDark : NubiColors.primary,
      accentInk: dark ? NubiColors.accent : NubiColors.accentInk,
    );
  }

  @override
  NubiSemantics copyWith({
    Color? income,
    Color? expense,
    Color? positive,
    Color? negative,
    Color? warning,
    Color? gold,
    Gradient? gradientPrimary,
    Gradient? gradientSecondary,
    Gradient? gradientDecorative,
    Gradient? gradientBalance,
    Color? brandFill,
    Color? accentInk,
  }) {
    return NubiSemantics(
      income: income ?? this.income,
      expense: expense ?? this.expense,
      positive: positive ?? this.positive,
      negative: negative ?? this.negative,
      warning: warning ?? this.warning,
      gold: gold ?? this.gold,
      gradientPrimary: gradientPrimary ?? this.gradientPrimary,
      gradientSecondary: gradientSecondary ?? this.gradientSecondary,
      gradientDecorative: gradientDecorative ?? this.gradientDecorative,
      gradientBalance: gradientBalance ?? this.gradientBalance,
      brandFill: brandFill ?? this.brandFill,
      accentInk: accentInk ?? this.accentInk,
    );
  }

  @override
  NubiSemantics lerp(ThemeExtension<NubiSemantics>? other, double t) {
    if (other is! NubiSemantics) return this;
    return NubiSemantics(
      income: Color.lerp(income, other.income, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      gold: Color.lerp(gold, other.gold, t)!,

      gradientPrimary: t < 0.5 ? gradientPrimary : other.gradientPrimary,
      gradientSecondary: t < 0.5 ? gradientSecondary : other.gradientSecondary,
      gradientDecorative: t < 0.5 ? gradientDecorative : other.gradientDecorative,
      gradientBalance: t < 0.5 ? gradientBalance : other.gradientBalance,
      brandFill: Color.lerp(brandFill, other.brandFill, t)!,
      accentInk: Color.lerp(accentInk, other.accentInk, t)!,
    );
  }
}

extension NubiThemeX on BuildContext {
  NubiSemantics get nubi =>
      Theme.of(this).extension<NubiSemantics>() ??
      NubiSemantics.of(Theme.of(this).brightness);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  bool get reduceMotion => MediaQuery.disableAnimationsOf(this);
}