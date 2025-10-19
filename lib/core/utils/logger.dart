import 'package:flutter/foundation.dart';

class AppLogger {
  static void log(String message) {
    if (kDebugMode) {
      print('🔹 [LOG]: $message');
    }
  }

  static void success(String message) {
    if (kDebugMode) {
      print('✅ [SUCCESS]: $message');
    }
  }

  static void error(String message) {
    if (kDebugMode) {
      print('❌ [ERROR]: $message');
    }
  }
}
