import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/router/rutas.dart';
import '../../../providers/providers.dart';
import '../models/tema.dart';
import '../widgets/tema_card.dart';

class InicioScreen extends ConsumerWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final temas = ref.watch(temasProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Duelo de Sistemas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Historial y ranking',
            onPressed: () => context.push(Rutas.historial),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const _CampoNombre(),
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  onPressed: () => _unirse(context, ref),
                  icon: const Icon(Icons.login),
                  label: const Text('Unirme a un duelo con código'),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: temas.when(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(child: Text('Error al cargar los temas: $e')),
                    data: (lista) => LayoutBuilder(
                      builder: (context, c) => GridView.count(
                        crossAxisCount: Breakpoints.columnasTemas(c.maxWidth),
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        children: [
                          for (final tema in lista)
                            TemaCard(
                              tema: tema,
                              onTap: () => _mostrarOpciones(context, ref, tema),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _mostrarOpciones(BuildContext context, WidgetRef ref, Tema tema) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(tema.nombre, style: Theme.of(context).textTheme.titleLarge),
            ),
            ListTile(
              leading: const Icon(Icons.offline_bolt),
              title: const Text('Practicar sin conexión'),
              subtitle: const Text('Usa las preguntas guardadas en el dispositivo'),
              onTap: () {
                Navigator.pop(sheetContext);
                context.push(Rutas.practica(tema.id));
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Duelo online (contra otro jugador)'),
              subtitle: const Text('Crea una sala y comparte el código'),
              onTap: () {
                Navigator.pop(sheetContext);
                _crearDuelo(context, ref, tema, conBot: false);
              },
            ),
            ListTile(
              leading: const Icon(Icons.smart_toy),
              title: const Text('Duelo online contra el bot'),
              onTap: () {
                Navigator.pop(sheetContext);
                _crearDuelo(context, ref, tema, conBot: true);
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_note),
              title: const Text('Mis preguntas'),
              subtitle: const Text('Agregar, editar o eliminar'),
              onTap: () {
                Navigator.pop(sheetContext);
                context.push(Rutas.preguntas(tema.id));
              },
            ),
          ],
        ),
      ),
    );
  }

  bool _tieneNombre(BuildContext context, WidgetRef ref) {
    if (ref.read(nombreJugadorProvider).trim().isNotEmpty) return true;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Escribe tu nombre antes de jugar online')),
    );
    return false;
  }

  Future<void> _crearDuelo(
    BuildContext context,
    WidgetRef ref,
    Tema tema, {
    required bool conBot,
  }) async {
    if (!_tieneNombre(context, ref)) return;

    // Estado "cargando" mientras se llama al backend
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final duelo = await ref.read(dueloApiProvider).crearDuelo(tema.id, conBot: conBot);
      if (!context.mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      context.push(Rutas.duelo(duelo.codigo));
    } catch (e) {
      if (!context.mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo crear el duelo: $e')),
      );
    }
  }

  Future<void> _unirse(BuildContext context, WidgetRef ref) async {
    if (!_tieneNombre(context, ref)) return;
    final codigo = await showDialog<String>(
      context: context,
      builder: (_) => const _DialogoCodigo(),
    );
    if (codigo == null || codigo.isEmpty || !context.mounted) return;
    context.push(Rutas.duelo(codigo));
  }
}

class _CampoNombre extends ConsumerStatefulWidget {
  const _CampoNombre();

  @override
  ConsumerState<_CampoNombre> createState() => _CampoNombreState();
}

class _CampoNombreState extends ConsumerState<_CampoNombre> {
  late final TextEditingController _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = TextEditingController(text: ref.read(nombreJugadorProvider));
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controlador,
      decoration: const InputDecoration(
        labelText: 'Tu nombre para los duelos online',
        prefixIcon: Icon(Icons.person),
        border: OutlineInputBorder(),
      ),
      onChanged: (valor) => ref.read(nombreJugadorProvider.notifier).state = valor.trim(),
    );
  }
}

class _DialogoCodigo extends StatefulWidget {
  const _DialogoCodigo();

  @override
  State<_DialogoCodigo> createState() => _DialogoCodigoState();
}

class _DialogoCodigoState extends State<_DialogoCodigo> {
  final _controlador = TextEditingController();

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Unirme a un duelo'),
      content: TextField(
        controller: _controlador,
        autofocus: true,
        textCapitalization: TextCapitalization.characters,
        decoration: const InputDecoration(labelText: 'Código del duelo'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controlador.text.trim().toUpperCase()),
          child: const Text('Unirme'),
        ),
      ],
    );
  }
}
