import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/duelo/screens/duelo_online_screen.dart';
import '../../features/duelo/screens/practica_screen.dart';
import '../../features/historial/screens/historial_screen.dart';
import '../../features/preguntas/screens/preguntas_screen.dart';
import '../../features/temas/screens/inicio_screen.dart';
import 'rutas.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: Rutas.inicio,
  routes: [
    GoRoute(
      path: Rutas.inicio,
      builder: (context, state) => const InicioScreen(),
    ),
    GoRoute(
      path: '/practica/:temaId',
      builder: (context, state) =>
          PracticaScreen(temaId: state.pathParameters['temaId']!),
    ),
    GoRoute(
      path: '/duelo/:codigo',
      builder: (context, state) => DueloOnlineScreen(
        codigo: state.pathParameters['codigo']!.toUpperCase(),
      ),
    ),
    GoRoute(
      path: Rutas.historial,
      builder: (context, state) => const HistorialScreen(),
    ),
    GoRoute(
      path: '/preguntas/:temaId',
      builder: (context, state) =>
          PreguntasScreen(temaId: state.pathParameters['temaId']!),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('Ruta no encontrada')),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('No existe la ruta ${state.uri}'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => context.go(Rutas.inicio),
            child: const Text('Ir al inicio'),
          ),
        ],
      ),
    ),
  ),
);
