import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logging/app_logger.dart';
import 'nubi_database.dart';

class DocumentsRepository {
  DocumentsRepository(this._db, this._log);

  final NubiDatabase _db;
  final AppLogger _log;

  Stream<List<T>> watchAll<T>(
    String entity,
    T Function(Map<String, dynamic>) decode, {
    String? groupKey,
    bool descending = true,
    int? limit,
  }) {
    final query = _db.select(_db.remoteDocuments)
      ..where((r) => r.entity.equals(entity));

    if (groupKey != null) {
      query.where((r) => r.groupKey.equals(groupKey));
    }
    query.orderBy([
      (r) => OrderingTerm(
          expression: r.sortKey,
          mode: descending ? OrderingMode.desc : OrderingMode.asc),

      (r) => OrderingTerm(expression: r.id),
    ]);
    if (limit != null) {
      query.limit(limit);
    }

    return query.watch().map((rows) => _decodeAll(rows, decode));
  }

  Stream<T?> watchOne<T>(
    String entity,
    T Function(Map<String, dynamic>) decode, {
    String? id,
    String? groupKey,
  }) {
    final query = _db.select(_db.remoteDocuments)
      ..where((r) => r.entity.equals(entity));

    if (id != null) {
      query.where((r) => r.id.equals(id));
    }
    if (groupKey != null) {
      query.where((r) => r.groupKey.equals(groupKey));
    }
    query.limit(1);

    return query.watch().map((rows) => _decodeAll(rows, decode).firstOrNull);
  }

  List<T> _decodeAll<T>(
      List<RemoteDocument> rows, T Function(Map<String, dynamic>) decode) {
    final decoded = <T>[];
    for (final row in rows) {
      try {
        decoded.add(decode(jsonDecode(row.payload) as Map<String, dynamic>));
      } catch (error, stack) {
        _log.error(
            'Documento local ilegible: ${row.entity} ${row.id}', error, stack);
      }
    }
    return decoded;
  }
}

final documentsRepositoryProvider = Provider<DocumentsRepository>((ref) =>
    DocumentsRepository(ref.read(nubiDatabaseProvider), ref.read(appLoggerProvider)));