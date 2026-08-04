import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/db/nubi_database.dart';
import 'package:nubi/core/enums/transaction_type.dart';
import 'package:nubi/features/ai/data/history_category_suggester.dart';
import 'package:nubi/features/ai/data/text_tokens.dart';

void main() {
  late NubiDatabase db;
  late HistoryCategorySuggester suggester;
  var nextId = 0;

  setUp(() {
    db = NubiDatabase(NativeDatabase.memory());
    suggester = HistoryCategorySuggester(db);
    nextId = 0;
  });
  tearDown(() => db.close());

  Future<void> past(String description, String categoryId,
          {String type = 'EXPENSE'}) =>
      db.into(db.localTransactions).insert(LocalTransactionsCompanion.insert(
            id: 'tx-${nextId++}',
            type: type,
            amount: 10000,
            currency: 'COP',
            transactionDate: '2026-07-10',
            description: description,
            categoryId: categoryId,
            source: 'MANUAL',
            createdAt: '2026-07-10T00:00:00Z',
          ));

  Future<List<String>> suggestFor(String description,
      {TransactionType type = TransactionType.expense}) async {
    final result =
        await suggester.suggest(description: description, type: type);
    return [for (final s in result) s.categoryId];
  }

  group('tokenizado', () {
    test('ignora mayúsculas y acentos, que en un móvil se ponen o no', () {
      expect(tokenize('MERCADÓ'), tokenize('mercado'));
      expect(tokenize('Café con leche'), contains('cafe'));
    });

    test('conserva la eñe, que sí distingue palabras en español', () {
      expect(tokenize('añejo'), contains('añejo'));
    });

    test('descarta relleno y palabras de dos letras', () {
      expect(tokenize('pago de la cena'), {'cena'});
    });
  });

  group('propone', () {
    test('reconoce una descripción que ya usó antes', () async {
      await past('Mercado semanal', 'cat-mercado');
      await past('Taxi al centro', 'cat-transporte');

      expect(await suggestFor('Mercado'), ['cat-mercado']);
    });

    test('la palabra que distingue manda sobre la que se repite', () async {
      await past('Netflix mensual', 'cat-ocio');
      await past('Gimnasio mensual', 'cat-salud');
      await past('Arriendo mensual', 'cat-vivienda');

      expect(await suggestFor('Netflix'), ['cat-ocio']);
    });

    test('un acierto exacto gana a muchas coincidencias vagas', () async {
      for (var i = 0; i < 20; i++) {
        await past('Compra varios $i', 'cat-otros');
      }
      await past('Netflix', 'cat-ocio');

      expect((await suggestFor('Netflix')).first, 'cat-ocio');
    });

    test('solo mira movimientos del mismo tipo', () async {
      await past('Nomina julio', 'cat-salario', type: 'INCOME');
      await past('Nomina impresora', 'cat-oficina');

      expect(await suggestFor('Nomina', type: TransactionType.income),
          ['cat-salario']);
    });
  });

  group('calla', () {
    test('cuando no hay historial', () async {
      expect(await suggestFor('Mercado'), isEmpty);
    });

    test('cuando la descripción está vacía o es solo relleno', () async {
      await past('Mercado semanal', 'cat-mercado');

      expect(await suggestFor(''), isEmpty);
      expect(await suggestFor('de la'), isEmpty);
    });

    test('cuando nada de lo escrito se parece a lo anterior', () async {
      await past('Mercado semanal', 'cat-mercado');
      await past('Taxi al centro', 'cat-transporte');

      expect(await suggestFor('Veterinario'), isEmpty);
    });

    test('cuando la coincidencia es parcial y floja', () async {
      await past('Mercado semanal', 'cat-mercado');

      expect(await suggestFor('Regalo cumpleaños sobrina mercado'), isEmpty);
    });
  });
}
