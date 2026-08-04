import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

QueryExecutor openEncryptedDatabase() => LazyDatabase(() async {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$_databaseFile');
      final key = await _key();

      return NativeDatabase.createInBackground(
        file,
        setup: (raw) {
          raw.execute("PRAGMA key = \"x'$key'\";");
        },
      );
    });

const _databaseFile = 'nubi_secure.sqlite';

const _keyStorageKey = 'nubi.db_key';

Future<String> _key() async {
  const storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  final existing = await storage.read(key: _keyStorageKey);
  if (existing != null) return existing;

  final random = Random.secure();
  final bytes = List<int>.generate(32, (_) => random.nextInt(256));
  final key = _hex(bytes);

  await storage.write(key: _keyStorageKey, value: key);
  return key;
}

String _hex(List<int> bytes) {
  final buffer = StringBuffer();
  for (final byte in bytes) {
    buffer.write(byte.toRadixString(16).padLeft(2, '0'));
  }
  return buffer.toString();
}