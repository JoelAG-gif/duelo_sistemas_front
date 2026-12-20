
class Rutas {
  static const inicio = '/';
  static const historial = '/historial';

  static String practica(String temaId) => '/practica/$temaId';
  static String duelo(String codigo) => '/duelo/$codigo';
  static String preguntas(String temaId) => '/preguntas/$temaId';
}
