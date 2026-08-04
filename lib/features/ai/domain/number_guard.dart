library;

class GuardVerdict {
  const GuardVerdict._({required this.approved, this.offendingNumber});

  const GuardVerdict.approved() : this._(approved: true);

  const GuardVerdict.rejected(double number)
      : this._(approved: false, offendingNumber: number);

  final bool approved;
  final double? offendingNumber;
}

const _tolerance = 0.001;

bool _isHarmless(double n) => n == 0 || n == 1 || n == 2;

GuardVerdict verifyNumbers(String text, Set<double> allowed) {
  for (final found in extractNumbers(text)) {
    if (_isHarmless(found)) continue;

    final permitted = allowed.any((a) => _sameNumber(a, found));
    if (!permitted) return GuardVerdict.rejected(found);
  }
  return const GuardVerdict.approved();
}

bool _sameNumber(double a, double b) {
  if (a == b) return true;

  final scale = a.abs() > b.abs() ? a.abs() : b.abs();
  if (scale == 0) return false;
  return (a - b).abs() / scale <= _tolerance;
}

List<double> extractNumbers(String text) {
  final matches = RegExp(r'\d[\d.,]*').allMatches(text);
  final numbers = <double>[];

  for (final match in matches) {
    final parsed = _parse(match.group(0)!);
    if (parsed != null) numbers.add(parsed);
  }
  return numbers;
}

double? _parse(String raw) {
  var value = raw.replaceAll(RegExp(r'[.,]+$'), '');
  if (value.isEmpty) return null;

  final hasComma = value.contains(',');
  if (hasComma) {
    value = value.replaceAll('.', '').replaceAll(',', '.');
    return double.tryParse(value);
  }

  value = value.replaceAllMapped(
      RegExp(r'\.(\d{3})(?=\D|$)'), (m) => m.group(1)!);
  return double.tryParse(value);
}