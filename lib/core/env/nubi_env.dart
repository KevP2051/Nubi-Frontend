import '../config/app_config.dart';

@Deprecated('Use AppConfig.resolve().apiBaseUrl (via appConfigProvider) instead')
class NubiEnv {
  const NubiEnv._();

  @Deprecated('Use appConfigProvider')
  static String get baseUrl => AppConfig.resolve().apiBaseUrl;
}