import 'package:flutter_test/flutter_test.dart';

import 'package:nubi/core/widgets/nubi_amount_field.dart';

/// The app displays money es-CO style ("$25.000"), and the amount field accepts
/// both `.` and `,`. Reading "25.000" as twenty-five would record 25 pesos
/// where the user meant 25 thousand — a silent 1000x error on every money form
/// in the app.
void main() {
  group('plain digits', () {
    test('parses without separators', () {
      expect(parseAmount('25000'), 25000);
      expect(parseAmount('7'), 7);
    });
  });

  group('dot as thousands separator (es-CO)', () {
    test('groups of three collapse', () {
      expect(parseAmount('25.000'), 25000);
      expect(parseAmount('1.234.567'), 1234567);
      expect(parseAmount('900.000'), 900000);
    });

    test('a lone dot not in a group of three stays a decimal point', () {
      // Someone typing English-style still gets what they meant.
      expect(parseAmount('25.5'), 25.5);
      expect(parseAmount('25.50'), 25.5);
    });
  });

  group('comma as decimal separator (es-CO)', () {
    test('comma alone is the decimal point', () {
      expect(parseAmount('25000,50'), 25000.5);
      expect(parseAmount('0,5', allowZero: true), 0.5);
    });
  });

  group('both separators', () {
    test('the rightmost one is the decimal', () {
      expect(parseAmount('25.000,50'), 25000.5);
      expect(parseAmount('1.234.567,89'), 1234567.89);
      // English style: dot decimal, comma grouping.
      expect(parseAmount('25,000.50'), 25000.5);
    });
  });

  group('rejections', () {
    test('zero only passes when explicitly allowed', () {
      expect(parseAmount('0'), isNull);
      expect(parseAmount('0', allowZero: true), 0);
      expect(parseAmount('0,00'), isNull);
    });

    test('empty and non-numeric are null', () {
      expect(parseAmount(''), isNull);
      expect(parseAmount('   '), isNull);
      expect(parseAmount('abc'), isNull);
    });

    test('negatives are null — the sign comes from the category', () {
      expect(parseAmount('-500'), isNull);
    });
  });
}
