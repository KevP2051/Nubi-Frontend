import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/features/ai/data/gemma_llm_runtime.dart';

void main() {
  group('trimToSentences', () {
    test('deja solo las dos primeras frases', () {
      const looped = 'Gastaste 120. Gastaste 120. Gastaste 120. Gastaste 120.';
      expect(debugTrimToSentences(looped), 'Gastaste 120. Gastaste 120.');
    });

    test('no toca un texto que ya viene con dos frases', () {
      const fine = 'Gastaste 120 este mes. Es menos que el anterior.';
      expect(debugTrimToSentences(fine), fine);
    });

    test('devuelve una sola frase tal cual', () {
      expect(debugTrimToSentences('Gastaste 120.'), 'Gastaste 120.');
    });

    test('descarta la frase a medias en la que se cortó el stream', () {
      const cut = 'Gastaste 120. Es menos que antes. Y tu categoría más al';
      expect(debugTrimToSentences(cut), 'Gastaste 120. Es menos que antes.');
    });

    test('vacío devuelve null, para que se use la plantilla', () {
      expect(debugTrimToSentences('   '), isNull);
    });
  });
}
