import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/nubi_database.dart';
import '../../../core/enums/transaction_source.dart';
import '../../../core/enums/transaction_type.dart';
import '../../../core/sync/sync_engine.dart';
import '../../categories/data/models/category.dart';
import '../application/tx_filter.dart';
import 'models/transaction.dart';
import 'models/transaction_summary.dart';

class TransactionsRepository {
  TransactionsRepository(this._db);

  final NubiDatabase _db;

  static const _uuid = Uuid();

  static const _unknownCategory = Category(
    id: '',
    name: 'Sin categoría',
    icon: 'question',
    color: '#9E9E9E',
    type: TransactionType.expense,
  );

  Stream<List<TransactionResponse>> watch(TxFilter filter, {required int limit}) {
    final query = _db.select(_db.localTransactions).join([
      leftOuterJoin(
        _db.localCategories,
        _db.localCategories.id.equalsExp(_db.localTransactions.categoryId),
      ),
    ])
      ..where(_predicate(filter))
      ..orderBy([
        OrderingTerm.desc(_db.localTransactions.transactionDate),

        OrderingTerm.desc(_db.localTransactions.createdAt),
        OrderingTerm.desc(_db.localTransactions.id),
      ])
      ..limit(limit);

    return query.watch().map((rows) => rows.map(_toResponse).toList());
  }

  Stream<TransactionSummary> watchSummary({String? from, String? to}) {
    final amount = _db.localTransactions.amount;
    final income = coalesce([
      amount.sum(filter: _db.localTransactions.type.equals('INCOME')),
      const Constant(0),
    ]);
    final expense = coalesce([
      amount.sum(filter: _db.localTransactions.type.equals('EXPENSE')),
      const Constant(0),
    ]);
    final count = _db.localTransactions.id.count();

    final query = _db.selectOnly(_db.localTransactions)
      ..addColumns([income, expense, count]);

    if (from != null) {
      query.where(_db.localTransactions.transactionDate.isBiggerOrEqualValue(from));
    }
    if (to != null) {
      query.where(_db.localTransactions.transactionDate.isSmallerOrEqualValue(to));
    }

    return query.watchSingle().map((row) {
      final totalIncome = (row.read(income) ?? 0) / kAmountScale;
      final totalExpense = (row.read(expense) ?? 0) / kAmountScale;
      return TransactionSummary(
        from: from,
        to: to,
        totalIncome: totalIncome,
        totalExpense: totalExpense,
        net: totalIncome - totalExpense,
        transactionCount: row.read(count) ?? 0,
      );
    });
  }

  Stream<TransactionResponse?> watchOne(String id) {
    final query = _db.select(_db.localTransactions).join([
      leftOuterJoin(
        _db.localCategories,
        _db.localCategories.id.equalsExp(_db.localTransactions.categoryId),
      ),
    ])
      ..where(_db.localTransactions.id.equals(id));

    return query.watchSingleOrNull().map((r) => r == null ? null : _toResponse(r));
  }

  Future<String> create({
    required Category category,
    required num amount,
    required String transactionDate,
    required String description,
    String? notes,
  }) async {
    final id = _uuid.v7();
    final body = _body(
      categoryId: category.id,
      amount: amount,
      transactionDate: transactionDate,
      description: description,
      notes: notes,
    )..['id'] = id;

    await _db.transaction(() async {
      await _db.into(_db.localTransactions).insert(LocalTransactionsCompanion.insert(
            id: id,

            type: category.type.name.toUpperCase(),
            amount: (amount * kAmountScale).round(),
            currency: await _currency(),
            transactionDate: transactionDate,
            description: description.trim(),
            notes: Value(_trimToNull(notes)),
            categoryId: category.id,
            source: TransactionSource.manual.name.toUpperCase(),
            createdAt: DateTime.now().toUtc().toIso8601String(),
            dirty: const Value(true),
          ));
      await _enqueue(id, OutboxOp.create, body);
    });

    return id;
  }

  Future<void> update(
    String id, {
    required Category category,
    required num amount,
    required String transactionDate,
    required String description,
    String? notes,
  }) async {
    final body = _body(
      categoryId: category.id,
      amount: amount,
      transactionDate: transactionDate,
      description: description,
      notes: notes,
    );

    await _db.transaction(() async {
      await (_db.update(_db.localTransactions)..where((t) => t.id.equals(id)))
          .write(LocalTransactionsCompanion(
        type: Value(category.type.name.toUpperCase()),
        amount: Value((amount * kAmountScale).round()),
        transactionDate: Value(transactionDate),
        description: Value(description.trim()),
        notes: Value(_trimToNull(notes)),
        categoryId: Value(category.id),
        dirty: const Value(true),
      ));
      await _enqueue(id, OutboxOp.update, body);
    });
  }

  Future<void> delete(String id) => _db.transaction(() async {
        await (_db.delete(_db.localTransactions)..where((t) => t.id.equals(id))).go();
        await _enqueue(id, OutboxOp.delete, null);
      });

  Future<void> _enqueue(String id, String op, Map<String, dynamic>? body) =>
      _db.into(_db.outbox).insert(OutboxCompanion.insert(
            entity: OutboxEntity.transaction,
            entityId: id,
            op: op,
            payload: Value(body == null ? null : jsonEncode(body)),
            createdAt: DateTime.now().toUtc(),
          ));

  Future<String> _currency() async {
    final meta = await (_db.select(_db.syncMeta)
          ..where((m) => m.key.equals(SyncKeys.currency)))
        .getSingleOrNull();
    if (meta != null) return meta.value;

    final last = await (_db.select(_db.localTransactions)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(1))
        .getSingleOrNull();
    return last?.currency ?? 'COP';
  }

  Map<String, dynamic> _body({
    required String categoryId,
    required num amount,
    required String transactionDate,
    required String description,
    String? notes,
  }) {
    return {
      'categoryId': categoryId,
      'amount': amount,
      'transactionDate': transactionDate,
      'description': description.trim(),
      'notes': ?_trimToNull(notes),
    };
  }

  static String? _trimToNull(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  Expression<bool> _predicate(TxFilter f) {
    var where = const Constant(true) as Expression<bool>;
    final t = _db.localTransactions;

    if (f.type != null) {
      where = where & t.type.equals(f.type!.name.toUpperCase());
    }
    if (f.categoryId != null) {
      where = where & t.categoryId.equals(f.categoryId!);
    }
    if (f.from != null) {
      where = where & t.transactionDate.isBiggerOrEqualValue(_date(f.from!));
    }
    if (f.to != null) {
      where = where & t.transactionDate.isSmallerOrEqualValue(_date(f.to!));
    }
    if (f.minAmount != null) {
      where = where & t.amount.isBiggerOrEqualValue((f.minAmount! * kAmountScale).round());
    }
    if (f.maxAmount != null) {
      where = where & t.amount.isSmallerOrEqualValue((f.maxAmount! * kAmountScale).round());
    }

    final search = f.search?.trim();
    if (search != null && search.isNotEmpty) {

      final pattern = '%${_escapeLike(search.toLowerCase())}%';
      where = where & t.description.lower().like(pattern);
    }
    return where;
  }

  static String _escapeLike(String value) => value
      .replaceAll('!', '!!')
      .replaceAll('%', '!%')
      .replaceAll('_', '!_');

  static String _date(DateTime d) => d.toIso8601String().split('T').first;

  TransactionResponse _toResponse(TypedResult row) {
    final tx = row.readTable(_db.localTransactions);
    final cat = row.readTableOrNull(_db.localCategories);

    return TransactionResponse(
      id: tx.id,
      type: _type(tx.type),
      amount: tx.amount / kAmountScale,
      currency: tx.currency,
      transactionDate: tx.transactionDate,
      description: tx.description,
      notes: tx.notes,
      category: cat == null
          ? _unknownCategory
          : Category(
              id: cat.id,
              name: cat.name,
              icon: cat.icon,
              color: cat.color,
              type: _type(cat.type),
              systemKey: cat.systemKey,
              archivedAt: cat.archivedAt,
            ),
      source: _source(tx.source),
      createdAt: tx.createdAt,
    );
  }

  static TransactionType _type(String wire) => wire == 'INCOME'
      ? TransactionType.income
      : TransactionType.expense;

  static TransactionSource _source(String wire) => TransactionSource.values
      .firstWhere((s) => s.name.toUpperCase() == wire,
          orElse: () => TransactionSource.manual);
}

final transactionsRepositoryProvider = Provider<TransactionsRepository>(
    (ref) => TransactionsRepository(ref.read(nubiDatabaseProvider)));

typedef SummaryRange = ({String? from, String? to});

final transactionSummaryProvider =
    StreamProvider.family<TransactionSummary, SummaryRange>((ref, range) => ref
        .read(transactionsRepositoryProvider)
        .watchSummary(from: range.from, to: range.to));