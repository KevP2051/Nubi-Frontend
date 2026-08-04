import 'package:flutter_test/flutter_test.dart';
import 'package:nubi/core/config/app_config.dart';
import 'package:nubi/core/config/app_environment.dart';

void main() {
  void check(AppEnvironment env, String url) =>
      AppConfig.requireSecureUrl(env, url);

  test('producción con HTTP no arranca', () {
    expect(
      () => check(AppEnvironment.prod, 'http://192.168.20.31:8080/api/v1'),
      throwsStateError,
    );
  });

  test('staging tampoco', () {
    expect(
      () => check(AppEnvironment.staging, 'http://staging.numi.app/api/v1'),
      throwsStateError,
    );
  });

  test('el error dice qué URL es y por qué importa', () {
    try {
      check(AppEnvironment.prod, 'http://api.numi.app/api/v1');
      fail('debería haber lanzado');
    } on StateError catch (e) {
      expect(e.message, contains('http://api.numi.app/api/v1'));
      expect(e.message, contains('HTTPS'));
      expect(e.message, contains('NUBI_API_URL'));
    }
  });

  test('HTTPS pasa en los dos entornos', () {
    check(AppEnvironment.prod, 'https://api.numi.app/api/v1');
    check(AppEnvironment.staging, 'https://staging.numi.app/api/v1');
  });

  test('desarrollo sigue pudiendo usar HTTP', () {
    check(AppEnvironment.dev, 'http://localhost:8080/api/v1');
  });

  test('los defaults de cada entorno ya cumplen', () {
    check(AppEnvironment.prod, AppEnvironment.prod.defaultBaseUrl);
    check(AppEnvironment.staging, AppEnvironment.staging.defaultBaseUrl);
  });
}
