import 'dart:convert';

import 'package:dio/dio.dart';
// `isNull`/`isNotNull` chocan con los matchers de test: aquí solo se necesita
// Value y los companions, que llegan por el import generado de la base.
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/db/nubi_database.dart';
import 'package:nubi/core/enums/transaction_source.dart';
import 'package:nubi/core/enums/transaction_type.dart';
import 'package:nubi/core/error/api_exception.dart';
import 'package:nubi/core/error/error_code.dart';
import 'package:nubi/core/logging/app_logger.dart';
import 'package:nubi/core/network/api_client.dart';
import 'package:nubi/core/sync/models/sync_changes.dart';
import 'package:nubi/core/sync/sync_api.dart';
import 'package:nubi/core/sync/sync_engine.dart';
import 'package:nubi/features/categories/data/models/category.dart';
import 'package:nubi/features/transactions/data/models/transaction.dart';

/// Devuelve los deltas que le pongan, uno por llamada, y apunta con qué
/// marca de agua se le preguntó.
class _FakeSyncApi extends SyncApi {
  _FakeSyncApi(this.pages) : super(ApiClient(Dio()));

  final List<SyncChangesResponse> pages;
  final List<String?> askedSince = [];
  int _next = 0;

  @override
  Future<SyncChangesResponse> changes({String? since, int limit = 500}) async {
    askedSince.add(since);
    return pages[_next++];
  }
}

/// Registra lo que se le manda y, si se le pide, falla.
class _FakeApiClient extends ApiClient {
  _FakeApiClient({this.failWith}) : super(Dio());

  final ApiException? failWith;
  final List<(String method, String path, Object? body)> sent = [];

  @override
  Future<void> postVoid(String path, {Object? body, Map<String, dynamic>? query}) async {
    sent.add(('POST', path, body));
    if (failWith != null) throw failWith!;
  }

  @override
  Future<void> putVoid(String path, {Object? body}) async {
    sent.add(('PUT', path, body));
    if (failWith != null) throw failWith!;
  }

  @override
  Future<void> deleteVoid(String path, {Map<String, dynamic>? query}) async {
    sent.add(('DELETE', path, null));
    if (failWith != null) throw failWith!;
  }
}

ApiException _error(ErrorCode code, int status) => ApiException(
      code: code,
      status: status,
      title: 'x',
      detail: 'x',
    );

const _category = Category(
  id: 'cat-1',
  name: 'Mercado',
  icon: 'cart',
  color: '#4CAF50',
  type: TransactionType.expense,
  sortOrder: 10,
);

TransactionResponse _tx(String id, {double amount = 1000, String date = '2026-07-20'}) =>
    TransactionResponse(
      id: id,
      type: TransactionType.expense,
      amount: amount,
      currency: 'COP',
      transactionDate: date,
      description: 'Mercado',
      category: _category,
      source: TransactionSource.manual,
      createdAt: '2026-07-20T10:00:00Z',
    );

SyncChangesResponse _page({
  List<Category> categories = const [],
  List<TransactionResponse> transactions = const [],
  List<Map<String, dynamic>> monthlyPlans = const [],
  List<Map<String, dynamic>> budgets = const [],
  List<Map<String, dynamic>> savingsGoals = const [],
  List<Map<String, dynamic>> contributions = const [],
  List<Map<String, dynamic>> occurrences = const [],
  Map<String, dynamic>? preferences,
  List<SyncDeletion> deletions = const [],
  bool hasMore = false,
  bool fullResyncRequired = false,
  String nextSince = '2026-07-28T12:00:00.000Z',
}) =>
    SyncChangesResponse(
      serverTime: nextSince,
      nextSince: nextSince,
      hasMore: hasMore,
      fullResyncRequired: fullResyncRequired,
      changes: SyncChanges(
        categories: categories,
        transactions: transactions,
        monthlyPlans: monthlyPlans,
        budgets: budgets,
        savingsGoals: savingsGoals,
        contributions: contributions,
        occurrences: occurrences,
        preferences: preferences,
      ),
      deletions: deletions,
    );

void main() {
  late NubiDatabase db;

  setUp(() => db = NubiDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  // Sin espera por defecto: solo los tests de arranque en frío la configuran.
  SyncEngine engine(
    SyncApi api,
    ApiClient client, {
    List<Duration> retryDelays = const [],
  }) =>
      SyncEngine(
        db: db,
        api: api,
        client: client,
        log: const AppLogger(minLevel: LogLevel.error, enabled: false),
        retryDelays: retryDelays,
      );

  Future<String?> meta(String key) async {
    final row =
        await (db.select(db.syncMeta)..where((m) => m.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> insertLocalTx(String id, {required bool dirty, int amount = 10000000}) =>
      db.into(db.localTransactions).insert(LocalTransactionsCompanion.insert(
            id: id,
            type: 'EXPENSE',
            amount: amount,
            currency: 'COP',
            transactionDate: '2026-07-20',
            description: 'local',
            categoryId: 'cat-1',
            source: 'MANUAL',
            createdAt: '2026-07-20T10:00:00Z',
            dirty: Value(dirty),
          ));

  group('pull', () {
    test('guarda categorías y movimientos del delta', () async {
      final api = _FakeSyncApi([
        _page(categories: [_category], transactions: [_tx('tx-1')]),
      ]);

      expect(await engine(api, _FakeApiClient()).run(), isNull);

      final cats = await db.select(db.localCategories).get();
      final txs = await db.select(db.localTransactions).get();
      expect(cats.single.name, 'Mercado');
      expect(txs.single.id, 'tx-1');
      // Importe en diezmilésimas, jamás en coma flotante.
      expect(txs.single.amount, 1000 * kAmountScale);
    });

    test('no pisa una fila con cambios locales sin subir', () async {
      await insertLocalTx('tx-1', dirty: true, amount: 999 * kAmountScale);

      final api = _FakeSyncApi([
        _page(transactions: [_tx('tx-1', amount: 1)]),
      ]);
      await engine(api, _FakeApiClient()).run();

      final row = await db.select(db.localTransactions).getSingle();
      expect(row.amount, 999 * kAmountScale, reason: 'la edición local manda hasta que suba');
      expect(row.description, 'local');
    });

    test('sí pisa una fila limpia', () async {
      await insertLocalTx('tx-1', dirty: false);

      final api = _FakeSyncApi([
        _page(transactions: [_tx('tx-1', amount: 7)]),
      ]);
      await engine(api, _FakeApiClient()).run();

      expect((await db.select(db.localTransactions).getSingle()).amount,
          7 * kAmountScale);
    });

    test('un borrado gana sobre una edición local pendiente', () async {
      await insertLocalTx('tx-1', dirty: true);
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.update,
            payload: const Value('{}'),
            createdAt: DateTime.utc(2026, 7, 20),
          ));

      // El push de la operación pendiente falla con 404 (ya no existe allí),
      // así que se descarta y el pull aplica el borrado.
      final api = _FakeSyncApi([
        _page(deletions: [
          const SyncDeletion(entityType: 'TRANSACTION', id: 'tx-1'),
        ]),
      ]);
      await engine(api, _FakeApiClient(failWith: _error(ErrorCode.resourceNotFound, 404)))
          .run();

      expect(await db.select(db.localTransactions).get(), isEmpty);
      expect(await db.select(db.outbox).get(), isEmpty);
    });

    test('ignora los tipos de entidad que esta versión no conoce', () async {
      await insertLocalTx('tx-1', dirty: false);

      final api = _FakeSyncApi([
        _page(deletions: [
          const SyncDeletion(entityType: 'ALGO_DEL_FUTURO', id: 'tx-1'),
        ]),
      ]);
      expect(await engine(api, _FakeApiClient()).run(), isNull);
      expect(await db.select(db.localTransactions).get(), hasLength(1));
    });

    test('pagina sin margen y solo al final resta el solapamiento', () async {
      final api = _FakeSyncApi([
        _page(hasMore: true, nextSince: '2026-07-28T12:00:00.000Z'),
        _page(nextSince: '2026-07-28T12:00:30.000Z'),
      ]);
      await engine(api, _FakeApiClient()).run();

      expect(api.askedSince, [null, '2026-07-28T12:00:00.000Z'],
          reason: 'entre páginas la marca va tal cual, o no avanzaría');
      expect(await meta(SyncKeys.watermark), '2026-07-28T12:00:28.000Z');
    });

    test('fullResyncRequired tira el espejo pero conserva el outbox', () async {
      await insertLocalTx('tx-vieja', dirty: false);
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-mia',
            op: OutboxOp.create,
            payload: const Value('{"id":"tx-mia"}'),
            createdAt: DateTime.utc(2026, 7, 20),
          ));

      final api = _FakeSyncApi([
        _page(fullResyncRequired: true),
        _page(transactions: [_tx('tx-nueva')]),
      ]);
      // El push de la operación pendiente va primero y se completa.
      await engine(api, _FakeApiClient()).run();

      expect(api.askedSince, [null, null]);
      final txs = await db.select(db.localTransactions).get();
      expect(txs.single.id, 'tx-nueva', reason: 'el espejo se rehace desde cero');
    });
  });

  group('documentos', () {
    test('guarda plan y presupuesto agrupados por periodo', () async {
      final api = _FakeSyncApi([
        _page(
          monthlyPlans: [
            {'id': 'plan-1', 'year': 2026, 'month': 7, 'items': <dynamic>[]},
          ],
          budgets: [
            {'id': 'bud-1', 'year': 2026, 'month': 7},
          ],
        ),
      ]);
      await engine(api, _FakeApiClient()).run();

      final rows = await db.select(db.remoteDocuments).get();
      expect(rows, hasLength(2));
      // Mes de un dígito con cero delante: sin él '2026-7' no ordenaría ni
      // casaría con la clave que construye la pantalla.
      expect(rows.every((r) => r.groupKey == '2026-07'), isTrue);
    });

    test('agrupa aportes por meta y ocurrencias por regla', () async {
      final api = _FakeSyncApi([
        _page(
          contributions: [
            {'id': 'c-1', 'goalId': 'goal-1', 'contributionDate': '2026-07-10'},
          ],
          occurrences: [
            {
              'id': 'o-1',
              'recurringTransactionId': 'rule-1',
              'scheduledDate': '2026-07-15',
            },
          ],
        ),
      ]);
      await engine(api, _FakeApiClient()).run();

      final byId = {
        for (final r in await db.select(db.remoteDocuments).get()) r.id: r,
      };
      expect(byId['c-1']!.groupKey, 'goal-1');
      expect(byId['o-1']!.groupKey, 'rule-1');
      expect(byId['o-1']!.sortKey, '2026-07-15');
    });

    test('borrar un padre se lleva a sus hijos', () async {
      final api = _FakeSyncApi([
        _page(
          savingsGoals: [
            {'id': 'goal-1', 'name': 'Japón', 'createdAt': '2026-07-01T00:00:00Z'},
          ],
          contributions: [
            {'id': 'c-1', 'goalId': 'goal-1', 'contributionDate': '2026-07-10'},
          ],
        ),
        _page(deletions: [
          const SyncDeletion(entityType: 'SAVINGS_GOAL', id: 'goal-1'),
        ]),
      ]);
      final sync = engine(api, _FakeApiClient());
      await sync.run();
      expect(await db.select(db.remoteDocuments).get(), hasLength(2));

      await sync.run();
      expect(await db.select(db.remoteDocuments).get(), isEmpty,
          reason: 'el servidor no manda lápida por cada aporte: caen con la meta');
    });

    test('las preferencias fijan la divisa que usará un alta sin conexión', () async {
      final api = _FakeSyncApi([
        _page(preferences: {'currency': 'EUR', 'locale': 'es-ES'}),
      ]);
      await engine(api, _FakeApiClient()).run();

      expect(await meta(SyncKeys.currency), 'EUR');
    });

    test('un documento sin id se salta en vez de cortar la sincronización', () async {
      final api = _FakeSyncApi([
        _page(savingsGoals: [
          {'name': 'Sin id'},
          {'id': 'goal-2', 'name': 'Con id'},
        ]),
      ]);
      expect(await engine(api, _FakeApiClient()).run(), isNull);

      final rows = await db.select(db.remoteDocuments).get();
      expect(rows.single.id, 'goal-2');
    });
  });

  group('push', () {
    test('sube el alta con el id que se generó en local', () async {
      await insertLocalTx('tx-1', dirty: true);
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.create,
            payload: Value(jsonEncode({'id': 'tx-1', 'amount': 1000})),
            createdAt: DateTime.utc(2026, 7, 20),
          ));

      final client = _FakeApiClient();
      await engine(_FakeSyncApi([_page()]), client).run();

      expect(client.sent.single.$1, 'POST');
      expect(client.sent.single.$2, '/transactions');
      expect((client.sent.single.$3! as Map)['id'], 'tx-1');

      expect(await db.select(db.outbox).get(), isEmpty);
      expect((await db.select(db.localTransactions).getSingle()).dirty, isFalse,
          reason: 'ya está en el servidor: el pull puede pisarla');
    });

    test('un fallo de red conserva la cola y corta la sincronización', () async {
      await insertLocalTx('tx-1', dirty: true);
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.create,
            payload: const Value('{}'),
            createdAt: DateTime.utc(2026, 7, 20),
          ));

      final api = _FakeSyncApi([_page()]);
      final error = await engine(api, _FakeApiClient(failWith: ApiException.network())).run();

      expect(error, isNotNull);
      expect(await db.select(db.outbox).get(), hasLength(1),
          reason: 'la operación sigue siendo válida: se reintenta');
      expect((await db.select(db.localTransactions).getSingle()).dirty, isTrue);
      expect(api.askedSince, isEmpty, reason: 'no se baja nada si no se pudo subir');
    });

    test('un rechazo del servidor descarta la operación y no bloquea la cola', () async {
      await insertLocalTx('tx-1', dirty: true);
      for (final op in [OutboxOp.update, OutboxOp.update]) {
        await db.into(db.outbox).insert(OutboxCompanion.insert(
              entity: OutboxEntity.transaction,
              entityId: 'tx-1',
              op: op,
              payload: const Value('{}'),
              createdAt: DateTime.utc(2026, 7, 20),
            ));
      }

      final client = _FakeApiClient(failWith: _error(ErrorCode.businessRuleViolation, 422));
      expect(await engine(_FakeSyncApi([_page()]), client).run(), isNull);

      expect(await db.select(db.outbox).get(), isEmpty);
      expect(client.sent, hasLength(2), reason: 'la segunda no se queda atascada detrás');
      expect((await db.select(db.localTransactions).getSingle()).dirty, isFalse);
    });

    test('no limpia dirty mientras quede otra operación de la misma fila', () async {
      await insertLocalTx('tx-1', dirty: true);
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.create,
            payload: const Value('{}'),
            createdAt: DateTime.utc(2026, 7, 20),
          ));
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.update,
            payload: const Value('{}'),
            createdAt: DateTime.utc(2026, 7, 21),
          ));

      // Solo se deja subir la primera: la segunda muere de red.
      var calls = 0;
      final client = _RetryingClient(() => calls++ == 0);
      await engine(_FakeSyncApi([_page()]), client).run();

      expect((await db.select(db.localTransactions).getSingle()).dirty, isTrue,
          reason: 'queda una edición sin subir; limpiarla dejaría que el pull la pisara');
    });

    test('dos disparos a la vez no suben la operación dos veces', () async {
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.create,
            payload: const Value('{}'),
            createdAt: DateTime.utc(2026, 7, 20),
          ));

      final client = _FakeApiClient();
      // Un solo delta preparado: si arrancaran dos sincronizaciones, la segunda
      // se quedaría sin página y reventaría.
      final sync = engine(_FakeSyncApi([_page()]), client);
      await Future.wait([sync.run(), sync.run()]);

      expect(client.sent, hasLength(1));
    });

    test('reintenta la pasada entera mientras el servidor arranca en frío', () async {
      await insertLocalTx('tx-1', dirty: true);
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.create,
            payload: Value(jsonEncode({'id': 'tx-1'})),
            createdAt: DateTime.utc(2026, 7, 20),
          ));

      // Los dos primeros intentos mueren en el timeout que despierta al
      // servidor dormido; el tercero ya lo encuentra en pie.
      final client = _ColdStartClient(2);
      final api = _FakeSyncApi([_page()]);

      final error = await engine(api, client,
              retryDelays: const [Duration.zero, Duration.zero, Duration.zero])
          .run();

      expect(error, isNull);
      expect(client.attempts, 3);
      expect(await db.select(db.outbox).get(), isEmpty,
          reason: 'el alta acabó subiendo, sin duplicarse por los reintentos');
      expect(api.askedSince, hasLength(1),
          reason: 'el pull solo corre una vez, cuando la cola ya salió');
    });

    test('un 401 corta sin gastar reintentos', () async {
      await insertLocalTx('tx-1', dirty: true);
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.create,
            payload: const Value('{}'),
            createdAt: DateTime.utc(2026, 7, 20),
          ));

      final client = _FakeApiClient(failWith: _error(ErrorCode.tokenInvalid, 401));
      final error = await engine(_FakeSyncApi([_page()]), client,
              retryDelays: const [Duration.zero, Duration.zero])
          .run();

      expect(error, isNotNull);
      expect(client.sent, hasLength(1),
          reason: 'un token inválido no se arregla insistiendo');
      expect(await db.select(db.outbox).get(), hasLength(1));
    });

    test('borrar algo que el servidor ya no tiene cuenta como éxito', () async {
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: 'tx-1',
            op: OutboxOp.delete,
            createdAt: DateTime.utc(2026, 7, 20),
          ));

      final client = _FakeApiClient(failWith: _error(ErrorCode.resourceNotFound, 404));
      expect(await engine(_FakeSyncApi([_page()]), client).run(), isNull);
      expect(await db.select(db.outbox).get(), isEmpty);
    });
  });
}

/// Muere de red las primeras [_failures] peticiones y luego responde bien.
class _ColdStartClient extends ApiClient {
  _ColdStartClient(this._failures) : super(Dio());

  int _failures;
  int attempts = 0;

  @override
  Future<void> postVoid(String path, {Object? body, Map<String, dynamic>? query}) async {
    attempts++;
    if (_failures-- > 0) throw ApiException.network();
  }
}

/// Deja pasar la primera petición y tumba el resto.
class _RetryingClient extends ApiClient {
  _RetryingClient(this.allow) : super(Dio());

  final bool Function() allow;

  @override
  Future<void> postVoid(String path, {Object? body, Map<String, dynamic>? query}) async {
    if (!allow()) throw ApiException.network();
  }

  @override
  Future<void> putVoid(String path, {Object? body}) async {
    if (!allow()) throw ApiException.network();
  }
}
