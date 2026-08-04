import 'package:flutter/material.dart' show ThemeMode;
import 'package:json_annotation/json_annotation.dart';

enum AppTheme {
  @JsonValue('LIGHT')
  light('LIGHT', 'Claro', ThemeMode.light),
  @JsonValue('DARK')
  dark('DARK', 'Oscuro', ThemeMode.dark),
  @JsonValue('SYSTEM')
  system('SYSTEM', 'Automático', ThemeMode.system);

  const AppTheme(this.wireName, this.label, this.themeMode);

  final String wireName;
  final String label;
  final ThemeMode themeMode;

  static AppTheme fromWireName(String? name) {
    for (final v in AppTheme.values) {
      if (v.wireName == name) return v;
    }
    return AppTheme.system;
  }
}

enum WeekStartDay {
  @JsonValue('MONDAY')
  monday('MONDAY', 'Lunes'),
  @JsonValue('SUNDAY')
  sunday('SUNDAY', 'Domingo');

  const WeekStartDay(this.wireName, this.label);

  final String wireName;
  final String label;
}