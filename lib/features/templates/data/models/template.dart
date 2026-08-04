import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/enums/transaction_type.dart';

part 'template.freezed.dart';
part 'template.g.dart';

@freezed
abstract class Template with _$Template {
  const factory Template({
    required String id,
    required String name,
    String? description,
    String? icon,
    @Default(<TemplateItem>[]) List<TemplateItem> items,

    @Default(0) double fixedTotal,

    @Default(0) int itemsRequiringAmount,
  }) = _Template;

  factory Template.fromJson(Map<String, dynamic> json) =>
      _$TemplateFromJson(json);

  const Template._();

  bool get hasVariableItems => itemsRequiringAmount > 0;
}

@freezed
abstract class TemplateItem with _$TemplateItem {
  const factory TemplateItem({
    required String id,
    required String categoryId,
    required String categoryName,
    required String categoryIcon,
    required String categoryColor,
    required TransactionType type,

    double? amount,
    required String description,

    int? dayOfMonth,
    int? sortOrder,
  }) = _TemplateItem;

  factory TemplateItem.fromJson(Map<String, dynamic> json) =>
      _$TemplateItemFromJson(json);

  const TemplateItem._();

  bool get hasFixedAmount => amount != null;
}

@freezed
abstract class ApplyResult with _$ApplyResult {
  const factory ApplyResult({
    required bool dryRun,
    required String target,
    required int year,
    required int month,
    @Default(<AppliedItem>[]) List<AppliedItem> applied,
    @Default(<SkippedItem>[]) List<SkippedItem> skipped,
    @Default(0) double totalIncome,
    @Default(0) double totalExpense,
  }) = _ApplyResult;

  factory ApplyResult.fromJson(Map<String, dynamic> json) =>
      _$ApplyResultFromJson(json);
}

@freezed
abstract class AppliedItem with _$AppliedItem {
  const factory AppliedItem({
    required String templateItemId,

    String? createdId,
    required String categoryId,
    required String categoryName,
    required TransactionType type,
    required double amount,
    required String description,
    required String date,
  }) = _AppliedItem;

  factory AppliedItem.fromJson(Map<String, dynamic> json) =>
      _$AppliedItemFromJson(json);
}

@freezed
abstract class SkippedItem with _$SkippedItem {
  const factory SkippedItem({
    required String templateItemId,
    required String description,
    required String reason,
  }) = _SkippedItem;

  factory SkippedItem.fromJson(Map<String, dynamic> json) =>
      _$SkippedItemFromJson(json);
}