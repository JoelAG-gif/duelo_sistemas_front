class Tema {
  final String id;
  final String nombre;

  /// Nombre del ícono (se guarda como texto en la base de datos).
  final String icono;

  const Tema({required this.id, required this.nombre, required this.icono});
}
