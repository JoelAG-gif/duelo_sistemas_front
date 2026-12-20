import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/api_config.dart';
import '../../../core/router/navegacion.dart';
import '../../../core/router/rutas.dart';
import '../../../data/remote/phoenix_client.dart';
import '../../../providers/providers.dart';
import '../models/duelo_online.dart';
import '../widgets/marcador.dart';
import '../widgets/opcion_button.dart';
import '../widgets/pregunta_view.dart';

/// Duelo en tiempo real: se conecta al Phoenix Channel `duelo:CODIGO`.
/// El servidor es la autoridad; la app solo muestra el estado que recibe.
class DueloOnlineScreen extends ConsumerStatefulWidget {
  const DueloOnlineScreen({super.key, required this.codigo});

  final String codigo;

  @override
  ConsumerState<DueloOnlineScreen> createState() => _DueloOnlineScreenState();
}

class _DueloOnlineScreenState extends ConsumerState<DueloOnlineScreen> {
  PhoenixChannelClient? _cliente;
  StreamSubscription<PhoenixEvento>? _suscripcion;

  String _nombre = '';
  bool _conectando = true;
  String? _error;

  EstadoDuelo? _estado;
  ResultadoPregunta? _resultado;
  int? _miRespuesta;
  int _indiceMostrado = -1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _iniciar());
  }

  @override
  void dispose() {
    _suscripcion?.cancel();
    _cliente?.cerrar();
    super.dispose();
  }

  Future<void> _iniciar() async {
    _nombre = ref.read(nombreJugadorProvider).trim();

    // Si se entró por un deep link todavía no hay nombre: se pide aquí.
    if (_nombre.isEmpty) {
      final escrito = await showDialog<String>(
        context: context,
        barrierDismissible: false,
        builder: (_) => const _DialogoNombre(),
      );
      if (!mounted) return;
      if (escrito == null || escrito.isEmpty) {
        context.go(Rutas.inicio);
        return;
      }
      _nombre = escrito;
      ref.read(nombreJugadorProvider.notifier).state = escrito;
    }

    await _conectar();
  }

  Future<void> _conectar() async {
    await _suscripcion?.cancel();
    await _cliente?.cerrar();
    _cliente = null;

    setState(() {
      _conectando = true;
      _error = null;
    });

    final cliente = PhoenixChannelClient(ApiConfig.socketUrl);
    try {
      final respuesta = await cliente.unirse('duelo:${widget.codigo}', {'jugador': _nombre});
      if (!mounted) {
        await cliente.cerrar();
        return;
      }
      if (!respuesta.ok) {
        await cliente.cerrar();
        setState(() {
          _error = _explicarRazon(respuesta.response['razon']);
          _conectando = false;
        });
        return;
      }

      _cliente = cliente;
      _suscripcion = cliente.eventos.listen(_alEvento);
      _aplicarEstado(EstadoDuelo.fromJson(respuesta.response));
      setState(() => _conectando = false);
    } catch (e) {
      await cliente.cerrar();
      if (!mounted) return;
      setState(() {
        _error = 'No se pudo conectar con el servidor. $e';
        _conectando = false;
      });
    }
  }

  String _explicarRazon(Object? razon) {
    return switch (razon) {
      'duelo_no_existe' => 'El duelo ${widget.codigo} no existe o ya terminó.',
      'duelo_lleno' => 'El duelo ya tiene dos jugadores.',
      'duelo_en_curso' => 'El duelo ya empezó.',
      _ => 'No se pudo entrar al duelo ($razon).',
    };
  }

  void _alEvento(PhoenixEvento evento) {
    if (!mounted) return;
    switch (evento.evento) {
      case 'estado':
        _aplicarEstado(EstadoDuelo.fromJson(evento.payload));
      case 'resultado_pregunta':
        setState(() => _resultado = ResultadoPregunta.fromJson(evento.payload));
      case 'conexion_cerrada':
        setState(() => _error = 'Se perdió la conexión con el servidor.');
    }
  }

  void _aplicarEstado(EstadoDuelo estado) {
    setState(() {
      // Pregunta nueva: se limpia lo de la pregunta anterior
      if (estado.fase == 'en_curso' && estado.indice != _indiceMostrado) {
        _indiceMostrado = estado.indice;
        _miRespuesta = null;
        _resultado = null;
      }
      _estado = estado;
    });
  }

  Future<void> _listo() async {
    try {
      final r = await _cliente!.enviar('listo');
      if (!r.ok) _avisar('No se pudo marcar como listo');
    } catch (e) {
      _avisar('$e');
    }
  }

  Future<void> _responder(int opcion) async {
    if (_miRespuesta != null) return;
    setState(() => _miRespuesta = opcion);
    try {
      final r = await _cliente!.enviar('responder', {'opcion': opcion});
      if (!r.ok) _avisar('No se pudo enviar la respuesta');
    } catch (e) {
      _avisar('$e');
    }
  }

  void _avisar(String mensaje) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: botonVolver(context),
        title: Text('Duelo ${widget.codigo}'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: _contenido(context),
          ),
        ),
      ),
    );
  }

  Widget _contenido(BuildContext context) {
    if (_conectando) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Conectando con el duelo...'),
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48),
            const SizedBox(height: 12),
            Text(_error!, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: _conectar, child: const Text('Reintentar')),
            TextButton(
              onPressed: () => context.go(Rutas.inicio),
              child: const Text('Volver al inicio'),
            ),
          ],
        ),
      );
    }

    final estado = _estado;
    if (estado == null) return const SizedBox.shrink();

    return switch (estado.fase) {
      'esperando' => _sala(context, estado),
      'terminado' => _final(context, estado),
      _ => _pregunta(context, estado),
    };
  }

  // ---------------------------------------------------------- Sala de espera

  Widget _sala(BuildContext context, EstadoDuelo estado) {
    final yo = estado.jugador(_nombre);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text('Código del duelo (compártelo con tu rival)'),
                SelectableText(
                  estado.codigo,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                Text('Enlace: duelosistemas://app/duelo/${estado.codigo}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Jugadores (${estado.jugadores.length}/2)',
            style: Theme.of(context).textTheme.titleMedium),
        for (final j in estado.jugadores)
          ListTile(
            leading: Icon(j.bot ? Icons.smart_toy : Icons.person),
            title: Text(j.nombre),
            trailing: j.listo
                ? const Icon(Icons.check_circle, color: Colors.green)
                : const Text('Esperando...'),
          ),
        if (estado.jugadores.length < 2)
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text('Esperando al segundo jugador...'),
          ),
        const Spacer(),
        FilledButton(
          onPressed: (yo?.listo ?? true) ? null : _listo,
          child: Text((yo?.listo ?? false) ? 'Listo, esperando al rival' : 'Estoy listo'),
        ),
      ],
    );
  }

  // --------------------------------------------------------------- Preguntas

  EstadoOpcion _estadoDe(int i) {
    final r = _resultado;
    if (r != null) {
      if (i == r.correcta) return EstadoOpcion.correcta;
      if (i == _miRespuesta) return EstadoOpcion.incorrecta;
      return EstadoOpcion.neutral;
    }
    return i == _miRespuesta ? EstadoOpcion.seleccionada : EstadoOpcion.neutral;
  }

  Widget _pregunta(BuildContext context, EstadoDuelo estado) {
    final pregunta = estado.pregunta;
    if (pregunta == null) return const Center(child: CircularProgressIndicator());

    final yo = estado.jugador(_nombre);
    final enCurso = estado.fase == 'en_curso';

    return Column(
      children: [
        Marcador(
          actual: estado.indice + 1,
          total: estado.total,
          puntaje: yo?.puntaje ?? 0,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final j in estado.jugadores)
              Chip(
                avatar: Icon(j.bot ? Icons.smart_toy : Icons.person, size: 18),
                label: Text('${j.nombre}: ${j.puntaje}${j.respondio ? ' ✔' : ''}'),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: SingleChildScrollView(
            child: PreguntaView(
              texto: pregunta.texto,
              opciones: pregunta.opciones,
              estados: [for (var i = 0; i < pregunta.opciones.length; i++) _estadoDe(i)],
              habilitado: enCurso && _miRespuesta == null,
              onSeleccionar: _responder,
            ),
          ),
        ),
        Text(
          _resultado != null
              ? 'Siguiente pregunta en un momento...'
              : (_miRespuesta != null
                  ? 'Esperando al rival...'
                  : 'Tienes 20 segundos para responder'),
        ),
      ],
    );
  }

  // ------------------------------------------------------------------- Final

  Widget _final(BuildContext context, EstadoDuelo estado) {
    final ganador = estado.ganador;
    final titulo = ganador == null
        ? 'Empate'
        : (ganador == _nombre ? '¡Ganaste!' : 'Ganó $ganador');

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.emoji_events, size: 72),
          const SizedBox(height: 12),
          Text(titulo, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          for (final j in estado.jugadores)
            Text('${j.nombre}: ${j.puntaje} / ${estado.total}',
                style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 24),
          const Text('El resultado se publicó en Redpanda y actualiza el ranking.',
              textAlign: TextAlign.center),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => context.go(Rutas.historial),
            child: const Text('Ver ranking'),
          ),
          TextButton(
            onPressed: () => context.go(Rutas.inicio),
            child: const Text('Volver al inicio'),
          ),
        ],
      ),
    );
  }
}

class _DialogoNombre extends StatefulWidget {
  const _DialogoNombre();

  @override
  State<_DialogoNombre> createState() => _DialogoNombreState();
}

class _DialogoNombreState extends State<_DialogoNombre> {
  final _controlador = TextEditingController();

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('¿Cómo te llamas?'),
      content: TextField(
        controller: _controlador,
        autofocus: true,
        decoration: const InputDecoration(labelText: 'Tu nombre'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controlador.text.trim()),
          child: const Text('Entrar'),
        ),
      ],
    );
  }
}
