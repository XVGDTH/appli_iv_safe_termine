class AppConfig {
  // Configure via: flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8000/api
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8000/api',
  );
}

