import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/db/local_aggregates.dart';
import 'package:nubi/core/db/nubi_database.dart';

void main() {
  late NubiDatabase db;
  late LocalAggregates aggregates;

  setUp(() {
    db = NubiDatabase(NativeDatabase.memory());
    aggregates = LocalAggregates(db);
  });
  tearDown(() => db.close());

  Future<void> category(String id, String name, String type) =>
      db.into(db.localCategories).insert(LocalCategoriesCompanion.insert(
            id: id,
            name: name,
            icon: 'cart',
            color: '#4CAF50',
            type: type,
          ));

  Future<void> tx({
    required String id,
    required String categoryId,
    required String type,
    required double amount,
    required String date,
  }) =>
      db.into(db.localTransactions).insert(LocalTransactionsCompanion.insert(
            id: id,
            type: type,
            amount: (amount * kAmountScale).round(),
            currency: 'COP',
            transactionDate: date,
            description: 'x',
            categoryId: categoryId,
            source: 'MANUAL',
            createdAt: '2026-07-01T00:00:00Z',
          ));

  group('balance', () {
    test('lo agendado a futuro no descuadra el dinero de hoy', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await category('c2', 'Salario', 'INCOME');
      await tx(id: 't1', categoryId: 'c2', type: 'INCOME', amount: 1000, date: '2026-07-01');
      await tx(id: 't2', categoryId: 'c1', type: 'EXPENSE', amount: 300, date: '2026-07-10');
      await tx(id: 't3', categoryId: 'c1', type: 'EXPENSE', amount: 800, date: '2026-08-01');

      final balance = await aggregates.balance(today: '2026-07-28').first;

      expect(balance.current, 700);
      expect(balance.scheduledFuture, -800);
      expect(balance.projected, -100);
    });

    test('un movimiento de hoy ya cuenta', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await tx(id: 't1', categoryId: 'c1', type: 'EXPENSE', amount: 50, date: '2026-07-28');

      final balance = await aggregates.balance(today: '2026-07-28').first;
      expect(balance.current, -50);
      expect(balance.scheduledFuture, 0);
    });
  });

  group('por categoría', () {
    test('agrupa, ordena de mayor a menor y reparte el porcentaje', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await category('c2', 'Transporte', 'EXPENSE');
      await tx(id: 't1', categoryId: 'c1', type: 'EXPENSE', amount: 60, date: '2026-07-05');
      await tx(id: 't2', categoryId: 'c1', type: 'EXPENSE', amount: 15, date: '2026-07-06');
      await tx(id: 't3', categoryId: 'c2', type: 'EXPENSE', amount: 25, date: '2026-07-07');

      final items = await aggregates
          .spendingByCategory(from: '2026-07-01', to: '2026-07-31', type: 'EXPENSE')
          .first;

      expect(items.map((i) => i.name), ['Mercado', 'Transporte']);
      expect(items.first.total, 75);
      expect(items.first.transactionCount, 2);
      expect(items.first.percentOfTotal, 75);
      expect(items.last.percentOfTotal, 25);
    });

    test('deja fuera lo que cae fuera del rango y del tipo', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await category('c2', 'Salario', 'INCOME');
      await tx(id: 't1', categoryId: 'c1', type: 'EXPENSE', amount: 10, date: '2026-06-30');
      await tx(id: 't2', categoryId: 'c1', type: 'EXPENSE', amount: 20, date: '2026-08-01');
      await tx(id: 't3', categoryId: 'c2', type: 'INCOME', amount: 99, date: '2026-07-10');
      await tx(id: 't4', categoryId: 'c1', type: 'EXPENSE', amount: 30, date: '2026-07-31');

      final items = await aggregates
          .spendingByCategory(from: '2026-07-01', to: '2026-07-31', type: 'EXPENSE')
          .first;

      expect(items, hasLength(1));
      expect(items.single.total, 30, reason: 'el último día del rango entra');
    });

    test('sin movimientos no divide por cero', () async {
      final items = await aggregates
          .spendingByCategory(from: '2026-07-01', to: '2026-07-31', type: 'EXPENSE')
          .first;
      expect(items, isEmpty);
    });
  });

  group('precisión', () {
    test('cien sumas de céntimos no derivan', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      for (var i = 0; i < 100; i++) {
        await tx(
            id: 't$i',
            categoryId: 'c1',
            type: 'EXPENSE',
            amount: 0.1,
            date: '2026-07-10');
      }

      final totals = await aggregates.totals(from: '2026-07-01', to: '2026-07-31').first;

      expect(totals.expense, 10.0);
      expect(totals.transactionCount, 100);
    });
  });

  group('agrupado por periodo', () {
    test('agrupa por mes con los siete primeros caracteres de la fecha', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await category('c2', 'Salario', 'INCOME');
      await tx(id: 't1', categoryId: 'c1', type: 'EXPENSE', amount: 10, date: '2026-06-05');
      await tx(id: 't2', categoryId: 'c1', type: 'EXPENSE', amount: 20, date: '2026-07-05');
      await tx(id: 't3', categoryId: 'c1', type: 'EXPENSE', amount: 5, date: '2026-07-28');
      await tx(id: 't4', categoryId: 'c2', type: 'INCOME', amount: 100, date: '2026-07-01');

      final buckets = await aggregates
          .byPeriod(from: '2026-06-01', to: '2026-07-31', size: BucketSize.month)
          .first;

      expect(buckets.map((b) => b.key), ['2026-06', '2026-07']);
      expect(buckets.last.expense, 25);
      expect(buckets.last.income, 100);
      expect(buckets.last.net, 75);
      expect(buckets.last.transactionCount, 3);
    });

    test('agrupa por día sin tocar la fecha', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await tx(id: 't1', categoryId: 'c1', type: 'EXPENSE', amount: 10, date: '2026-07-05');
      await tx(id: 't2', categoryId: 'c1', type: 'EXPENSE', amount: 20, date: '2026-07-05');
      await tx(id: 't3', categoryId: 'c1', type: 'EXPENSE', amount: 7, date: '2026-07-06');

      final buckets = await aggregates
          .byPeriod(from: '2026-07-01', to: '2026-07-31', size: BucketSize.day)
          .first;

      expect(buckets.map((b) => b.key), ['2026-07-05', '2026-07-06']);
      expect(buckets.first.expense, 30);
    });

    test('agrupa por semana', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await tx(id: 't1', categoryId: 'c1', type: 'EXPENSE', amount: 10, date: '2026-07-06');
      await tx(id: 't2', categoryId: 'c1', type: 'EXPENSE', amount: 15, date: '2026-07-13');

      final buckets = await aggregates
          .byPeriod(from: '2026-07-01', to: '2026-07-31', size: BucketSize.week)
          .first;

      expect(buckets, hasLength(2));
      expect(buckets.first.key, startsWith('2026-W'));
    });

    test('un tramo sin movimientos no aparece', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await tx(id: 't1', categoryId: 'c1', type: 'EXPENSE', amount: 10, date: '2026-07-05');

      final buckets = await aggregates
          .byPeriod(from: '2026-01-01', to: '2026-12-31', size: BucketSize.month)
          .first;

      expect(buckets, hasLength(1));
    });
  });

  group('saldo de partida', () {
    test('suma lo anterior al rango y deja fuera el primer día', () async {
      await category('c1', 'Mercado', 'EXPENSE');
      await category('c2', 'Salario', 'INCOME');
      await tx(id: 't1', categoryId: 'c2', type: 'INCOME', amount: 500, date: '2026-06-01');
      await tx(id: 't2', categoryId: 'c1', type: 'EXPENSE', amount: 200, date: '2026-06-15');
      await tx(id: 't3', categoryId: 'c1', type: 'EXPENSE', amount: 50, date: '2026-07-01');

      expect(await aggregates.balanceBefore('2026-07-01').first, 300);
    });

    test('sin historia previa el saldo de partida es cero, no null', () async {
      expect(await aggregates.balanceBefore('2026-07-01').first, 0);
    });
  });

  test('los totales del rango separan ingreso de gasto', () async {
    await category('c1', 'Mercado', 'EXPENSE');
    await category('c2', 'Salario', 'INCOME');
    await tx(id: 't1', categoryId: 'c2', type: 'INCOME', amount: 3200, date: '2026-07-01');
    await tx(id: 't2', categoryId: 'c1', type: 'EXPENSE', amount: 1200, date: '2026-07-15');

    final totals = await aggregates.totals(from: '2026-07-01', to: '2026-07-31').first;

    expect(totals.income, 3200);
    expect(totals.expense, 1200);
    expect(totals.net, 2000);
  });

  test('totalsByCategory devuelve el mapa que consume el seguimiento', () async {
    await category('c1', 'Mercado', 'EXPENSE');
    await category('c2', 'Transporte', 'EXPENSE');
    await tx(id: 't1', categoryId: 'c1', type: 'EXPENSE', amount: 40, date: '2026-07-05');
    await tx(id: 't2', categoryId: 'c2', type: 'EXPENSE', amount: 60, date: '2026-07-06');

    final spent = await aggregates
        .totalsByCategory(from: '2026-07-01', to: '2026-07-31', type: 'EXPENSE')
        .first;

    expect(spent, {'c1': 40.0, 'c2': 60.0});
  });
}
