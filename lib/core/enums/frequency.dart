import 'package:json_annotation/json_annotation.dart';

enum Frequency {
  @JsonValue('WEEKLY')
  weekly('WEEKLY', 'Semanal', 'semanas'),
  @JsonValue('MONTHLY')
  monthly('MONTHLY', 'Mensual', 'meses'),
  @JsonValue('QUARTERLY')
  quarterly('QUARTERLY', 'Trimestral', 'trimestres'),
  @JsonValue('SEMIANNUAL')
  semiannual('SEMIANNUAL', 'Semestral', 'semestres'),
  @JsonValue('ANNUAL')
  annual('ANNUAL', 'Anual', 'años');

  const Frequency(this.wireName, this.label, this.pluralUnit);

  final String wireName;
  final String label;
  final String pluralUnit;

  String describe(int intervalCount) =>
      intervalCount <= 1 ? label : 'Cada $intervalCount $pluralUnit';
}