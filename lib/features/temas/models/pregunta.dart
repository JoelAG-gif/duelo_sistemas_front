class Pregunta {
  final int id;
  final String temaId;
  final String texto;
  final List<String> opciones;
  final int respuestaCorrecta; // índice dentro de opciones

  const Pregunta({
    required this.id,
    required this.temaId,
    required this.texto,
    required this.opciones,
    required this.respuestaCorrecta,
  });
}
