import 'package:flutter/painting.dart';

import '../theme/nubi_colors.dart';

class ColorHex {
  const ColorHex._();

  static Color parse(String? hex, {Color fallback = NubiColors.primary}) {
    if (hex == null) return fallback;
    var value = hex.trim().replaceFirst('#', '');
    if (value.length == 6) value = 'FF$value';
    final parsed = int.tryParse(value, radix: 16);
    return parsed == null ? fallback : Color(parsed);
  }
}