import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nubi/core/db/nubi_database.dart';

/// Base local en memoria para los tests.
///
/// Hace falta en cualquier test que provoque una transición de sesión: el
/// reseteo borra la base local, y la de verdad pide a path_provider una ruta en
/// disco, que sin binding de Flutter no existe.
///
/// Se usa así, en vez de devolver el Override ya montado, porque Riverpod 3 no
/// exporta el tipo `Override` y no se puede nombrar:
///
/// ```dart
/// ProviderContainer(overrides: [nubiDatabaseProvider.overrideWith(testDatabase)]);
/// ```
NubiDatabase testDatabase(Ref ref) {
  final db = NubiDatabase(NativeDatabase.memory());
  ref.onDispose(db.close);
  return db;
}
