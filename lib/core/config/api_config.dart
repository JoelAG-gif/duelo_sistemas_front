import 'package:flutter/foundation.dart' show kIsWeb;
class ApiConfig {

  static const String host = String.fromEnvironment(
    'API_HOST',
    defaultValue: kIsWeb ? 'localhost:4000' : '10.0.2.2:4000',
  );

  static const bool seguro = bool.fromEnvironment('API_SEGURO', defaultValue: false);

  static String get graphqlUrl => '${seguro ? 'https' : 'http'}://$host/graphql';

  static String get socketUrl => '${seguro ? 'wss' : 'ws'}://$host/socket/websocket';
}
