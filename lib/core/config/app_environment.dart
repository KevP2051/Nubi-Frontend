enum AppEnvironment {
  dev,
  staging,
  prod;

  static AppEnvironment fromName(String name) {
    switch (name.toLowerCase()) {
      case 'prod':
      case 'production':
        return AppEnvironment.prod;
      case 'staging':
      case 'stage':
        return AppEnvironment.staging;
      case 'dev':
      case 'development':
      default:
        return AppEnvironment.dev;
    }
  }

  bool get isDev => this == AppEnvironment.dev;
  bool get isProd => this == AppEnvironment.prod;

  String get defaultBaseUrl {
    switch (this) {
      case AppEnvironment.staging:
        return 'https://staging.numi.app/api/v1';
      case AppEnvironment.prod:
        return 'https://api.numi.app/api/v1';
      case AppEnvironment.dev:
        return 'http://localhost:8080/api/v1';
    }
  }
}