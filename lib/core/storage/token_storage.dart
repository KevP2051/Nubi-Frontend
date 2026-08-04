import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  TokenStorage(this._secure);

  final FlutterSecureStorage _secure;

  static const _kRefresh = 'nubi.refresh_token';

  Future<String?> readRefreshToken() => _secure.read(key: _kRefresh);

  Future<void> writeRefreshToken(String token) =>
      _secure.write(key: _kRefresh, value: token);

  Future<void> clear() => _secure.delete(key: _kRefresh);
}

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  const storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );
  return TokenStorage(storage);
});