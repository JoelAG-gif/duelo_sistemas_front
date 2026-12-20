import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/navegacion.dart';
import '../../../core/router/rutas.dart';
import '../../../providers/providers.dart';
import '../../temas/models/pregunta.dart';
import '../widgets/marcador.dart';
import '../widgets/opcion_button.dart';
import '../widgets/pregunta_view.dart';
import '../widgets/resultado_view.dart';

/// Modo práctica: funciona sin internet, con las preguntas guardadas en Drift.
class PracticaScreen extends ConsumerStatefulWidget {
  const PracticaScreen({super.key, required this.temaId});

  final String temaId;

  @override
  ConsumerState<PracticaScreen> createState() => _PracticaScreenState();
}

class _PracticaScreenState extends ConsumerState<PracticaScreen> {
  static const _preguntasPorDuelo = 5;

  List<Pregunta> _preguntas = [];
  bool _cargando = true;
  int _indice = 0;
  int _puntaje = 0;
  int? _seleccionada;
  bool _guardado = false;

  bool get _terminado => _preguntas.isNotEmpty && _indice >= _preguntas.length;

  @override
  void initState() {
    super.initState();
    _iniciar();
  }

  Future<void> _iniciar() async {
    setState(() => _cargando = true);
    final lista = await ref
        .read(preguntasRepositoryProvider)
        .aleatorias(widget.temaId, _preguntasPorDuelo);
    if (!mounted) return;
    setState(() {
      _preguntas = lista;
      _indice = 0;
      _puntaje = 0;
      _seleccionada = null;
      _guardado = false;
      _cargando = false;
    });
  }

  void _responder(int opcion) {
    if (_seleccionada != null) return;
    setState(() {
      _seleccionada = opcion;
      if (opcion == _preguntas[_indice].respuestaCorrecta) _puntaje++;
    });
  }

  void _siguiente() {
    setState(() {
      _indice++;
      _seleccionada = null;
    });
    if (_terminado && !_guardado) {
      _guardado = true;
      // Se guarda en Drift: el historial persiste aunque se cierre la app.
      ref.read(duelosRepositoryProvider).guardar(
            temaId: widget.temaId,
            puntaje: _puntaje,
            total: _preguntas.length,
            rival: 'Práctica',
          );
    }
  }

  List<EstadoOpcion> _estados(Pregunta p) {
    return [
      for (var i = 0; i < p.opciones.length; i++)
        if (_seleccionada == null)
          EstadoOpcion.neutral
        else if (i == p.respuestaCorrecta)
          EstadoOpcion.correcta
        else if (i == _seleccionada)
          EstadoOpcion.incorrecta
        else
          EstadoOpcion.neutral,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: botonVolver(context),
        title: const Text('Práctica'),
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
    if (_cargando) return const Center(child: CircularProgressIndicator());

    if (_preguntas.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Este tema no tiene preguntas. Agrega algunas en "Mis preguntas".'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.push(Rutas.preguntas(widget.temaId)),
              child: const Text('Ir a Mis preguntas'),
            ),
          ],
        ),
      );
    }

    if (_terminado) {
      return ResultadoView(
        puntaje: _puntaje,
        total: _preguntas.length,
        onReintentar: _iniciar,
        onVolver: () => context.go(Rutas.inicio),
      );
    }

    final pregunta = _preguntas[_indice];
    return Column(
      children: [
        Marcador(actual: _indice + 1, total: _preguntas.length, puntaje: _puntaje),
        const SizedBox(height: 24),
        Expanded(
          child: SingleChildScrollView(
            child: PreguntaView(
              texto: pregunta.texto,
              opciones: pregunta.opciones,
              estados: _estados(pregunta),
              habilitado: _seleccionada == null,
              onSeleccionar: _responder,
            ),
          ),
        ),
        FilledButton(
          onPressed: _seleccionada == null ? null : _siguiente,
          child: Text(_indice == _preguntas.length - 1 ? 'Ver resultado' : 'Siguiente'),
        ),
      ],
    );
  }
}
