import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/nubi_database.dart';
import '../../../core/enums/transaction_type.dart';
import 'models/category.dart';

class CategoriesRepository {
  CategoriesRepository(this._db);

  final NubiDatabase _db;

  Stream<List<Category>> watch({bool includeArchived = false}) {
    final query = _db.select(_db.localCategories);
    if (!includeArchived) {
      query.where((c) => c.archivedAt.isNull());
    }

    query.orderBy([
      (c) => OrderingTerm.asc(c.type),
      (c) => OrderingTerm.asc(c.sortOrder),
      (c) => OrderingTerm.asc(c.name.lower()),
    ]);

    return query.watch().map((rows) => rows.map(_toModel).toList());
  }

  static Category _toModel(LocalCategory c) => Category(
        id: c.id,
        name: c.name,
        icon: c.icon,
        color: c.color,
        type: c.type == 'INCOME' ? TransactionType.income : TransactionType.expense,
        systemKey: c.systemKey,
        sortOrder: c.sortOrder,
        archivedAt: c.archivedAt,
      );
}

final categoriesRepositoryProvider = Provider<CategoriesRepository>(
    (ref) => CategoriesRepository(ref.read(nubiDatabaseProvider)));