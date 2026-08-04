import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/theme/nubi_semantics.dart';
import 'package:nubi/core/theme/nubi_theme.dart';
import 'package:nubi/core/widgets/nubi_card.dart';
import 'package:nubi/features/dashboard/data/models/dashboard_response.dart';
import 'package:nubi/features/dashboard/presentation/widgets/balance_card.dart';

void main() {
  BalanceSummary balance(double current) => BalanceSummary(
        current: current,
        scheduledFuture: 0,
        projected: current,
      );

  PeriodSummary month({double income = 2800000, double? change}) =>
      PeriodSummary(
        from: '2026-07-01',
        to: '2026-07-31',
        income: income,
        expense: 1565433,
        net: income - 1565433,
        transactionCount: 12,
        vsPrevious: change == null
            ? null
            : Comparison(
                previousIncome: 2000000,
                previousExpense: 1400000,
                incomeChangePercent: change,
              ),
      );

  Future<void> pump(WidgetTester tester, Widget card, {double width = 360}) {
    return tester.pumpWidget(
      MaterialApp(
        theme: NubiTheme.light(),
        home: Scaffold(
          body: SizedBox(width: width, child: card),
        ),
      ),
    );
  }

  testWidgets('un balance de ocho cifras no desborda en una pantalla estrecha',
      (tester) async {
    await pump(
      tester,
      BalanceCard(balance: balance(98765432), month: month(change: 12.5)),
      width: 320,
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('el aviso de negativo cabe entero, sin recortarse',
      (tester) async {
    await pump(
      tester,
      BalanceCard(balance: balance(-32000), month: month()),
      width: 320,
    );

    expect(tester.takeException(), isNull);
    expect(find.textContaining('En negativo'), findsOneWidget);
  });

  testWidgets('enseña la comparación con el mes pasado', (tester) async {
    await pump(
      tester,
      BalanceCard(balance: balance(1234567), month: month(change: 12.5)),
    );

    expect(find.textContaining('vs el mes pasado'), findsOneWidget);
  });

  testWidgets('no repite ingresos y gastos, que ya están más abajo',
      (tester) async {
    await pump(
      tester,
      BalanceCard(balance: balance(1234567), month: month(change: 12.5)),
    );

    expect(find.text('Ingresos'), findsNothing);
    expect(find.text('Gastos'), findsNothing);
  });

  testWidgets('el morado se apaga en oscuro, para no deslumbrar',
      (tester) async {
    for (final theme in [NubiTheme.light(), NubiTheme.dark()]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            body: SizedBox(
              width: 360,
              child: BalanceCard(balance: balance(1234567), month: month()),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final card = tester.widget<NubiCard>(find.byType(NubiCard));
      expect(
        card.gradient,
        theme.extension<NubiSemantics>()!.gradientBalance,
      );
    }

    expect(
      NubiTheme.light().extension<NubiSemantics>()!.gradientBalance,
      isNot(NubiTheme.dark().extension<NubiSemantics>()!.gradientBalance),
    );
  });

  testWidgets('sin comparación cae al texto de apoyo, no a un hueco',
      (tester) async {
    await pump(
      tester,
      BalanceCard(balance: balance(1234567), month: month()),
    );

    expect(find.text('Tu dinero disponible hoy'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
