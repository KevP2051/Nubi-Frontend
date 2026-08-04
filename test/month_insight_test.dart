import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/db/local_aggregates.dart';
import 'package:nubi/core/db/nubi_database.dart';
import 'package:nubi/core/logging/app_logger.dart';
import 'package:nubi/features/ai/data/insights_repository.dart';
import 'package:nubi/features/ai/domain/llm_runtime.dart';
import 'package:nubi/features/ai/domain/month_insight.dart';
import 'package:nubi/features/ai/domain/number_guard.dart';

void main() {
  const facts = MonthInsightFacts(
    year: 2026,
    month: 7,
    expense: 1200000,
    income: 3200000,
    previousExpense: 1000000,
    topCategoryName: 'Mercado',
    topCategoryAmount: 450000,
  );

  group('hechos del mes', () {
    test('la plantilla dice lo mismo sin modelo, con las cifras de verdad', () {
      final text = facts.fallbackText;

      expect(text, contains('julio'));
      expect(text, contains(r'$1.200.000'));
      expect(text, contains('20.0%'));
      expect(text, contains('más que el mes pasado'));
      expect(text, contains('Mercado'));
    });

    test('la plantilla pasa su propio guardrail', () {
      expect(verifyNumbers(facts.fallbackText, facts.allowedNumbers).approved,
          isTrue);
    });

    test('sin mes anterior no habla de porcentajes', () {
      const sinHistoria = MonthInsightFacts(
        year: 2026,
        month: 7,
        expense: 500000,
        income: 0,
        previousExpense: 0,
      );

      expect(sinHistoria.expenseChangePercent, isNull,
          reason: 'dividir por cero no es "subió un infinito por ciento"');
      expect(sinHistoria.fallbackText, isNot(contains('%')));
    });

    test('el contexto del modelo lleva las cifras formateadas, no doubles', () {
      expect(facts.asContext, contains(r'$1.200.000'));
      expect(facts.asContext, isNot(contains('1200000.0')));
    });

    test('el prompt le prohíbe explícitamente inventar cifras', () {
      expect(facts.prompt, contains('No inventes'));
      expect(facts.prompt, contains(facts.asContext));
    });
  });

  group('resumen del mes', () {
    late NubiDatabase db;

    setUp(() => db = NubiDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    Future<void> seed() async {
      await db.into(db.localCategories).insert(LocalCategoriesCompanion.insert(
            id: 'c1',
            name: 'Mercado',
            icon: 'cart',
            color: '#4CAF50',
            type: 'EXPENSE',
          ));
      await db.into(db.localTransactions).insert(
          LocalTransactionsCompanion.insert(
            id: 't1',
            type: 'EXPENSE',
            amount: 1200000 * kAmountScale,
            currency: 'COP',
            transactionDate: '2026-07-10',
            description: 'Mercado',
            categoryId: 'c1',
            source: 'MANUAL',
            createdAt: '2026-07-10T00:00:00Z',
          ));
    }

    Future<MonthInsight> insightWith(LlmRuntime llm) async {
      await seed();
      final repository = InsightsRepository(
        aggregates: LocalAggregates(db),
        llm: llm,
        log: const AppLogger(minLevel: LogLevel.error, enabled: false),
      );
      return repository.watchMonth(now: DateTime(2026, 7, 28)).first;
    }

    test('sin modelo usa la plantilla, con las cifras reales', () async {
      final insight = await insightWith(const UnavailableLlmRuntime());

      expect(insight.writtenByModel, isFalse);
      expect(insight.text, contains(r'$1.200.000'));
    });

    test('con modelo se enseña lo que escribió, si cuadra', () async {
      final insight = await insightWith(
          _FakeLlm('En julio llevas \$1.200.000 en gastos. Vas bien.'));

      expect(insight.writtenByModel, isTrue);
      expect(insight.text, startsWith('En julio'));
    });

    test('si el modelo se inventa una cifra, se descarta su texto', () async {
      final insight = await insightWith(_FakeLlm(
          'En julio llevas \$1.200.000 y ahorraste \$800.000 este mes.'));

      expect(insight.writtenByModel, isFalse,
          reason: 'el ahorro nunca se le pasó: se lo inventó');
      expect(insight.text, isNot(contains('800.000')));
      expect(insight.text, contains(r'$1.200.000'));
    });

    test('si el modelo devuelve vacío se cae a la plantilla', () async {
      final insight = await insightWith(_FakeLlm('   '));

      expect(insight.writtenByModel, isFalse);
      expect(insight.text, isNotEmpty);
    });
  });
}

class _FakeLlm implements LlmRuntime {
  _FakeLlm(this.output);

  final String output;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<String?> complete(String prompt, {int maxTokens = 0}) async => output;
}
