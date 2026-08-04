import '../../../core/utils/formatters.dart';

class MonthInsightFacts {
  const MonthInsightFacts({
    required this.year,
    required this.month,
    required this.expense,
    required this.income,
    required this.previousExpense,
    this.topCategoryName,
    this.topCategoryAmount,
    this.exceededBudgetCategories = 0,
    this.topCategories = const [],
    this.balance,
    this.scheduledFuture,
  });

  final int year;
  final int month;
  final double expense;
  final double income;
  final double previousExpense;

  final String? topCategoryName;
  final double? topCategoryAmount;
  final int exceededBudgetCategories;

  final List<({String name, double amount})> topCategories;

  final double? balance;
  final double? scheduledFuture;

  double get net => income - expense;

  double? get expenseChangePercent =>
      previousExpense == 0 ? null : ((expense - previousExpense) / previousExpense) * 100;

  Set<double> get allowedNumbers {
    final numbers = <double>{
      year.toDouble(),
      month.toDouble(),
      expense,
      income,
      net.abs(),
      previousExpense,
      exceededBudgetCategories.toDouble(),
      ?topCategoryAmount,
    };

    final change = expenseChangePercent;
    if (change != null) {
      numbers.add(change.abs());
      numbers.add(double.parse(change.abs().toStringAsFixed(1)));
      numbers.add(change.abs().roundToDouble());
    }
    return numbers;
  }

  String get asContext {
    final lines = <String>[
      'Mes: ${_monthNames[month - 1]} de $year',
      'Gasto total: ${Money.format(expense)}',
      'Ingreso total: ${Money.format(income)}',
      'Gasto del mes anterior: ${Money.format(previousExpense)}',
    ];

    final change = expenseChangePercent;
    if (change != null) {
      final direction = change >= 0 ? 'más' : 'menos';
      lines.add('Variación del gasto: ${Money.percent(change)} $direction '
          'que el mes anterior');
    }
    if (topCategoryName != null && topCategoryAmount != null) {
      lines.add('Categoría con más gasto: $topCategoryName '
          '(${Money.format(topCategoryAmount!)})');
    }
    if (exceededBudgetCategories > 0) {
      lines.add('Categorías por encima de su tope: $exceededBudgetCategories');
    }
    return lines.join('\n');
  }

  String get asChatContext {
    final lines = <String>[
      'Mes en curso: ${_monthNames[month - 1]} de $year',
      if (balance != null) 'Balance disponible hoy: ${Money.format(balance!)}',
      if (scheduledFuture != null && scheduledFuture != 0)
        'Agendado que aún no pasa: ${Money.format(scheduledFuture!)}',
      'Gasto total del mes: ${Money.format(expense)}',
      'Ingreso total del mes: ${Money.format(income)}',
      net >= 0
          ? 'Le queda a favor: ${Money.format(net)}'
          : 'Va en rojo por: ${Money.format(net.abs())}',
      'Gasto del mes anterior: ${Money.format(previousExpense)}',
    ];

    final change = expenseChangePercent;
    if (change != null) {
      final direction = change >= 0 ? 'más' : 'menos';
      lines.add('Variación del gasto: ${Money.percent(change)} $direction '
          'que el mes anterior');
    }

    if (topCategories.isEmpty) {
      lines.add('Todavía no hay gastos registrados este mes.');
    } else {
      lines.add('Gasto por categoría, de mayor a menor:');
      for (final c in topCategories) {
        lines.add('- ${c.name}: ${Money.format(c.amount)}');
      }
    }
    return lines.join('\n');
  }

  String get fallbackText {
    final parts = <String>[];
    final change = expenseChangePercent;

    if (change == null) {
      parts.add('En ${_monthNames[month - 1]} llevas '
          '${Money.format(expense)} en gastos.');
    } else {
      final direction = change >= 0 ? 'más' : 'menos';
      parts.add('En ${_monthNames[month - 1]} llevas '
          '${Money.format(expense)} en gastos, '
          '${Money.percent(change)} $direction que el mes pasado.');
    }

    if (topCategoryName != null && topCategoryAmount != null) {
      parts.add('Donde más se te fue: $topCategoryName '
          '(${Money.format(topCategoryAmount!)}).');
    }
    if (exceededBudgetCategories > 0) {
      parts.add(exceededBudgetCategories == 1
          ? 'Una categoría pasó su tope.'
          : '$exceededBudgetCategories categorías pasaron su tope.');
    }
    return parts.join(' ');
  }

  String get prompt => '''
Eres el asistente de una app de finanzas personales. Escribe un resumen del mes
para el usuario, en español, en dos frases como máximo.

Reglas:
- Usa ÚNICAMENTE las cifras que aparecen abajo. No sumes, no restes y no estimes.
- No inventes ninguna cifra que no esté en los datos.
- Tono cercano y directo, sin regañar y sin dar consejos financieros.
- No uses listas ni títulos: solo el texto.

Datos:
$asContext

Resumen:''';
}

const _monthNames = [
  'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
  'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
];