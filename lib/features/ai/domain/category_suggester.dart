import '../../../core/enums/transaction_type.dart';

class CategorySuggestion {
  const CategorySuggestion({
    required this.categoryId,
    required this.confidence,
  });

  final String categoryId;

  final double confidence;
}

abstract interface class CategorySuggester {

  Future<List<CategorySuggestion>> suggest({
    required String description,
    required TransactionType type,
  });
}