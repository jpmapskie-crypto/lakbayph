import 'package:flutter/foundation.dart';

/// API endpoint configuration.
///
/// - Android emulator: use 10.0.2.2 to access host loopback.
/// - iOS simulator / desktop / web: localhost.
/// - Physical device or production: replace with deployed API URL.
class ApiConfig {
  ApiConfig._();

  /// Override at build time:
  ///   flutter run --dart-define=API_BASE_URL=https://lakbay.azurewebsites.net
  static const String _envBaseUrl =
      String.fromEnvironment('API_BASE_URL', defaultValue: '');

  static String get baseUrl {
    if (_envBaseUrl.isNotEmpty) return _envBaseUrl;
    // Android emulator points to host machine via 10.0.2.2
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:5080';
    }
    return 'http://localhost:5080';
  }
}
