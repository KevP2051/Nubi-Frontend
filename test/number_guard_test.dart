import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/features/ai/domain/number_guard.dart';

/// Este guardrail es lo único que separa "el modelo se inventó una cifra" de
/// "el usuario vio una cifra falsa sobre su dinero". Si falla, falla en
/// silencio y con apariencia de acierto.
void main() {
  group('extraer cifras', () {
    test('lee el formato de la app: punto de miles, coma decimal', () {
      expect(extractNumbers('Gastaste \$1.234.567 este mes'), [1234567]);
      expect(extractNumbers('Subiste un 15,5%'), [15.5]);
      expect(extractNumbers('Son 1.200.000,50 pesos'), [1200000.50]);
    });

    test('el punto final de la frase no es parte del número', () {
      expect(extractNumbers('Gastaste 1.500.'), [1500]);
    });

    test('un punto con tres dígitos detrás es de miles, no decimal', () {
      expect(extractNumbers('1.500'), [1500]);
      // Con una o dos cifras detrás solo puede ser decimal.
      expect(extractNumbers('1.5'), [1.5]);
    });

    test('un texto sin cifras no devuelve nada', () {
      expect(extractNumbers('Vas bien este mes, sigue así'), isEmpty);
    });
  });

  group('aprueba', () {
    test('cuando cada cifra del texto venía en los datos', () {
      final verdict = verifyNumbers(
        'En julio gastaste \$1.234.567, un 15% más que en junio.',
        {1234567, 15, 7},
      );
      expect(verdict.approved, isTrue);
    });

    test('un redondeo de céntimos al copiar', () {
      // Se le pasó 1.234.567,89 y escribió el entero: es el mismo dinero.
      final verdict = verifyNumbers('Gastaste \$1.234.568', {1234567.89});
      expect(verdict.approved, isTrue);
    });

    test('números que son lenguaje, no datos', () {
      final verdict = verifyNumbers(
          'Tienes 2 categorías por encima del tope y 1 al límite', {});
      expect(verdict.approved, isTrue,
          reason: '"un" y "dos" son palabras; nadie se cree su saldo por ellas');
    });

    test('un texto sin cifras', () {
      expect(verifyNumbers('Vas bien este mes', {}).approved, isTrue);
    });
  });

  group('rechaza', () {
    test('una cifra que nadie le dio', () {
      final verdict = verifyNumbers(
        'En julio gastaste \$1.234.567 y ahorraste \$500.000.',
        {1234567}, // el ahorro nunca se le pasó: se lo inventó
      );
      expect(verdict.approved, isFalse);
      expect(verdict.offendingNumber, 500000);
    });

    test('un total mal sumado, aunque los sumandos sean correctos', () {
      // El fallo que hace peligroso a un modelo pequeño: sabe los números pero
      // los suma mal. 300.000 + 200.000 no es 600.000.
      final verdict = verifyNumbers(
        'Entre Mercado (\$300.000) y Transporte (\$200.000) van \$600.000.',
        {300000, 200000, 500000},
      );
      expect(verdict.approved, isFalse);
      expect(verdict.offendingNumber, 600000);
    });

    test('un porcentaje inventado', () {
      final verdict =
          verifyNumbers('Gastaste un 42% más que el mes pasado', {15});
      expect(verdict.approved, isFalse);
      expect(verdict.offendingNumber, 42);
    });

    test('una cifra parecida pero distinta', () {
      // Fuera del margen de redondeo: es otro dinero.
      final verdict = verifyNumbers('Gastaste \$1.240.000', {1234567});
      expect(verdict.approved, isFalse);
    });
  });
}
