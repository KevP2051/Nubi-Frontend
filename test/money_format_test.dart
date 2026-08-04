import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/utils/formatters.dart';

void main() {
  test('COP renders with a leading symbol and dot thousands', () {
    expect(Money.format(5230000), r'$5.230.000');
    expect(Money.format(0), r'$0');
    expect(Money.format(999), r'$999');
  });

  test('rounds to whole pesos, like the backend does', () {
    expect(Money.format(1234.56), r'$1.235');
  });

  test('negatives keep the sign in front of the symbol', () {
    expect(Money.format(-1000), r'-$1.000');
  });

  test('signed prefixes a + only when positive', () {
    expect(Money.signed(2800000), r'+$2.800.000');
    expect(Money.signed(-2800000), r'-$2.800.000');
    expect(Money.signed(0), r'$0');
  });
}
