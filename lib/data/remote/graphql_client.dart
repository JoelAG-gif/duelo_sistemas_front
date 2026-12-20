import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class GraphqlException implements Exception {
  GraphqlException(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}

/// Cliente GraphQL mínimo sobre HTTP: un POST con { query, variables }.
class GraphqlClient {
  GraphqlClient(this._http, this._url);

  final http.Client _http;
  final String _url;

  Future<Map<String, dynamic>> request(
    String query, {
    Map<String, dynamic>? variables,
  }) async {
    final http.Response respuesta;
    try {
      respuesta = await _http
          .post(
            Uri.parse(_url),
            headers: {'content-type': 'application/json'},
            body: jsonEncode({'query': query, 'variables': variables ?? {}}),
          )
          .timeout(const Duration(seconds: 10));
    } on TimeoutException {
      throw GraphqlException('El servidor no responde (tiempo agotado)');
    } catch (e) {
      throw GraphqlException('No se pudo conectar con el servidor: $e');
    }

    Map<String, dynamic> cuerpo;
    try {
      cuerpo = jsonDecode(utf8.decode(respuesta.bodyBytes)) as Map<String, dynamic>;
    } catch (_) {
      throw GraphqlException('Respuesta inválida del servidor (HTTP ${respuesta.statusCode})');
    }

    final errores = cuerpo['errors'];
    if (errores is List && errores.isNotEmpty) {
      final mensajes = errores
          .map((e) => (e is Map ? e['message'] : e).toString())
          .join('; ');
      throw GraphqlException(mensajes);
    }

    final data = cuerpo['data'];
    if (data is! Map<String, dynamic>) {
      throw GraphqlException('El servidor no devolvió datos (HTTP ${respuesta.statusCode})');
    }
    return data;
  }
}
