import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/db/nubi_database.dart';

void main() {
  late Directory temp;

  setUp(() => temp = Directory.systemTemp.createTempSync('nubi_cipher'));
  tearDown(() => temp.deleteSync(recursive: true));

  const key = '00112233445566778899aabbccddeeff'
      '00112233445566778899aabbccddeeff';

  NubiDatabase open(File file, {String? withKey}) => NubiDatabase(
        NativeDatabase(
          file,
          setup: (raw) {
            if (withKey != null) raw.execute('PRAGMA key = "x\'$withKey\'";');
          },
        ),
      );

  test('la librería empaquetada soporta cifrado', () async {
    final file = File('${temp.path}/cifrada.sqlite');

    final db = open(file, withKey: key);
    await db.into(db.syncMeta).insert(
        SyncMetaCompanion.insert(key: 'saldo', value: 'secreto'));
    await db.close();

    expect(file.readAsBytesSync(), isNotEmpty);
    expect(String.fromCharCodes(file.readAsBytesSync()), isNot(contains('secreto')));
  });

  test('sin la clave correcta la base no se abre', () async {
    final file = File('${temp.path}/cifrada.sqlite');

    final db = open(file, withKey: key);
    await db.into(db.syncMeta).insert(
        SyncMetaCompanion.insert(key: 'saldo', value: 'secreto'));
    await db.close();

    final wrong = open(file, withKey: 'ff'.padRight(64, 'f'));
    await expectLater(
      wrong.select(wrong.syncMeta).get(),
      throwsA(anything),
      reason: 'una clave equivocada tiene que fallar, no devolver vacío',
    );
    await wrong.close();
  });

  test('con la clave correcta los datos vuelven', () async {
    final file = File('${temp.path}/cifrada.sqlite');

    final first = open(file, withKey: key);
    await first.into(first.syncMeta).insert(
        SyncMetaCompanion.insert(key: 'saldo', value: 'secreto'));
    await first.close();

    final second = open(file, withKey: key);
    final row = await second.select(second.syncMeta).getSingle();
    expect(row.value, 'secreto');
    await second.close();
  });

  test('el outbox sobrevive a cerrar y reabrir', () async {
    final file = File('${temp.path}/cifrada.sqlite');

    final first = open(file, withKey: key);
    await first.into(first.outbox).insert(OutboxCompanion.insert(
          entity: 'transaction',
          entityId: 'tx-1',
          op: 'create',
          payload: const Value('{}'),
          createdAt: DateTime.utc(2026, 7, 28),
        ));
    await first.close();

    final second = open(file, withKey: key);
    expect(await second.select(second.outbox).get(), hasLength(1));
    await second.close();
  });
}
