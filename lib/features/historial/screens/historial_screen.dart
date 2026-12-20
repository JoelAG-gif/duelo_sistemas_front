import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/router/navegacion.dart';
import '../../../data/local/app_database.dart';
import '../../../providers/providers.dart';

/// Historial local (Drift) + ranking global del servidor (GraphQL / Valkey).
/// En pantallas anchas se muestran lado a lado; en celular, uno debajo del otro.
class HistorialScreen extends ConsumerWidget {
  const HistorialScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final local = _seccionLocal(context, ref);
    final ranking = _seccionRanking(context, ref);

    return Scaffold(
      appBar: AppBar(
        leading: botonVolver(context),
        title: const Text('Historial y ranking'),
      ),
      body: LayoutBuilder(
        builder: (context, c) {
          if (Breakpoints.esAncho(c.maxWidth)) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: ListView(padding: const EdgeInsets.all(16), children: local)),
                Expanded(child: ListView(padding: const EdgeInsets.all(16), children: ranking)),
              ],
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [...local, const SizedBox(height: 24), ...ranking],
          );
        },
      ),
    );
  }

  // ------------------------------------------------ Historial local (Drift)

  List<Widget> _seccionLocal(BuildContext context, WidgetRef ref) {
    final duelos = ref.watch(historialLocalProvider);
    final titulo = Theme.of(context).textTheme.titleLarge;

    return [
      Row(
        children: [
          Expanded(child: Text('Mis duelos (en este dispositivo)', style: titulo)),
          TextButton(
            onPressed: () => ref.read(duelosRepositoryProvider).eliminarTodo(),
            child: const Text('Borrar todo'),
          ),
        ],
      ),
      duelos.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (e, _) => Text('Error al leer el historial: $e'),
        data: (lista) {
          if (lista.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Todavía no has jugado. Juega una práctica y aparecerá aquí.'),
            );
          }
          return Column(
            children: [for (final d in lista) _ItemDuelo(duelo: d)],
          );
        },
      ),
    ];
  }

  // -------------------------------------------------- Ranking (backend)

  List<Widget> _seccionRanking(BuildContext context, WidgetRef ref) {
    final ranking = ref.watch(rankingProvider);
    final titulo = Theme.of(context).textTheme.titleLarge;

    return [
      Row(
        children: [
          Expanded(child: Text('Ranking global', style: titulo)),
          IconButton(
            tooltip: 'Actualizar',
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(rankingProvider),
          ),
        ],
      ),
      ranking.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (e, _) => Column(
          children: [
            Text('No se pudo cargar el ranking: $e'),
            TextButton(
              onPressed: () => ref.invalidate(rankingProvider),
              child: const Text('Reintentar'),
            ),
          ],
        ),
        data: (lista) {
          if (lista.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Aún no hay jugadores en el ranking. Juega un duelo online.'),
            );
          }
          return Column(
            children: [
              for (var i = 0; i < lista.length; i++)
                ListTile(
                  leading: CircleAvatar(child: Text('${i + 1}')),
                  title: Text(lista[i].jugador),
                  trailing: Text('${lista[i].puntos} pts'),
                ),
            ],
          );
        },
      ),
    ];
  }
}

class _ItemDuelo extends ConsumerWidget {
  const _ItemDuelo({required this.duelo});

  final DueloRow duelo;

  String _fecha(DateTime f) {
    String dos(int n) => n.toString().padLeft(2, '0');
    return '${dos(f.day)}/${dos(f.month)}/${f.year} ${dos(f.hour)}:${dos(f.minute)}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: const Icon(Icons.sports_esports),
      title: Text('${duelo.puntaje} / ${duelo.total}  ·  ${duelo.temaId}'),
      subtitle: Text('${_fecha(duelo.fecha)}  ·  ${duelo.rival ?? 'sin rival'}'),
      trailing: IconButton(
        tooltip: 'Eliminar',
        icon: const Icon(Icons.delete_outline),
        onPressed: () => ref.read(duelosRepositoryProvider).eliminar(duelo.id),
      ),
    );
  }
}
