import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/router/navegacion.dart';
import '../../../providers/providers.dart';
import '../../temas/models/pregunta.dart';

/// CRUD local de preguntas (Drift) + enviar/descargar del backend (GraphQL).
class PreguntasScreen extends ConsumerWidget {
  const PreguntasScreen({super.key, required this.temaId});

  final String temaId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preguntas = ref.watch(preguntasPorTemaProvider(temaId));

    return Scaffold(
      appBar: AppBar(
        leading: botonVolver(context),
        title: const Text('Mis preguntas'),
        actions: [
          IconButton(
            tooltip: 'Descargar preguntas del servidor',
            icon: const Icon(Icons.cloud_download),
            onPressed: () => _descargar(context, ref),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editar(context, ref, null),
        icon: const Icon(Icons.add),
        label: const Text('Nueva pregunta'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: preguntas.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (lista) {
              if (lista.isEmpty) {
                return const Center(child: Text('No hay preguntas en este tema.'));
              }
              return ListView.builder(
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: lista.length,
                itemBuilder: (context, i) => _ItemPregunta(
                  pregunta: lista[i],
                  onEditar: () => _editar(context, ref, lista[i]),
                  onEliminar: () => _eliminar(context, ref, lista[i]),
                  onPublicar: () => _publicar(context, ref, lista[i]),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _mensaje(BuildContext context, String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> _editar(BuildContext context, WidgetRef ref, Pregunta? existente) async {
    final resultado = await showDialog<_DatosPregunta>(
      context: context,
      builder: (_) => _FormularioPregunta(existente: existente),
    );
    if (resultado == null) return;

    final repo = ref.read(preguntasRepositoryProvider);
    if (existente == null) {
      await repo.crear(
        temaId: temaId,
        texto: resultado.texto,
        opciones: resultado.opciones,
        respuestaCorrecta: resultado.correcta,
      );
    } else {
      await repo.actualizar(
        Pregunta(
          id: existente.id,
          temaId: temaId,
          texto: resultado.texto,
          opciones: resultado.opciones,
          respuestaCorrecta: resultado.correcta,
        ),
      );
    }
  }

  Future<void> _eliminar(BuildContext context, WidgetRef ref, Pregunta p) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar pregunta'),
        content: Text(p.texto),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (confirmar == true) {
      await ref.read(preguntasRepositoryProvider).eliminar(p.id);
    }
  }

  Future<void> _publicar(BuildContext context, WidgetRef ref, Pregunta p) async {
    _mensaje(context, 'Enviando al servidor...');
    try {
      await ref.read(dueloApiProvider).publicarPregunta(p);
      if (context.mounted) _mensaje(context, 'Pregunta publicada en el servidor');
    } catch (e) {
      if (context.mounted) _mensaje(context, 'No se pudo publicar: $e');
    }
  }

  Future<void> _descargar(BuildContext context, WidgetRef ref) async {
    _mensaje(context, 'Descargando del servidor...');
    try {
      final remotas = await ref.read(dueloApiProvider).preguntas(temaId);
      final nuevas = await ref
          .read(preguntasRepositoryProvider)
          .importarRemotas(temaId, remotas);
      if (context.mounted) {
        _mensaje(context, nuevas == 0 ? 'Ya tienes todas las preguntas' : '$nuevas preguntas nuevas');
      }
    } catch (e) {
      if (context.mounted) _mensaje(context, 'No se pudo descargar: $e');
    }
  }
}

class _ItemPregunta extends StatelessWidget {
  const _ItemPregunta({
    required this.pregunta,
    required this.onEditar,
    required this.onEliminar,
    required this.onPublicar,
  });

  final Pregunta pregunta;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;
  final VoidCallback onPublicar;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(pregunta.texto),
        subtitle: Text('Correcta: ${pregunta.opciones[pregunta.respuestaCorrecta]}'),
        trailing: PopupMenuButton<String>(
          onSelected: (accion) {
            switch (accion) {
              case 'editar':
                onEditar();
              case 'publicar':
                onPublicar();
              case 'eliminar':
                onEliminar();
            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'editar', child: Text('Editar')),
            PopupMenuItem(value: 'publicar', child: Text('Publicar en el servidor')),
            PopupMenuItem(value: 'eliminar', child: Text('Eliminar')),
          ],
        ),
      ),
    );
  }
}

class _DatosPregunta {
  const _DatosPregunta(this.texto, this.opciones, this.correcta);

  final String texto;
  final List<String> opciones;
  final int correcta;
}

class _FormularioPregunta extends StatefulWidget {
  const _FormularioPregunta({this.existente});

  final Pregunta? existente;

  @override
  State<_FormularioPregunta> createState() => _FormularioPreguntaState();
}

class _FormularioPreguntaState extends State<_FormularioPregunta> {
  late final TextEditingController _texto;
  late final List<TextEditingController> _opciones;
  late int _correcta;
  String? _error;

  @override
  void initState() {
    super.initState();
    final p = widget.existente;
    _texto = TextEditingController(text: p?.texto ?? '');
    _opciones = [
      for (var i = 0; i < 4; i++)
        TextEditingController(text: (p != null && i < p.opciones.length) ? p.opciones[i] : ''),
    ];
    _correcta = p?.respuestaCorrecta ?? 0;
  }

  @override
  void dispose() {
    _texto.dispose();
    for (final c in _opciones) {
      c.dispose();
    }
    super.dispose();
  }

  void _guardar() {
    final texto = _texto.text.trim();
    final opciones = _opciones.map((c) => c.text.trim()).toList();

    if (texto.length < 5) {
      setState(() => _error = 'Escribe la pregunta (mínimo 5 letras)');
      return;
    }
    if (opciones.any((o) => o.isEmpty)) {
      setState(() => _error = 'Completa las 4 opciones');
      return;
    }
    Navigator.pop(context, _DatosPregunta(texto, opciones, _correcta));
  }

  @override
  Widget build(BuildContext context) {
    const letras = ['A', 'B', 'C', 'D'];
    return AlertDialog(
      title: Text(widget.existente == null ? 'Nueva pregunta' : 'Editar pregunta'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _texto,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Pregunta'),
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < 4; i++)
                TextField(
                  controller: _opciones[i],
                  decoration: InputDecoration(labelText: 'Opción ${letras[i]}'),
                ),
              const SizedBox(height: 16),
              const Text('Respuesta correcta'),
              const SizedBox(height: 8),
              SegmentedButton<int>(
                segments: [
                  for (var i = 0; i < 4; i++)
                    ButtonSegment<int>(value: i, label: Text(letras[i])),
                ],
                selected: {_correcta},
                onSelectionChanged: (s) => setState(() => _correcta = s.first),
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(_error!, style: const TextStyle(color: Colors.red)),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: _guardar, child: const Text('Guardar')),
      ],
    );
  }
}
