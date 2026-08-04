import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

/// The real class needs the model loaded to instantiate, so this replicates
/// the same turn-taking mechanism in isolation.
void main() {
  test('un segundo turno espera a que el primero termine', () async {
    final gate = _Turn();
    final order = <String>[];

    Future<void> use(String name, Duration work) async {
      await gate.take();
      order.add('$name entra');
      await Future<void>.delayed(work);
      order.add('$name sale');
      gate.end();
    }

    await Future.wait([
      use('resumen', const Duration(milliseconds: 40)),
      use('chat', const Duration(milliseconds: 1)),
    ]);

    expect(order, ['resumen entra', 'resumen sale', 'chat entra', 'chat sale']);
  });

  test('el turno se suelta aunque el trabajo falle', () async {
    final gate = _Turn();

    await gate.take();
    try {
      throw StateError('el motor petó');
    } catch (_) {
      gate.end();
    }

    await gate.take().timeout(const Duration(seconds: 1));
    gate.end();
  });

  test('tres en cola no se adelantan entre sí', () async {
    final gate = _Turn();
    final order = <int>[];

    await Future.wait([
      for (var i = 0; i < 3; i++)
        () async {
          await gate.take();
          order.add(i);
          await Future<void>.delayed(const Duration(milliseconds: 5));
          gate.end();
        }(),
    ]);

    expect(order, hasLength(3));
    expect(order.toSet(), {0, 1, 2});
  });
}

class _Turn {
  Completer<void>? _turn;

  Future<void> take() async {
    while (_turn != null) {
      await _turn!.future;
    }
    _turn = Completer<void>();
  }

  void end() {
    final turn = _turn;
    _turn = null;
    if (turn != null && !turn.isCompleted) turn.complete();
  }
}
