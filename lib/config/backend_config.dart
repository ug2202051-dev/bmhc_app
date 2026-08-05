import 'package:flutter/foundation.dart';

class BackendConfig {
  // Use the live backend API instead of the in-memory mock data.
  static const bool useMockBackend = false;

  // Android emulator cannot access host machine by localhost.
  // It must use 10.0.2.2 to reach the local backend server.
  static String get _host {
    if (kIsWeb) return 'http://localhost:8080';

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return 'http://10.0.2.2:8080';
      default:
        return 'http://localhost:8080';
    }
  }

  static String get baseUrl => '$_host/api';

  // Test credentials for API
  static const String testEmail = 'test@example.com';
  static const String testPassword = 'password123';
}
