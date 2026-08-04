import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/theme/nubi_theme.dart';
import 'package:nubi/core/widgets/mascot_view.dart';
import 'package:nubi/features/onboarding/presentation/onboarding_screen.dart';

/// La mascota estaba en las tres páginas y flotando, y los títulos iban con el
/// degradado de marca —que termina en naranja y sobre el fondo claro se queda en
/// 2,4:1—.
void main() {
  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: NubiTheme.light(),
          home: const OnboardingScreen(),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('la mascota sale una sola vez y quieta', (tester) async {
    await pump(tester);

    // PageView solo construye las páginas cercanas, así que basta con que la
    // que se ve no traiga la animación puesta.
    for (final mascot in tester.widgetList<MascotView>(find.byType(MascotView))) {
      expect(mascot.animate, isFalse,
          reason: 'el balanceo tira del ojo hacia el dibujo, no hacia el texto');
    }
  });

  testWidgets('la primera página presenta a Nubi', (tester) async {
    await pump(tester);

    expect(find.text('Hola, soy Nubi'), findsOneWidget);
    expect(find.byType(MascotView), findsOneWidget);
  });

  testWidgets('se puede saltar desde el primer momento', (tester) async {
    await pump(tester);

    expect(find.text('Saltar'), findsOneWidget);
    expect(find.text('Siguiente'), findsOneWidget);
  });
}
