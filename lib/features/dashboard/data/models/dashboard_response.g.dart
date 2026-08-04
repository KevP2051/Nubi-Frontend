part of 'dashboard_response.dart';

_DashboardResponse _$DashboardResponseFromJson(Map<String, dynamic> json) =>
    _DashboardResponse(
      today: json['today'] as String,
      currency: json['currency'] as String,
      balance: BalanceSummary.fromJson(json['balance'] as Map<String, dynamic>),
      month: PeriodSummary.fromJson(json['month'] as Map<String, dynamic>),
      week: WeeklySummary.fromJson(json['week'] as Map<String, dynamic>),
      topExpenseCategories: (json['topExpenseCategories'] as List<dynamic>)
          .map((e) => CategorySpendingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      budget: json['budget'] == null
          ? null
          : BudgetProgress.fromJson(json['budget'] as Map<String, dynamic>),
      savingsGoals: (json['savingsGoals'] as List<dynamic>)
          .map((e) => GoalProgress.fromJson(e as Map<String, dynamic>))
          .toList(),
      upcoming: (json['upcoming'] as List<dynamic>)
          .map((e) => UpcomingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      pendingOccurrences: (json['pendingOccurrences'] as num).toInt(),
      recentActivity: (json['recentActivity'] as List<dynamic>)
          .map((e) => RecentTransaction.fromJson(e as Map<String, dynamic>))
          .toList(),
      unreadNotifications: (json['unreadNotifications'] as num).toInt(),
    );

Map<String, dynamic> _$DashboardResponseToJson(_DashboardResponse instance) =>
    <String, dynamic>{
      'today': instance.today,
      'currency': instance.currency,
      'balance': instance.balance.toJson(),
      'month': instance.month.toJson(),
      'week': instance.week.toJson(),
      'topExpenseCategories': instance.topExpenseCategories
          .map((e) => e.toJson())
          .toList(),
      'budget': ?instance.budget?.toJson(),
      'savingsGoals': instance.savingsGoals.map((e) => e.toJson()).toList(),
      'upcoming': instance.upcoming.map((e) => e.toJson()).toList(),
      'pendingOccurrences': instance.pendingOccurrences,
      'recentActivity': instance.recentActivity.map((e) => e.toJson()).toList(),
      'unreadNotifications': instance.unreadNotifications,
    };

_BalanceSummary _$BalanceSummaryFromJson(Map<String, dynamic> json) =>
    _BalanceSummary(
      current: (json['current'] as num).toDouble(),
      scheduledFuture: (json['scheduledFuture'] as num).toDouble(),
      projected: (json['projected'] as num).toDouble(),
    );

Map<String, dynamic> _$BalanceSummaryToJson(_BalanceSummary instance) =>
    <String, dynamic>{
      'current': instance.current,
      'scheduledFuture': instance.scheduledFuture,
      'projected': instance.projected,
    };

_Comparison _$ComparisonFromJson(Map<String, dynamic> json) => _Comparison(
  previousIncome: (json['previousIncome'] as num).toDouble(),
  previousExpense: (json['previousExpense'] as num).toDouble(),
  incomeChangePercent: (json['incomeChangePercent'] as num?)?.toDouble(),
  expenseChangePercent: (json['expenseChangePercent'] as num?)?.toDouble(),
);

Map<String, dynamic> _$ComparisonToJson(_Comparison instance) =>
    <String, dynamic>{
      'previousIncome': instance.previousIncome,
      'previousExpense': instance.previousExpense,
      'incomeChangePercent': ?instance.incomeChangePercent,
      'expenseChangePercent': ?instance.expenseChangePercent,
    };

_PeriodSummary _$PeriodSummaryFromJson(Map<String, dynamic> json) =>
    _PeriodSummary(
      from: json['from'] as String,
      to: json['to'] as String,
      income: (json['income'] as num).toDouble(),
      expense: (json['expense'] as num).toDouble(),
      net: (json['net'] as num).toDouble(),
      transactionCount: (json['transactionCount'] as num).toInt(),
      vsPrevious: json['vsPrevious'] == null
          ? null
          : Comparison.fromJson(json['vsPrevious'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PeriodSummaryToJson(_PeriodSummary instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'income': instance.income,
      'expense': instance.expense,
      'net': instance.net,
      'transactionCount': instance.transactionCount,
      'vsPrevious': ?instance.vsPrevious?.toJson(),
    };

_WeeklySummary _$WeeklySummaryFromJson(Map<String, dynamic> json) =>
    _WeeklySummary(
      from: json['from'] as String,
      to: json['to'] as String,
      income: (json['income'] as num).toDouble(),
      expense: (json['expense'] as num).toDouble(),
      net: (json['net'] as num).toDouble(),
      transactionCount: (json['transactionCount'] as num).toInt(),
      vsPrevious: json['vsPrevious'] == null
          ? null
          : Comparison.fromJson(json['vsPrevious'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WeeklySummaryToJson(_WeeklySummary instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'income': instance.income,
      'expense': instance.expense,
      'net': instance.net,
      'transactionCount': instance.transactionCount,
      'vsPrevious': ?instance.vsPrevious?.toJson(),
    };

_CategorySpendingItem _$CategorySpendingItemFromJson(
  Map<String, dynamic> json,
) => _CategorySpendingItem(
  categoryId: json['categoryId'] as String,
  name: json['name'] as String,
  icon: json['icon'] as String,
  color: json['color'] as String,
  total: (json['total'] as num).toDouble(),
  percentOfTotal: (json['percentOfTotal'] as num).toDouble(),
  transactionCount: (json['transactionCount'] as num).toInt(),
);

Map<String, dynamic> _$CategorySpendingItemToJson(
  _CategorySpendingItem instance,
) => <String, dynamic>{
  'categoryId': instance.categoryId,
  'name': instance.name,
  'icon': instance.icon,
  'color': instance.color,
  'total': instance.total,
  'percentOfTotal': instance.percentOfTotal,
  'transactionCount': instance.transactionCount,
};

_BudgetProgress _$BudgetProgressFromJson(Map<String, dynamic> json) =>
    _BudgetProgress(
      limitAmount: (json['limitAmount'] as num?)?.toDouble(),
      spent: (json['spent'] as num?)?.toDouble(),
      remaining: (json['remaining'] as num?)?.toDouble(),
      usedPercent: (json['usedPercent'] as num?)?.toDouble(),
      status: json['status'] as String,
      exceededCategories: (json['exceededCategories'] as num).toInt(),
    );

Map<String, dynamic> _$BudgetProgressToJson(_BudgetProgress instance) =>
    <String, dynamic>{
      'limitAmount': ?instance.limitAmount,
      'spent': ?instance.spent,
      'remaining': ?instance.remaining,
      'usedPercent': ?instance.usedPercent,
      'status': instance.status,
      'exceededCategories': instance.exceededCategories,
    };

_GoalProgress _$GoalProgressFromJson(Map<String, dynamic> json) =>
    _GoalProgress(
      goalId: json['goalId'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      color: json['color'] as String,
      targetAmount: (json['targetAmount'] as num).toDouble(),
      currentAmount: (json['currentAmount'] as num).toDouble(),
      progressPercent: (json['progressPercent'] as num).toDouble(),
      targetDate: json['targetDate'] as String?,
    );

Map<String, dynamic> _$GoalProgressToJson(_GoalProgress instance) =>
    <String, dynamic>{
      'goalId': instance.goalId,
      'name': instance.name,
      'icon': instance.icon,
      'color': instance.color,
      'targetAmount': instance.targetAmount,
      'currentAmount': instance.currentAmount,
      'progressPercent': instance.progressPercent,
      'targetDate': ?instance.targetDate,
    };

_UpcomingItem _$UpcomingItemFromJson(Map<String, dynamic> json) =>
    _UpcomingItem(
      recurringId: json['recurringId'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      categoryName: json['categoryName'] as String,
      categoryIcon: json['categoryIcon'] as String,
      categoryColor: json['categoryColor'] as String,
      nextOccurrenceDate: json['nextOccurrenceDate'] as String,
      daysUntil: (json['daysUntil'] as num).toInt(),
      autoPost: json['autoPost'] as bool,
    );

Map<String, dynamic> _$UpcomingItemToJson(_UpcomingItem instance) =>
    <String, dynamic>{
      'recurringId': instance.recurringId,
      'description': instance.description,
      'amount': instance.amount,
      'categoryName': instance.categoryName,
      'categoryIcon': instance.categoryIcon,
      'categoryColor': instance.categoryColor,
      'nextOccurrenceDate': instance.nextOccurrenceDate,
      'daysUntil': instance.daysUntil,
      'autoPost': instance.autoPost,
    };

_RecentTransaction _$RecentTransactionFromJson(Map<String, dynamic> json) =>
    _RecentTransaction(
      id: json['id'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] as String,
      categoryName: json['categoryName'] as String,
      categoryIcon: json['categoryIcon'] as String,
      categoryColor: json['categoryColor'] as String,
      transactionDate: json['transactionDate'] as String,
    );

Map<String, dynamic> _$RecentTransactionToJson(_RecentTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description': instance.description,
      'amount': instance.amount,
      'type': instance.type,
      'categoryName': instance.categoryName,
      'categoryIcon': instance.categoryIcon,
      'categoryColor': instance.categoryColor,
      'transactionDate': instance.transactionDate,
    };