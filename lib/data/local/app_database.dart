import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'seed/preguntas_seed.dart';

part 'app_database.g.dart';

@DataClassName('TemaRow')
class Temas extends Table {
  TextColumn get id => text()();
  TextColumn get nombre => text()();
  TextColumn get icono => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PreguntaRow')
class Preguntas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get temaId => text().references(Temas, #id)();
  TextColumn get texto => text()();

  /// Lista de opciones guardada como JSON.
  TextColumn get opciones => text()();
  IntColumn get respuestaCorrecta => integer()();

  /// Id de la pregunta en el backend (si se descargó de allí).
  IntColumn get remotoId => integer().nullable()();
}

@DataClassName('DueloRow')
class Duelos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get temaId => text()();
  IntColumn get puntaje => integer()();
  IntColumn get total => integer()();
  DateTimeColumn get fecha => dateTime().withDefault(currentDateAndTime)();

  TextColumn get rival => text().nullable()();
}

@DriftDatabase(tables: [Temas, Preguntas, Duelos])
class AppDatabase extends _$AppDatabase {
    AppDatabase() : super(driftDatabase(
          name: 'duelo_sistemas',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _sembrar();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(duelos, duelos.rival);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  Future<void> _sembrar() async {
    await batch((b) {
      b.insertAll(temas, [
        for (final t in temasSeed)
          TemasCompanion.insert(id: t.id, nombre: t.nombre, icono: t.icono),
      ]);
      b.insertAll(preguntas, [
        for (final p in preguntasSeed)
          PreguntasCompanion.insert(
            temaId: p.temaId,
            texto: p.texto,
            opciones: jsonEncode(p.opciones),
            respuestaCorrecta: p.respuestaCorrecta,
          ),
      ]);
    });
  }

  // Temas

  Stream<List<TemaRow>> watchTemas() => select(temas).watch();

  // Preguntas

  Future<List<PreguntaRow>> preguntasDeTema(String temaId) {
    return (select(preguntas)..where((p) => p.temaId.equals(temaId))).get();
  }

  Stream<List<PreguntaRow>> watchPreguntasDeTema(String temaId) {
    return (select(preguntas)
          ..where((p) => p.temaId.equals(temaId))
          ..orderBy([(p) => OrderingTerm.asc(p.id)]))
        .watch();
  }

  Future<int> insertarPregunta(PreguntasCompanion pregunta) {
    return into(preguntas).insert(pregunta);
  }

  Future<bool> actualizarPregunta(PreguntaRow pregunta) {
    return update(preguntas).replace(pregunta);
  }

  Future<int> borrarPregunta(int id) {
    return (delete(preguntas)..where((p) => p.id.equals(id))).go();
  }

  // Duelos

  Stream<List<DueloRow>> watchDuelos() {
    return (select(duelos)..orderBy([(d) => OrderingTerm.desc(d.fecha)])).watch();
  }

  Future<int> insertarDuelo(DuelosCompanion duelo) => into(duelos).insert(duelo);

  Future<int> borrarDuelo(int id) {
    return (delete(duelos)..where((d) => d.id.equals(id))).go();
  }

  Future<int> borrarTodosLosDuelos() => delete(duelos).go();
}
