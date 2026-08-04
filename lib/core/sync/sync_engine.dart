import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/categories/data/models/category.dart';
import '../../features/transactions/data/models/transaction.dart';
import '../db/nubi_database.dart';
import '../error/api_exception.dart';
import '../logging/app_logger.dart';
import '../network/api_client.dart';
import 'models/sync_changes.dart';
import 'sync_api.dart';

abstract final class OutboxEntity {
  static const transaction = 'transaction';
}

abstract final class OutboxOp {
  static const create = 'create';
  static const update = 'update';
  static const delete = 'delete';
}

class SyncEngine {
  SyncEngine({
    required NubiDatabase db,
    required SyncApi api,
    required ApiClient client,
    required AppLogger log,
    List<Duration> retryDelays = _defaultRetryDelays,
  })  : _db = db,
        _api = api,
        _client = client,
        _log = log,
        _retryDelays = retryDelays;

  final NubiDatabase _db;
  final SyncApi _api;
  final ApiClient _client;
  final AppLogger _log;
  final List<Duration> _retryDelays;

  // El backend duerme tras un rato sin tráfico y tarda hasta ~2 min en
  // levantarse; el primer intento solo sirve para despertarlo. Los tiempos
  // suman de sobra para cubrir ese arranque en frío.
  static const _defaultRetryDelays = [
    Duration(seconds: 5),
    Duration(seconds: 15),
    Duration(seconds: 30),
    Duration(seconds: 45),
  ];

  static const _overlap = Duration(seconds: 2);

  static const _maxPages = 100;

  static const _transactionEntity = 'TRANSACTION';

  Future<ApiException?>? _inFlight;

  Future<ApiException?> run() {
    final current = _inFlight;
    if (current != null) return current;

    final started = _run();
    _inFlight = started;
    started.whenComplete(() {

      if (identical(_inFlight, started)) _inFlight = null;
    });
    return started;
  }

  Future<ApiException?> _run() async {
    await _db.ready;

    // Reintentar la pasada entera es seguro: el push no borra la operación
    // hasta que el servidor la acepta y el alta va con el id generado en
    // local, así que repetirla no duplica nada; el pull solo avanza la marca
    // de agua con la página ya aplicada.
    for (var attempt = 0;; attempt++) {
      try {
        await _push();
        await _pull();
        return null;
      } on ApiException catch (e) {
        if (!_isTransient(e) || attempt >= _retryDelays.length) return e;

        final wait = _retryDelays[attempt];
        _log.info('Sincronización sin respuesta; reintento en ${wait.inSeconds}s');
        await Future<void>.delayed(wait);
      }
    }
  }

  // status 0 = ni siquiera hubo respuesta (timeout, sin red, o un 502/503 con
  // cuerpo HTML que el interceptor no pudo leer). 5xx = el servidor contestó
  // pero está caído. Todo lo demás es culpa de la petición: no se reintenta.
  bool _isTransient(ApiException e) => e.status == 0 || e.status >= 500;

  Future<void> _push() async {
    while (true) {
      final op = await (_db.select(_db.outbox)
            ..orderBy([(o) => OrderingTerm.asc(o.id)])
            ..limit(1))
          .getSingleOrNull();
      if (op == null) return;

      try {
        await _send(op);
      } on ApiException catch (e) {
        if (!_isPermanent(e)) {

          rethrow;
        }
        await _discard(op, e);
        continue;
      }
      await _settle(op);
    }
  }

  Future<void> _send(OutboxData op) async {
    final body = op.payload == null
        ? null
        : jsonDecode(op.payload!) as Map<String, dynamic>;

    switch (op.op) {
      case OutboxOp.create:

        await _client.postVoid('/transactions', body: body);
      case OutboxOp.update:
        await _client.putVoid('/transactions/${op.entityId}', body: body);
      case OutboxOp.delete:
        try {
          await _client.deleteVoid('/transactions/${op.entityId}');
        } on ApiException catch (e) {
          if (!e.isNotFound) rethrow;
        }
    }
  }

  bool _isPermanent(ApiException e) =>
      e.isValidation || e.isBusinessRule || e.isConflict || e.isNotFound;

  Future<void> _discard(OutboxData op, ApiException e) async {
    _log.error(
      'Operación ${op.op} de ${op.entity} ${op.entityId} rechazada por el servidor; se descarta',
      e,
    );
    await (_db.delete(_db.outbox)..where((o) => o.id.equals(op.id))).go();
    await _clearDirtyIfSettled(op.entityId);
  }

  Future<void> _settle(OutboxData op) async {
    await (_db.delete(_db.outbox)..where((o) => o.id.equals(op.id))).go();
    await _clearDirtyIfSettled(op.entityId);
  }

  Future<void> _clearDirtyIfSettled(String entityId) async {
    final pending = await (_db.select(_db.outbox)
          ..where((o) => o.entityId.equals(entityId))
          ..limit(1))
        .getSingleOrNull();
    if (pending != null) return;

    await (_db.update(_db.localTransactions)
          ..where((t) => t.id.equals(entityId)))
        .write(const LocalTransactionsCompanion(dirty: Value(false)));
  }

  Future<void> _pull() async {
    var since = await _meta(SyncKeys.watermark);

    for (var page = 0; page < _maxPages; page++) {
      final res = await _api.changes(since: since);

      if (res.fullResyncRequired) {

        await _db.clearMirror();
        since = null;
        continue;
      }

      await _apply(res);

      if (!res.hasMore) {
        await _setMeta(SyncKeys.watermark, _withOverlap(res.nextSince));
        return;
      }

      since = res.nextSince;
      await _setMeta(SyncKeys.watermark, since);
    }
  }

  Future<void> _apply(SyncChangesResponse res) => _db.transaction(() async {
        for (final c in res.changes.categories) {
          await _db
              .into(_db.localCategories)
              .insertOnConflictUpdate(_categoryRow(c));
        }

        for (final t in res.changes.transactions) {
          final row = _transactionRow(t);
          await _db.into(_db.localTransactions).insert(
                row,
                onConflict: DoUpdate(
                  (_) => row,

                  where: (old) => old.dirty.equals(false),
                ),
              );
        }

        await _documents(RemoteEntity.monthlyPlan, res.changes.monthlyPlans,
            group: _period, sort: _period);
        await _documents(RemoteEntity.budget, res.changes.budgets,
            group: _period, sort: _period);
        await _documents(RemoteEntity.savingsGoal, res.changes.savingsGoals,
            sort: (d) => d['createdAt'] as String?);
        await _documents(RemoteEntity.contribution, res.changes.contributions,
            group: (d) => d['goalId'] as String?,
            sort: (d) => d['contributionDate'] as String?);
        await _documents(RemoteEntity.recurring, res.changes.recurring,
            sort: (d) => d['nextOccurrenceDate'] as String?);
        await _documents(RemoteEntity.occurrence, res.changes.occurrences,
            group: (d) => d['recurringTransactionId'] as String?,
            sort: (d) => d['scheduledDate'] as String?);
        await _documents(RemoteEntity.notification, res.changes.notifications,
            sort: (d) => d['createdAt'] as String?);

        final preferences = res.changes.preferences;
        if (preferences != null) {
          await _putDocument(
              RemoteEntity.preferences, RemoteEntity.preferencesId, preferences);

          final currency = preferences['currency'];
          if (currency is String) {
            await _setMeta(SyncKeys.currency, currency);
          }
        }

        for (final d in res.deletions) {
          if (d.entityType == _transactionEntity) {
            await (_db.delete(_db.localTransactions)
                  ..where((t) => t.id.equals(d.id)))
                .go();

            await (_db.delete(_db.outbox)..where((o) => o.entityId.equals(d.id)))
                .go();
            continue;
          }

          await (_db.delete(_db.remoteDocuments)
                ..where((r) => r.entity.equals(d.entityType) & r.id.equals(d.id)))
              .go();

          await (_db.delete(_db.remoteDocuments)..where((r) => r.groupKey.equals(d.id)))
              .go();
        }

        final currency = res.changes.transactions.lastOrNull?.currency;
        if (currency != null) {
          await _setMeta(SyncKeys.currency, currency);
        }
      });

  Future<void> _documents(
    String entity,
    List<Map<String, dynamic>> documents, {
    String? Function(Map<String, dynamic>)? group,
    String? Function(Map<String, dynamic>)? sort,
  }) async {
    for (final doc in documents) {
      final id = doc['id'];
      if (id is! String) continue;

      await _putDocument(entity, id, doc,
          groupKey: group?.call(doc), sortKey: sort?.call(doc));
    }
  }

  Future<void> _putDocument(
    String entity,
    String id,
    Map<String, dynamic> payload, {
    String? groupKey,
    String? sortKey,
  }) =>
      _db.into(_db.remoteDocuments).insertOnConflictUpdate(RemoteDocumentsCompanion(
            entity: Value(entity),
            id: Value(id),
            groupKey: Value(groupKey),
            sortKey: Value(sortKey),
            payload: Value(jsonEncode(payload)),
          ));

  static String? _period(Map<String, dynamic> doc) {
    final year = doc['year'];
    final month = doc['month'];
    if (year is! int || month is! int) return null;
    return '$year-${month.toString().padLeft(2, '0')}';
  }

  String? _withOverlap(String? nextSince) {
    if (nextSince == null) return null;
    final parsed = DateTime.tryParse(nextSince);
    if (parsed == null) return nextSince;
    return parsed.subtract(_overlap).toUtc().toIso8601String();
  }

  LocalCategoriesCompanion _categoryRow(Category c) => LocalCategoriesCompanion(
        id: Value(c.id),
        name: Value(c.name),
        icon: Value(c.icon),
        color: Value(c.color),
        type: Value(c.type.name.toUpperCase()),
        systemKey: Value(c.systemKey),
        sortOrder: Value(c.sortOrder),
        archivedAt: Value(c.archivedAt),
      );

  LocalTransactionsCompanion _transactionRow(TransactionResponse t) =>
      LocalTransactionsCompanion(
        id: Value(t.id),
        type: Value(t.type.name.toUpperCase()),
        amount: Value((t.amount * kAmountScale).round()),
        currency: Value(t.currency),
        transactionDate: Value(t.transactionDate),
        description: Value(t.description),
        notes: Value(t.notes),
        categoryId: Value(t.category.id),
        source: Value(t.source.name.toUpperCase()),
        createdAt: Value(t.createdAt),
        dirty: const Value(false),
      );

  Future<String?> _meta(String key) async {
    final row = await (_db.select(_db.syncMeta)..where((m) => m.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> _setMeta(String key, String? value) async {
    if (value == null) {
      await (_db.delete(_db.syncMeta)..where((m) => m.key.equals(key))).go();
      return;
    }
    await _db
        .into(_db.syncMeta)
        .insertOnConflictUpdate(SyncMetaCompanion(key: Value(key), value: Value(value)));
  }
}

final syncEngineProvider = Provider<SyncEngine>((ref) => SyncEngine(
      db: ref.read(nubiDatabaseProvider),
      api: ref.read(syncApiProvider),
      client: ref.read(apiClientProvider),
      log: ref.read(appLoggerProvider),
    ));