import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/widgets/nubi_blob.dart';
import 'package:nubi/core/widgets/nubi_gradient_background.dart';

/// Vertical shift the masses are painted with right now.
double _blobOffsetY(WidgetTester tester) {
  final transform = tester.widget<Transform>(
    find.ancestor(of: find.byType(NubiBlobs), matching: find.byType(Transform)),
  );
  return transform.transform.getTranslation().y;
}

Widget _page({double height = 2000, Key? key}) => MaterialApp(
      home: NubiGradientBackground(
        backdrop: NubiBackdrop.blobs,
        child: SingleChildScrollView(
          key: key,
          child: SizedBox(height: height, width: 400),
        ),
      ),
    );

void main() {
  testWidgets('las manchas acompañan el scroll de la página', (tester) async {
    await tester.pumpWidget(_page());
    expect(_blobOffsetY(tester), 0);

    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -300));
    await tester.pumpAndSettle();

    expect(_blobOffsetY(tester), -300);
  });

  testWidgets('vuelven a su sitio cuando entra otra pantalla', (tester) async {
    await tester.pumpWidget(_page(key: const ValueKey('a')));
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(_blobOffsetY(tester), -300);

    // Otra pantalla del mismo shell: viewport nuevo, scroll en cero.
    await tester.pumpWidget(_page(key: const ValueKey('b')));
    await tester.pumpAndSettle();

    expect(_blobOffsetY(tester), 0);
  });
}
