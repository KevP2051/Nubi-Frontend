import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'encrypted_database.dart';

part 'nubi_database.g.dart';

const int kAmountScale = 10000;

class LocalCategories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get icon => text()();
  TextColumn get color => text()();

  TextColumn get type => text()();

  TextColumn get systemKey => text().nullable()();
  IntColumn get sortOrder => integer().nullable()();

  TextColumn get archivedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LocalTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get type => text()();

  IntColumn get amount => integer()();

  TextColumn get currency => text()();

  TextColumn get transactionDate => text()();

  TextColumn get description => text()();
  TextColumn get notes => text().nullable()();

  TextColumn get categoryId => text()();

  TextColumn get source => text()();
  TextColumn get createdAt => text()();

  BoolColumn get dirty => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class RemoteDocuments extends Table {

  TextColumn get entity => text()();

  TextColumn get id => text()();

  TextColumn get groupKey => text().nullable()();

  TextColumn get sortKey => text().nullable()();
  TextColumn get payload => text()();

  @override
  Set<Column> get primaryKey => {entity, id};
}

class SyncMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

class Outbox extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get entity => text()();

  TextColumn get entityId => text()();

  TextColumn get op => text()();

  TextColumn get payload => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
}

abstract final class RemoteEntity {
  static const monthlyPlan = 'MONTHLY_PLAN';
  static const budget = 'BUDGET';
  static const savingsGoal = 'SAVINGS_GOAL';
  static const contribution = 'SAVINGS_CONTRIBUTION';
  static const recurring = 'RECURRING';
  static const occurrence = 'OCCURRENCE';
  static const notification = 'NOTIFICATION';

  static const preferences = 'PREFERENCES';
  static const preferencesId = 'me';
}

@DriftDatabase(
    tables: [LocalCategories, LocalTransactions, RemoteDocuments, SyncMeta, Outbox])
class NubiDatabase extends _$NubiDatabase {

  NubiDatabase([QueryExecutor? executor])
      : super(executor ?? openEncryptedDatabase());

  @override
  int get schemaVersion => 1;

  Future<void> wipe() {
    final done = transaction(() async {
      for (final table in allTables) {
        await delete(table).go();
      }
    });

    _pending = done.catchError((Object _) {});
    return done;
  }

  Future<void> _pending = Future.value();

  Future<void> get ready => _pending;

  Future<void> clearMirror() => transaction(() async {
        await delete(localTransactions).go();
        await delete(localCategories).go();
        await delete(remoteDocuments).go();
        await (delete(syncMeta)..where((m) => m.key.equals(SyncKeys.watermark)))
            .go();
      });
}

abstract final class SyncKeys {
  static const watermark = 'watermark';

  static const currency = 'currency';
}

final nubiDatabaseProvider = Provider<NubiDatabase>((ref) {
  final db = NubiDatabase();
  ref.onDispose(db.close);
  return db;
});