import '../../features/temas/models/tema.dart';
import '../local/app_database.dart';

class TemasRepository {
  TemasRepository(this._db);

  final AppDatabase _db;

  Stream<List<Tema>> watchTemas() {
    return _db.watchTemas().map(
          (filas) => [
            for (final f in filas) Tema(id: f.id, nombre: f.nombre, icono: f.icono),
          ],
        );
  }
}
