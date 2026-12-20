/// Modelos de lo que envía el Channel `duelo:CODIGO` del backend.

class JugadorEstado {
  const JugadorEstado({
    required this.nombre,
    required this.listo,
    required this.puntaje,
    required this.respondio,
    required this.bot,
  });

  final String nombre;
  final bool listo;
  final int puntaje;
  final bool respondio;
  final bool bot;

  factory JugadorEstado.fromJson(Map<String, dynamic> json) {
    return JugadorEstado(
      nombre: json['nombre'] as String,
      listo: json['listo'] as bool,
      puntaje: (json['puntaje'] as num).toInt(),
      respondio: json['respondio'] as bool,
      bot: json['bot'] as bool,
    );
  }
}

class PreguntaOnline {
  const PreguntaOnline({required this.id, required this.texto, required this.opciones});

  final int id;
  final String texto;
  final List<String> opciones;

  factory PreguntaOnline.fromJson(Map<String, dynamic> json) {
    return PreguntaOnline(
      id: (json['id'] as num).toInt(),
      texto: json['texto'] as String,
      opciones: (json['opciones'] as List<dynamic>).cast<String>(),
    );
  }
}

/// Fases: esperando, en_curso, entre_preguntas, terminado.
class EstadoDuelo {
  const EstadoDuelo({
    required this.codigo,
    required this.temaId,
    required this.fase,
    required this.indice,
    required this.total,
    required this.jugadores,
    required this.pregunta,
    required this.ganador,
  });

  final String codigo;
  final String temaId;
  final String fase;
  final int indice;
  final int total;
  final List<JugadorEstado> jugadores;
  final PreguntaOnline? pregunta;
  final String? ganador;

  factory EstadoDuelo.fromJson(Map<String, dynamic> json) {
    final pregunta = json['pregunta'];
    return EstadoDuelo(
      codigo: json['codigo'] as String,
      temaId: json['tema_id'] as String,
      fase: json['fase'] as String,
      indice: (json['indice'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      jugadores: [
        for (final j in (json['jugadores'] as List<dynamic>))
          JugadorEstado.fromJson(Map<String, dynamic>.from(j as Map)),
      ],
      pregunta: pregunta is Map
          ? PreguntaOnline.fromJson(Map<String, dynamic>.from(pregunta))
          : null,
      ganador: json['ganador'] as String?,
    );
  }

  JugadorEstado? jugador(String nombre) {
    for (final j in jugadores) {
      if (j.nombre == nombre) return j;
    }
    return null;
  }
}

/// Evento "resultado_pregunta": llega cuando se cierra cada pregunta.
class ResultadoPregunta {
  const ResultadoPregunta({
    required this.indice,
    required this.correcta,
    required this.respuestas,
    required this.puntajes,
  });

  final int indice;
  final int correcta;
  final Map<String, int?> respuestas;
  final Map<String, int> puntajes;

  factory ResultadoPregunta.fromJson(Map<String, dynamic> json) {
    return ResultadoPregunta(
      indice: (json['indice'] as num).toInt(),
      correcta: (json['correcta'] as num).toInt(),
      respuestas: (json['respuestas'] as Map).map(
        (k, v) => MapEntry(k as String, (v as num?)?.toInt()),
      ),
      puntajes: (json['puntajes'] as Map).map(
        (k, v) => MapEntry(k as String, (v as num).toInt()),
      ),
    );
  }
}
