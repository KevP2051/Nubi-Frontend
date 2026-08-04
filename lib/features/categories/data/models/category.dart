import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/transaction_type.dart';

part 'category.freezed.dart';
part 'category.g.dart';

@freezed
abstract class Category with _$Category {
  const factory Category({
    required String id,
    required String name,
    required String icon,
    required String color,
    required TransactionType type,
    String? systemKey,

    int? sortOrder,
    String? archivedAt,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);

  const Category._();

  bool get isArchived => archivedAt != null;

  bool get isSystemLocked => systemKey != null;
}