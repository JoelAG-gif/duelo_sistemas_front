import 'dart:async';
import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';

class PhoenixException implements Exception {
  PhoenixException(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}

/// Respuesta del servidor a un mensaje enviado (join o push).
class PhoenixReply {
  const PhoenixReply({required this.ok, required this.response});

  final bool ok;
  final Map<String, dynamic> response;
}

/// Evento enviado por el servidor (broadcast), por ejemplo "estado".
class PhoenixEvento {
  const PhoenixEvento(this.evento, this.payload);

  final String evento;
  final Map<String, dynamic> payload;
}

/// Cliente mínimo del protocolo de Phoenix Channels (serializer v2).
///
/// Cada mensaje es un arreglo JSON: [join_ref, ref, topic, evento, payload].
///   * Para unirse se envía "phx_join" y el servidor responde con "phx_reply".
///   * Cada push lleva un `ref`; la respuesta "phx_reply" trae el mismo `ref`.
///   * Cada 30 s se envía un "heartbeat" para que la conexión no se cierre.
/// Un solo cliente maneja un solo topic (un duelo).
class PhoenixChannelClient {
  PhoenixChannelClient(this._url);

  final String _url;

  WebSocketChannel? _ws;
  StreamSubscription<dynamic>? _suscripcion;
  Timer? _latido;
  int _contador = 0;
  String? _topic;
  String? _joinRef;
  bool _cerrado = false;

  final Map<String, Completer<PhoenixReply>> _pendientes = {};
  final StreamController<PhoenixEvento> _eventos = StreamController.broadcast();

  Stream<PhoenixEvento> get eventos => _eventos.stream;

  String _nuevoRef() => (++_contador).toString();

  /// Abre el WebSocket y se une al topic. Devuelve la respuesta del join.
  Future<PhoenixReply> unirse(String topic, Map<String, dynamic> params) async {
    final ws = WebSocketChannel.connect(Uri.parse('$_url?vsn=2.0.0'));
    try {
      await ws.ready.timeout(const Duration(seconds: 8));
    } catch (e) {
      throw PhoenixException('No se pudo abrir la conexión: $e');
    }

    _ws = ws;
    _topic = topic;
    _suscripcion = ws.stream.listen(
      _alRecibir,
      onError: (Object _) => _alCerrar(),
      onDone: _alCerrar,
    );
    _latido = Timer.periodic(const Duration(seconds: 30), (_) {
      _enviarCrudo(null, _nuevoRef(), 'phoenix', 'heartbeat', const {});
    });

    _joinRef = _nuevoRef();
    return _push(_joinRef, topic, 'phx_join', params);
  }

  /// Envía un evento al canal y espera la respuesta del servidor.
  Future<PhoenixReply> enviar(String evento, [Map<String, dynamic> payload = const {}]) {
    final topic = _topic;
    if (topic == null || _cerrado) {
      return Future.error(PhoenixException('No hay conexión con el duelo'));
    }
    return _push(_joinRef, topic, evento, payload);
  }

  Future<PhoenixReply> _push(
    String? joinRef,
    String topic,
    String evento,
    Map<String, dynamic> payload,
  ) {
    final ref = _nuevoRef();
    final completer = Completer<PhoenixReply>();
    _pendientes[ref] = completer;
    _enviarCrudo(joinRef, ref, topic, evento, payload);
    return completer.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () {
        _pendientes.remove(ref);
        throw PhoenixException('El servidor no respondió a tiempo');
      },
    );
  }

  void _enviarCrudo(
    String? joinRef,
    String ref,
    String topic,
    String evento,
    Map<String, dynamic> payload,
  ) {
    _ws?.sink.add(jsonEncode([joinRef, ref, topic, evento, payload]));
  }

  void _alRecibir(dynamic datos) {
    final List<dynamic> mensaje;
    try {
      mensaje = jsonDecode(datos as String) as List<dynamic>;
    } catch (_) {
      return;
    }
    if (mensaje.length < 5) return;

    final ref = mensaje[1] as String?;
    final evento = mensaje[3] as String;
    final crudo = mensaje[4];
    final payload =
        crudo is Map ? Map<String, dynamic>.from(crudo) : <String, dynamic>{};

    if (evento == 'phx_reply') {
      final pendiente = ref == null ? null : _pendientes.remove(ref);
      if (pendiente != null && !pendiente.isCompleted) {
        final respuesta = payload['response'];
        pendiente.complete(
          PhoenixReply(
            ok: payload['status'] == 'ok',
            response: respuesta is Map
                ? Map<String, dynamic>.from(respuesta)
                : <String, dynamic>{},
          ),
        );
      }
      return;
    }

    if (!_eventos.isClosed) _eventos.add(PhoenixEvento(evento, payload));
  }

  void _alCerrar() {
    if (_cerrado) return;
    _latido?.cancel();
    for (final pendiente in _pendientes.values) {
      if (!pendiente.isCompleted) {
        pendiente.completeError(PhoenixException('Se perdió la conexión'));
      }
    }
    _pendientes.clear();
    if (!_eventos.isClosed) _eventos.add(const PhoenixEvento('conexion_cerrada', {}));
  }

  /// Sale del canal y cierra el WebSocket.
  Future<void> cerrar() async {
    if (_cerrado) return;
    _cerrado = true;
    _latido?.cancel();
    final topic = _topic;
    if (topic != null) {
      try {
        _enviarCrudo(_joinRef, _nuevoRef(), topic, 'phx_leave', const {});
      } catch (_) {}
    }
    await _suscripcion?.cancel();
    try {
      await _ws?.sink.close();
    } catch (_) {}
    for (final pendiente in _pendientes.values) {
      if (!pendiente.isCompleted) {
        pendiente.completeError(PhoenixException('Conexión cerrada'));
      }
    }
    _pendientes.clear();
    await _eventos.close();
  }
}
