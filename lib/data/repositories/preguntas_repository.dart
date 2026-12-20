import 'dart:convert';

import 'package:drift/drift.dart';

import '../../features/temas/models/pregunta.dart';
import '../local/app_database.dart';

/// CRUD de preguntas sobre Drift. Las pantallas no conocen Drift: solo

class PreguntasRepository {
  PreguntasRepository(this._db);

  final AppDatabase _db;

  Pregunta _aModelo(PreguntaRow f) {
    return Pregunta(
      id: f.id,
      temaId: f.temaId,
      texto: f.texto,
      opciones: (jsonDecode(f.opciones) as List<dynamic>).cast<String>(),
      respuestaCorrecta: f.respuestaCorrecta,
    );
  }

  Stream<List<Pregunta>> watchPorTema(String temaId) {
    return _db.watchPreguntasDeTema(temaId).map((filas) => filas.map(_aModelo).toList());
  }

  /// Hasta [cantidad] preguntas del tema, en orden aleatorio.
  Future<List<Pregunta>> aleatorias(String temaId, int cantidad) async {
    final filas = await _db.preguntasDeTema(temaId);
    final lista = filas.map(_aModelo).toList()..shuffle();
    return lista.take(cantidad).toList();
  }

  Future<void> crear({
    required String temaId,
    required String texto,
    required List<String> opciones,
    required int respuestaCorrecta,
  }) async {
    await _db.insertarPregunta(
      PreguntasCompanion.insert(
        temaId: temaId,
        texto: texto,
        opciones: jsonEncode(opciones),
        respuestaCorrecta: respuestaCorrecta,
      ),
    );
  }

  Future<void> actualizar(Pregunta p) async {
    final filas = await _db.preguntasDeTema(p.temaId);
    final actual = filas.firstWhere((f) => f.id == p.id);
    await _db.actualizarPregunta(
      actual.copyWith(
        texto: p.texto,
        opciones: jsonEncode(p.opciones),
        respuestaCorrecta: p.respuestaCorrecta,
      ),
    );
  }

  Future<void> eliminar(int id) async {
    await _db.borrarPregunta(id);
  }

  /// Guarda las preguntas descargadas del servidor que aún no existan aquí.
  /// Devuelve cuántas eran nuevas.
  Future<int> importarRemotas(String temaId, List<Pregunta> remotas) async {
    final existentes = await _db.preguntasDeTema(temaId);
    final remotosVistos = existentes.map((p) => p.remotoId).whereType<int>().toSet();
    final textosVistos = existentes.map((p) => p.texto).toSet();

    var nuevas = 0;
    for (final r in remotas) {
      if (remotosVistos.contains(r.id) || textosVistos.contains(r.texto)) continue;
      await _db.insertarPregunta(
        PreguntasCompanion.insert(
          temaId: temaId,
          texto: r.texto,
          opciones: jsonEncode(r.opciones),
          respuestaCorrecta: r.respuestaCorrecta,
          remotoId: Value(r.id),
        ),
      );
      nuevas++;
    }
    return nuevas;
  }
}
