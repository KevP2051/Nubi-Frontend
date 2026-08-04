import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/features/ai/domain/chatml.dart';

void main() {
  group('buildChatMlPrompt', () {
    test('abre con el rol de sistema y lo cierra', () {
      final prompt = buildChatMlPrompt(
        systemInstruction: 'Eres Nubi.',
        turns: const [],
      );

      expect(prompt, startsWith('<|im_start|>system\nEres Nubi.<|im_end|>'));
    });

    test('deja el turno del asistente abierto para que continúe ahí', () {
      final prompt = buildChatMlPrompt(
        systemInstruction: 'Eres Nubi.',
        turns: const [(fromUser: true, text: 'Hola')],
      );

      expect(prompt, endsWith('<|im_start|>assistant\n'));
    });

    test('marca cada turno con su rol, en orden', () {
      final prompt = buildChatMlPrompt(
        systemInstruction: 'Eres Nubi.',
        turns: const [
          (fromUser: true, text: 'Hola'),
          (fromUser: false, text: '¡Hola!'),
          (fromUser: true, text: '¿Mis gastos?'),
        ],
      );

      expect(prompt, contains('<|im_start|>user\nHola<|im_end|>'));
      expect(prompt, contains('<|im_start|>assistant\n¡Hola!<|im_end|>'));
      expect(
        prompt.indexOf('¿Mis gastos?'),
        greaterThan(prompt.indexOf('¡Hola!')),
      );
    });
  });

  group('stripAfterTurnEnd', () {
    test('corta en el fin de turno y tira lo que venga detrás', () {
      const raw = 'Gastaste 120.<|im_end|>\n<|im_start|>user\n¿Y en junio?';
      expect(stripAfterTurnEnd(raw), 'Gastaste 120.');
    });

    test('corta igual si el modelo abre turno sin cerrar el suyo', () {
      const raw = 'Gastaste 120.\n<|im_start|>user\n¿Y en junio?';
      expect(stripAfterTurnEnd(raw), 'Gastaste 120.');
    });

    test('deja intacta una respuesta que terminó limpia', () {
      expect(stripAfterTurnEnd('Gastaste 120.'), 'Gastaste 120.');
    });
  });
}
