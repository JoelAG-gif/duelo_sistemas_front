import 'package:drift/drift.dart';

import '../local/app_database.dart';

/// Historial local de duelos jugados (persiste aunque se cierre la app).
class DuelosRepository {
  DuelosRepository(this._db);

  final AppDatabase _db;

  Stream<List<DueloRow>> watchHistorial() => _db.watchDuelos();

  Future<void> guardar({
    required String temaId,
    required int puntaje,
    required int total,
    String? rival,
  }) async {
    await _db.insertarDuelo(
      DuelosCompanion.insert(
        temaId: temaId,
        puntaje: puntaje,
        total: total,
        rival: Value(rival),
      ),
    );
  }

  Future<void> eliminar(int id) async {
    await _db.borrarDuelo(id);
  }

  Future<void> eliminarTodo() async {
    await _db.borrarTodosLosDuelos();
  }
}
