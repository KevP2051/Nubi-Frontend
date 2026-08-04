import 'package:json_annotation/json_annotation.dart';

enum Granularity {
  @JsonValue('DAY')
  day('DAY', 'Día'),
  @JsonValue('WEEK')
  week('WEEK', 'Semana'),
  @JsonValue('MONTH')
  month('MONTH', 'Mes');

  const Granularity(this.wireName, this.label);

  final String wireName;
  final String label;
}