import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/local_aggregates.dart';
import '../../../core/logging/app_logger.dart';
import '../../dashboard/data/dashboard_api.dart';
import '../domain/llm_runtime.dart';
import 'gemma_llm_runtime.dart';
import '../domain/month_insight.dart';
import '../domain/number_guard.dart';

class MonthInsight {
  const MonthInsight({required this.text, required this.writtenByModel});

  final String text;
  final bool writtenByModel;
}

class InsightsRepository {
  InsightsRepository({
    required LocalAggregates aggregates,
    required LlmRuntime llm,
    required AppLogger log,
  })  : _aggregates = aggregates,
        _llm = llm,
        _log = log;

  final LocalAggregates _aggregates;
  final LlmRuntime _llm;
  final AppLogger _log;

  static const _maxTokens = 120;

  Stream<MonthInsight> watchMonth({DateTime? now}) {
    final today = now ?? DateTime.now();
    final from = isoDate(DateTime(today.year, today.month));
    final to = isoDate(DateTime(today.year, today.month + 1, 0));

    return _aggregates
        .totals(from: from, to: to)
        .asyncMap((totals) async => _write(await _facts(today, totals)));
  }

  Future<MonthInsightFacts> currentFacts({DateTime? now}) async {
    final today = now ?? DateTime.now();
    final from = isoDate(DateTime(today.year, today.month));
    final to = isoDate(DateTime(today.year, today.month + 1, 0));
    final totals = await _aggregates.totals(from: from, to: to).first;
    return _facts(today, totals);
  }

  Future<MonthInsightFacts> _facts(DateTime today, PeriodTotals totals) async {
    final from = isoDate(DateTime(today.year, today.month));
    final to = isoDate(DateTime(today.year, today.month + 1, 0));
    final previousFrom = isoDate(DateTime(today.year, today.month - 1));
    final previousTo = isoDate(DateTime(today.year, today.month, 0));

    final previous =
        await _aggregates.totals(from: previousFrom, to: previousTo).first;
    final byCategory = await _aggregates
        .spendingByCategory(from: from, to: to, type: 'EXPENSE')
        .first;
    final balance = await _aggregates.balance(today: isoDate(today)).first;

    final top = byCategory.isEmpty ? null : byCategory.first;
    return MonthInsightFacts(
      year: today.year,
      month: today.month,
      expense: totals.expense,
      income: totals.income,
      previousExpense: previous.expense,
      topCategoryName: top?.name,
      topCategoryAmount: top?.total,
      balance: balance.current,
      scheduledFuture: balance.scheduledFuture,
      topCategories: [
        for (final c in byCategory.take(_chatCategories))
          (name: c.name, amount: c.total),
      ],
    );
  }

  static const _chatCategories = 5;

  Future<MonthInsight> _write(MonthInsightFacts facts) async {
    if (!await _llm.isAvailable()) {
      return MonthInsight(text: facts.fallbackText, writtenByModel: false);
    }

    final generated = await _llm.complete(facts.prompt, maxTokens: _maxTokens);
    if (generated == null || generated.trim().isEmpty) {
      return MonthInsight(text: facts.fallbackText, writtenByModel: false);
    }

    final verdict = verifyNumbers(generated, facts.allowedNumbers);
    if (!verdict.approved) {
      _log.warn('Resumen descartado: el modelo escribió una cifra que no se le '
          'dio (${verdict.offendingNumber})');
      return MonthInsight(text: facts.fallbackText, writtenByModel: false);
    }

    return MonthInsight(text: generated.trim(), writtenByModel: true);
  }
}

final llmRuntimeProvider = Provider<LlmRuntime>(
    (ref) => GemmaLlmRuntime(log: ref.read(appLoggerProvider)));

final insightsRepositoryProvider = Provider<InsightsRepository>(
    (ref) => InsightsRepository(
          aggregates: ref.read(localAggregatesProvider),
          llm: ref.read(llmRuntimeProvider),
          log: ref.read(appLoggerProvider),
        ));

final monthInsightProvider = StreamProvider<MonthInsight>(
    (ref) => ref.read(insightsRepositoryProvider).watchMonth());