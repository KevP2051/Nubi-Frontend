import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/features/ai/domain/month_insight.dart';

void main() {
  MonthInsightFacts facts({
    double expense = 800000,
    double income = 2000000,
    double previousExpense = 1000000,
    List<({String name, double amount})> categories = const [],
    double? balance,
    double? scheduledFuture,
  }) =>
      MonthInsightFacts(
        year: 2026,
        month: 7,
        expense: expense,
        income: income,
        previousExpense: previousExpense,
        topCategories: categories,
        balance: balance,
        scheduledFuture: scheduledFuture,
      );

  test('lleva mes, totales y comparación con el mes anterior', () {
    final context = facts().asChatContext;

    expect(context, contains('julio de 2026'));
    expect(context, contains('Gasto total del mes:'));
    expect(context, contains('Ingreso total del mes:'));
    expect(context, contains('Gasto del mes anterior:'));
    expect(context, contains('20.0% menos que el mes anterior'));
  });

  test('el neto viene ya calculado, para que el modelo no tenga que restar', () {
    expect(facts().asChatContext, contains('Le queda a favor:'));
    expect(
      facts(expense: 3000000).asChatContext,
      contains('Va en rojo por:'),
    );
  });

  test('lista las categorías en el orden que le llegan', () {
    final context = facts(categories: [
      (name: 'Mercado', amount: 500000),
      (name: 'Transporte', amount: 300000),
    ]).asChatContext;

    expect(context, contains('Gasto por categoría, de mayor a menor:'));
    expect(context.indexOf('Mercado'), lessThan(context.indexOf('Transporte')));
  });

  test('sin gastos lo dice, en vez de dejar una lista vacía que el modelo rellena',
      () {
    final context = facts(categories: const []).asChatContext;

    expect(context, contains('Todavía no hay gastos registrados este mes.'));
    expect(context, isNot(contains('Gasto por categoría')));
  });

  test('lleva el balance, que es otra pregunta que el gasto del mes', () {
    expect(
      facts(balance: 1500000).asChatContext,
      contains('Balance disponible hoy:'),
    );
  });

  test('omite el agendado cuando no hay nada por venir', () {
    expect(
      facts(balance: 1500000, scheduledFuture: 0).asChatContext,
      isNot(contains('Agendado')),
    );
    expect(
      facts(balance: 1500000, scheduledFuture: 300000).asChatContext,
      contains('Agendado que aún no pasa:'),
    );
  });

  test('sin balance no inventa la línea', () {
    expect(facts().asChatContext, isNot(contains('Balance disponible')));
  });

  test('omite la variación cuando el mes anterior fue cero', () {
    expect(
      facts(previousExpense: 0).asChatContext,
      isNot(contains('Variación del gasto')),
    );
  });
}
