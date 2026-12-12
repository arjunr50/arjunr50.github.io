import 'dart:io';

abstract final class ApiConfig {
  static const baseUrl = 'https://unified-backend-wrmb.onrender.com';

  static const apiKeyEnvironmentVariable = 'PORTFOLIO_API_KEY';

  static String get apiKey {
    final key = Platform.environment[apiKeyEnvironmentVariable];
    if (key == null || key.isEmpty) {
      throw StateError('Set the $apiKeyEnvironmentVariable environment variable to the backend API key.');
    }
    return key;
  }

  static const timeout = Duration(seconds: 90);
}
