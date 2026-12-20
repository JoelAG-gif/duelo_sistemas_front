import '../../features/temas/models/pregunta.dart';
import 'graphql_client.dart';

class PuestoRanking {
  const PuestoRanking({required this.jugador, required this.puntos});

  final String jugador;
  final int puntos;
}

class DueloCreado {
  const DueloCreado({required this.codigo, required this.temaId, required this.conBot});

  final String codigo;
  final String temaId;
  final bool conBot;
}

/// Operaciones GraphQL contra el backend Phoenix (Absinthe).
class DueloApi {
  DueloApi(this._gql);

  final GraphqlClient _gql;

  /// Banco de preguntas de un tema (consulta).
  Future<List<Pregunta>> preguntas(String temaId) async {
    const query = r'''
      query Preguntas($temaId: String!) {
        preguntas(temaId: $temaId) { id temaId texto opciones respuestaCorrecta }
      }
    ''';
    final data = await _gql.request(query, variables: {'temaId': temaId});
    final lista = data['preguntas'] as List<dynamic>;
    return [
      for (final p in lista.cast<Map<String, dynamic>>())
        Pregunta(
          id: p['id'] as int,
          temaId: p['temaId'] as String,
          texto: p['texto'] as String,
          opciones: (p['opciones'] as List<dynamic>).cast<String>(),
          respuestaCorrecta: p['respuestaCorrecta'] as int,
        ),
    ];
  }

  /// Crea un duelo y devuelve el código para entrar por el Channel (mutación).
  Future<DueloCreado> crearDuelo(String temaId, {bool conBot = false}) async {
    const query = r'''
      mutation Crear($temaId: String!, $conBot: Boolean) {
        crearDuelo(temaId: $temaId, conBot: $conBot) { codigo temaId conBot }
      }
    ''';
    final data = await _gql.request(query, variables: {'temaId': temaId, 'conBot': conBot});
    final d = data['crearDuelo'] as Map<String, dynamic>;
    return DueloCreado(
      codigo: d['codigo'] as String,
      temaId: d['temaId'] as String,
      conBot: d['conBot'] as bool,
    );
  }

  /// Ranking global (o de un tema), que el backend lee de Valkey.
  Future<List<PuestoRanking>> ranking({String? temaId, int limite = 10}) async {
    const query = r'''
      query Ranking($temaId: String, $limite: Int) {
        ranking(temaId: $temaId, limite: $limite) { jugador puntos }
      }
    ''';
    final data = await _gql.request(query, variables: {'temaId': temaId, 'limite': limite});
    final lista = data['ranking'] as List<dynamic>;
    return [
      for (final p in lista.cast<Map<String, dynamic>>())
        PuestoRanking(jugador: p['jugador'] as String, puntos: p['puntos'] as int),
    ];
  }

  /// Envía una pregunta propia al banco del servidor (mutación).
  Future<void> publicarPregunta(Pregunta p) async {
    const query = r'''
      mutation Publicar($temaId: String!, $texto: String!, $opciones: [String!]!, $respuestaCorrecta: Int!) {
        crearPregunta(temaId: $temaId, texto: $texto, opciones: $opciones, respuestaCorrecta: $respuestaCorrecta) { id }
      }
    ''';
    await _gql.request(query, variables: {
      'temaId': p.temaId,
      'texto': p.texto,
      'opciones': p.opciones,
      'respuestaCorrecta': p.respuestaCorrecta,
    });
  }
}
