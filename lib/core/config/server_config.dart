import 'package:flutter/foundation.dart';

class ServerConfig {
  const ServerConfig._();

  static String get defaultServerBase {
    if (kIsWeb) {
      return 'http://localhost/api4Flutter';
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2/api4Flutter';
    }

    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return 'http://192.168.31.158/api4Flutter';
    }

    return 'http://localhost/api4Flutter';
  }
}
