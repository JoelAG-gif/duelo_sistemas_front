import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../core/config/api_config.dart';
import '../data/local/app_database.dart';
import '../data/remote/duelo_api.dart';
import '../data/remote/graphql_client.dart';
import '../data/repositories/duelos_repository.dart';
import '../data/repositories/preguntas_repository.dart';
import '../data/repositories/temas_repository.dart';
import '../features/temas/models/pregunta.dart';
import '../features/temas/models/tema.dart';

// Providers globales 

/// Base de datos Drift: una sola instancia para toda la app.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final temasRepositoryProvider = Provider<TemasRepository>(
  (ref) => TemasRepository(ref.watch(databaseProvider)),
);

final preguntasRepositoryProvider = Provider<PreguntasRepository>(
  (ref) => PreguntasRepository(ref.watch(databaseProvider)),
);

final duelosRepositoryProvider = Provider<DuelosRepository>(
  (ref) => DuelosRepository(ref.watch(databaseProvider)),
);

// Conexión al backend

final httpClientProvider = Provider<http.Client>((ref) {
  final cliente = http.Client();
  ref.onDispose(cliente.close);
  return cliente;
});

final dueloApiProvider = Provider<DueloApi>((ref) {
  return DueloApi(GraphqlClient(ref.watch(httpClientProvider), ApiConfig.graphqlUrl));
});

// Estado de la UI

/// Nombre que usa el jugador en los duelos online.
final nombreJugadorProvider = StateProvider<String>((ref) => '');

final temasProvider = StreamProvider.autoDispose<List<Tema>>(
  (ref) => ref.watch(temasRepositoryProvider).watchTemas(),
);

final preguntasPorTemaProvider =
    StreamProvider.autoDispose.family<List<Pregunta>, String>(
  (ref, temaId) => ref.watch(preguntasRepositoryProvider).watchPorTema(temaId),
);

final historialLocalProvider = StreamProvider.autoDispose<List<DueloRow>>(
  (ref) => ref.watch(duelosRepositoryProvider).watchHistorial(),
);

/// Ranking global del servidor. Maneja los estados cargando / éxito / error.
final rankingProvider = FutureProvider.autoDispose<List<PuestoRanking>>(
  (ref) => ref.watch(dueloApiProvider).ranking(),
);
