import 'package:flutter/widgets.dart';

class NubiDuration {
  const NubiDuration._();
  static const Duration press = Duration(milliseconds: 130);
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);
  static const Duration exit = Duration(milliseconds: 200);
}

class NubiCurves {
  const NubiCurves._();

  static const Cubic easeOut = Cubic(0.23, 1.0, 0.32, 1.0);
  static const Cubic easeInOut = Cubic(0.77, 0.0, 0.175, 1.0);
  static const Cubic drawer = Cubic(0.32, 0.72, 0.0, 1.0);
}