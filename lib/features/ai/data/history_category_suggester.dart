import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/nubi_database.dart';
import '../../../core/enums/transaction_type.dart';
import '../domain/category_suggester.dart';
import 'text_tokens.dart';

class HistoryCategorySuggester implements CategorySuggester {
  HistoryCategorySuggester(this._db);

  final NubiDatabase _db;

  static const _historyDepth = 500;
  static const _minConfidence = 0.5;
  static const _maxSuggestions = 3;

  @override
  Future<List<CategorySuggestion>> suggest({
    required String description,
    required TransactionType type,
  }) async {
    final query = tokenize(description);
    if (query.isEmpty) return const [];

    final history = await _history(type);
    if (history.isEmpty) return const [];

    final documents = [
      for (final row in history)
        (categoryId: row.categoryId, tokens: tokenize(row.description)),
    ];

    final idf = _idf(documents.map((d) => d.tokens));

    final queryWeight =
        query.fold<double>(0, (sum, token) => sum + (idf[token] ?? _unseenIdf));
    if (queryWeight == 0) return const [];

    final best = <String, double>{};
    for (final document in documents) {
      var shared = 0.0;
      for (final token in query) {
        if (document.tokens.contains(token)) shared += idf[token] ?? _unseenIdf;
      }
      if (shared == 0) continue;

      final score = shared / queryWeight;
      final current = best[document.categoryId];
      if (current == null || score > current) {
        best[document.categoryId] = score;
      }
    }

    final ranked = best.entries
        .where((e) => e.value >= _minConfidence)
        .map((e) => CategorySuggestion(categoryId: e.key, confidence: e.value))
        .toList()
      ..sort((a, b) => b.confidence.compareTo(a.confidence));

    return ranked.take(_maxSuggestions).toList();
  }

  static const _unseenIdf = 3.0;

  Map<String, double> _idf(Iterable<Set<String>> documents) {
    final total = documents.length;
    final appearances = <String, int>{};

    for (final tokens in documents) {
      for (final token in tokens) {
        appearances.update(token, (v) => v + 1, ifAbsent: () => 1);
      }
    }

    return {
      for (final entry in appearances.entries)
        entry.key: log(total / (1 + entry.value)) + 1,
    };
  }

  Future<List<({String description, String categoryId})>> _history(
      TransactionType type) async {
    final query = _db.select(_db.localTransactions)
      ..where((t) => t.type.equals(type.name.toUpperCase()))
      ..orderBy([(t) => OrderingTerm.desc(t.transactionDate)])
      ..limit(_historyDepth);

    final rows = await query.get();
    return [
      for (final row in rows)
        (description: row.description, categoryId: row.categoryId),
    ];
  }
}

final categorySuggesterProvider = Provider<CategorySuggester>(
    (ref) => HistoryCategorySuggester(ref.read(nubiDatabaseProvider)));