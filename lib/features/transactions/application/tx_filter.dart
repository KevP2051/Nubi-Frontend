import '../../../core/enums/transaction_type.dart';

class TxFilter {
  const TxFilter({
    this.type,
    this.categoryId,
    this.from,
    this.to,
    this.minAmount,
    this.maxAmount,
    this.search,
  });

  final TransactionType? type;
  final String? categoryId;
  final DateTime? from;
  final DateTime? to;
  final double? minAmount;
  final double? maxAmount;
  final String? search;

  bool get hasAdvanced =>
      categoryId != null ||
      from != null ||
      to != null ||
      minAmount != null ||
      maxAmount != null;

  bool get summarizable =>
      type == null &&
      categoryId == null &&
      minAmount == null &&
      maxAmount == null &&
      (search == null || search!.trim().isEmpty);

  Map<String, dynamic> toQuery() => {
        if (type != null) 'type': type!.name.toUpperCase(),
        if (categoryId != null) 'categoryId': categoryId,
        if (from != null) 'from': _date(from!),
        if (to != null) 'to': _date(to!),
        if (minAmount != null) 'minAmount': minAmount,
        if (maxAmount != null) 'maxAmount': maxAmount,
        if (search != null && search!.trim().isNotEmpty) 'search': search!.trim(),
      };

  static String _date(DateTime d) => d.toIso8601String().split('T').first;
}