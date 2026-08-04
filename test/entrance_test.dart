import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/widgets/nubi_entrance.dart';

void main() {
  test('stagger reparte un índice creciente por bloque', () {
    final blocks = [const Text('a'), const Text('b'), const Text('c')];

    final staggered = NubiEntrance.stagger(blocks).cast<NubiEntrance>();

    expect(staggered.map((e) => e.index), [0, 1, 2]);
    expect(staggered.map((e) => e.child), blocks);
  });

  test('stagger continúa desde donde se le diga', () {
    final staggered =
        NubiEntrance.stagger([const Text('a'), const Text('b')], from: 3)
            .cast<NubiEntrance>();

    expect(staggered.map((e) => e.index), [3, 4]);
  });

  test('una lista vacía no revienta ni inventa widgets', () {
    expect(NubiEntrance.stagger(const []), isEmpty);
  });

  testWidgets('bajo reduce motion no queda desplazamiento', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: NubiEntrance(index: 2, child: Text('hola')),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SlideTransition), findsNothing);
    expect(find.text('hola'), findsOneWidget);
  });

  testWidgets('el contenido acaba visible y en su sitio', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: NubiEntrance(index: 3, child: Text('hola')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('hola'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
