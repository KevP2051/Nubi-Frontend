import 'package:json_annotation/json_annotation.dart';

enum TransactionSource {
  @JsonValue('MANUAL')
  manual,
  @JsonValue('RECURRING')
  recurring,
  @JsonValue('TEMPLATE')
  template,
  @JsonValue('IMPORT')
  import,
  @JsonValue('AI')
  ai,
}