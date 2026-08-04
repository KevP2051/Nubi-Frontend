import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/theme/nubi_colors.dart';
import 'package:nubi/core/theme/nubi_theme.dart';

/// El ColorScheme se construye a mano. Los roles de superficie que no se pasan
/// caen a los grises genéricos de Material, ajenos a la paleta — y se veían
/// mal en cuanto un componente los usaba (campos, burbujas, chips).
void main() {
  _balanceGradient();

  for (final brightness in Brightness.values) {
    final name = brightness == Brightness.dark ? 'oscuro' : 'claro';
    final scheme = (brightness == Brightness.dark
            ? NubiTheme.dark()
            : NubiTheme.light())
        .colorScheme;

    group('tema $name', () {
      test('define toda la escalera de superficies', () {
        // Un rol sin definir sale gris Material y desentona con la marca.
        for (final surface in [
          scheme.surfaceContainerLowest,
          scheme.surfaceContainerLow,
          scheme.surfaceContainer,
          scheme.surfaceContainerHigh,
          scheme.surfaceContainerHighest,
        ]) {
          expect(surface.a, 1.0, reason: 'las superficies van opacas');
        }
      });

      test('la escalera no se repite entre escalones contiguos', () {
        // Dos escalones iguales dejan de separar planos: una burbuja sobre una
        // tarjeta desaparece.
        expect(scheme.surfaceContainerLowest,
            isNot(scheme.surfaceContainerHigh));
        expect(scheme.surfaceContainer, isNot(scheme.surfaceContainerHigh));
      });

      test('el texto secundario contrasta con las superficies que uso', () {
        // 3:1 es el mínimo de WCAG para texto grande y elementos de UI.
        for (final background in [
          scheme.surface,
          scheme.surfaceContainerHigh,
          scheme.surfaceContainerLowest,
        ]) {
          expect(
            _contrast(scheme.onSurfaceVariant, background),
            greaterThanOrEqualTo(3.0),
            reason: 'onSurfaceVariant sobre $background en tema $name',
          );
        }
      });

      test('el texto principal cumple 4.5:1 sobre las superficies', () {
        for (final background in [
          scheme.surface,
          scheme.surfaceContainerHigh,
          scheme.surfaceContainerLowest,
        ]) {
          expect(
            _contrast(scheme.onSurface, background),
            greaterThanOrEqualTo(4.5),
            reason: 'onSurface sobre $background en tema $name',
          );
        }
      });

      test('los bordes se ven sobre la superficie, no solo en un tema', () {
        expect(
          _contrast(scheme.outlineVariant, scheme.surface),
          greaterThan(1.1),
          reason: 'un borde invisible deja las burbujas sin recortar',
        );
      });
    });
  }
}

/// El degradado de la tarjeta de balance lleva el importe en blanco encima, de
/// extremo a extremo. Aclarar cualquiera de los dos tonos lo deja ilegible sin
/// que se note en una captura — de ahí la prueba.
void _balanceGradient() {
  test('los dos degradados del balance aguantan texto blanco', () {
    for (final gradient in [
      NubiColors.gradientBalance,
      NubiColors.gradientBalanceDark,
    ]) {
      for (final stop in gradient.colors) {
        expect(
          _contrast(stop, const Color(0xFFFFFFFF)),
          greaterThanOrEqualTo(4.5),
          reason: 'blanco sobre $stop',
        );
      }
    }
  });

  test('la versión oscura se separa del fondo, pero sin deslumbrar', () {
    // Por debajo de ~1,3 la tarjeta deja de leerse como tarjeta; por encima de
    // ~3 vuelve a ser el salto que molestaba con el morado de marca.
    for (final stop in NubiColors.gradientBalanceDark.colors) {
      final vsBackground = _contrast(stop, NubiColors.darkBackground);
      expect(vsBackground, greaterThan(1.3), reason: '$stop se pierde al fondo');
      expect(vsBackground, lessThan(3.0), reason: '$stop deslumbra');
    }
  });

  test('el celeste de marca NO sirve como tinta sobre fondo claro', () {
    // Documenta por qué existe `accentInk`: 1,66:1, el icono desaparece.
    expect(
      _contrast(NubiColors.accent, NubiColors.lightBackground),
      lessThan(3.0),
    );
  });

  test('accentInk se lee como elemento de interfaz en los dos temas', () {
    // 3:1 es el mínimo de WCAG para iconos y controles.
    expect(
      _contrast(NubiColors.accentInk, NubiColors.lightBackground),
      greaterThanOrEqualTo(3.0),
    );
    expect(
      _contrast(NubiColors.accent, NubiColors.darkBackground),
      greaterThanOrEqualTo(3.0),
    );
  });

  test('el relleno de marca también se apaga en oscuro', () {
    expect(NubiColors.brandFillDark, isNot(NubiColors.primary));
    expect(
      _contrast(NubiColors.brandFillDark, const Color(0xFFFFFFFF)),
      greaterThanOrEqualTo(4.5),
      reason: 'la inicial del avatar va en blanco encima',
    );
  });

  test('el degradado de marca NO sirve de superficie con texto', () {
    // Documenta por qué existe `gradientBalance`: el de marca acaba en naranja.
    final last = NubiColors.gradientPrimary.colors.last;
    expect(_contrast(last, const Color(0xFFFFFFFF)), lessThan(4.5));
  });
}

/// Ratio de contraste WCAG entre dos colores opacos.
double _contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

double _luminance(Color c) => Color.fromARGB(255, (c.r * 255).round(),
        (c.g * 255).round(), (c.b * 255).round())
    .computeLuminance();
