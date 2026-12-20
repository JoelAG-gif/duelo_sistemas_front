// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TemasTable extends Temas with TableInfo<$TemasTable, TemaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
      'icono', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, nombre, icono];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'temas';
  @override
  VerificationContext validateIntegrity(Insertable<TemaRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
          _iconoMeta, icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta));
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemaRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      icono: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icono'])!,
    );
  }

  @override
  $TemasTable createAlias(String alias) {
    return $TemasTable(attachedDatabase, alias);
  }
}

class TemaRow extends DataClass implements Insertable<TemaRow> {
  final String id;
  final String nombre;
  final String icono;
  const TemaRow({required this.id, required this.nombre, required this.icono});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nombre'] = Variable<String>(nombre);
    map['icono'] = Variable<String>(icono);
    return map;
  }

  TemasCompanion toCompanion(bool nullToAbsent) {
    return TemasCompanion(
      id: Value(id),
      nombre: Value(nombre),
      icono: Value(icono),
    );
  }

  factory TemaRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemaRow(
      id: serializer.fromJson<String>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      icono: serializer.fromJson<String>(json['icono']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nombre': serializer.toJson<String>(nombre),
      'icono': serializer.toJson<String>(icono),
    };
  }

  TemaRow copyWith({String? id, String? nombre, String? icono}) => TemaRow(
        id: id ?? this.id,
        nombre: nombre ?? this.nombre,
        icono: icono ?? this.icono,
      );
  TemaRow copyWithCompanion(TemasCompanion data) {
    return TemaRow(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      icono: data.icono.present ? data.icono.value : this.icono,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemaRow(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre, icono);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemaRow &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.icono == this.icono);
}

class TemasCompanion extends UpdateCompanion<TemaRow> {
  final Value<String> id;
  final Value<String> nombre;
  final Value<String> icono;
  final Value<int> rowid;
  const TemasCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.icono = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemasCompanion.insert({
    required String id,
    required String nombre,
    required String icono,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        nombre = Value(nombre),
        icono = Value(icono);
  static Insertable<TemaRow> custom({
    Expression<String>? id,
    Expression<String>? nombre,
    Expression<String>? icono,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (icono != null) 'icono': icono,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemasCompanion copyWith(
      {Value<String>? id,
      Value<String>? nombre,
      Value<String>? icono,
      Value<int>? rowid}) {
    return TemasCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      icono: icono ?? this.icono,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemasCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PreguntasTable extends Preguntas
    with TableInfo<$PreguntasTable, PreguntaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PreguntasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _temaIdMeta = const VerificationMeta('temaId');
  @override
  late final GeneratedColumn<String> temaId = GeneratedColumn<String>(
      'tema_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _textoMeta = const VerificationMeta('texto');
  @override
  late final GeneratedColumn<String> texto = GeneratedColumn<String>(
      'texto', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _opcionesMeta =
      const VerificationMeta('opciones');
  @override
  late final GeneratedColumn<String> opciones = GeneratedColumn<String>(
      'opciones', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _respuestaCorrectaMeta =
      const VerificationMeta('respuestaCorrecta');
  @override
  late final GeneratedColumn<int> respuestaCorrecta = GeneratedColumn<int>(
      'respuesta_correcta', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _remotoIdMeta =
      const VerificationMeta('remotoId');
  @override
  late final GeneratedColumn<int> remotoId = GeneratedColumn<int>(
      'remoto_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, temaId, texto, opciones, respuestaCorrecta, remotoId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'preguntas';
  @override
  VerificationContext validateIntegrity(Insertable<PreguntaRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tema_id')) {
      context.handle(_temaIdMeta,
          temaId.isAcceptableOrUnknown(data['tema_id']!, _temaIdMeta));
    } else if (isInserting) {
      context.missing(_temaIdMeta);
    }
    if (data.containsKey('texto')) {
      context.handle(
          _textoMeta, texto.isAcceptableOrUnknown(data['texto']!, _textoMeta));
    } else if (isInserting) {
      context.missing(_textoMeta);
    }
    if (data.containsKey('opciones')) {
      context.handle(_opcionesMeta,
          opciones.isAcceptableOrUnknown(data['opciones']!, _opcionesMeta));
    } else if (isInserting) {
      context.missing(_opcionesMeta);
    }
    if (data.containsKey('respuesta_correcta')) {
      context.handle(
          _respuestaCorrectaMeta,
          respuestaCorrecta.isAcceptableOrUnknown(
              data['respuesta_correcta']!, _respuestaCorrectaMeta));
    } else if (isInserting) {
      context.missing(_respuestaCorrectaMeta);
    }
    if (data.containsKey('remoto_id')) {
      context.handle(_remotoIdMeta,
          remotoId.isAcceptableOrUnknown(data['remoto_id']!, _remotoIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PreguntaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PreguntaRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      temaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tema_id'])!,
      texto: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}texto'])!,
      opciones: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}opciones'])!,
      respuestaCorrecta: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}respuesta_correcta'])!,
      remotoId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}remoto_id']),
    );
  }

  @override
  $PreguntasTable createAlias(String alias) {
    return $PreguntasTable(attachedDatabase, alias);
  }
}

class PreguntaRow extends DataClass implements Insertable<PreguntaRow> {
  final int id;
  final String temaId;
  final String texto;

  /// Lista de opciones guardada como JSON.
  final String opciones;
  final int respuestaCorrecta;

  /// Id de la pregunta en el backend (si se descargó de allí).
  final int? remotoId;
  const PreguntaRow(
      {required this.id,
      required this.temaId,
      required this.texto,
      required this.opciones,
      required this.respuestaCorrecta,
      this.remotoId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tema_id'] = Variable<String>(temaId);
    map['texto'] = Variable<String>(texto);
    map['opciones'] = Variable<String>(opciones);
    map['respuesta_correcta'] = Variable<int>(respuestaCorrecta);
    if (!nullToAbsent || remotoId != null) {
      map['remoto_id'] = Variable<int>(remotoId);
    }
    return map;
  }

  PreguntasCompanion toCompanion(bool nullToAbsent) {
    return PreguntasCompanion(
      id: Value(id),
      temaId: Value(temaId),
      texto: Value(texto),
      opciones: Value(opciones),
      respuestaCorrecta: Value(respuestaCorrecta),
      remotoId: remotoId == null && nullToAbsent
          ? const Value.absent()
          : Value(remotoId),
    );
  }

  factory PreguntaRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PreguntaRow(
      id: serializer.fromJson<int>(json['id']),
      temaId: serializer.fromJson<String>(json['temaId']),
      texto: serializer.fromJson<String>(json['texto']),
      opciones: serializer.fromJson<String>(json['opciones']),
      respuestaCorrecta: serializer.fromJson<int>(json['respuestaCorrecta']),
      remotoId: serializer.fromJson<int?>(json['remotoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'temaId': serializer.toJson<String>(temaId),
      'texto': serializer.toJson<String>(texto),
      'opciones': serializer.toJson<String>(opciones),
      'respuestaCorrecta': serializer.toJson<int>(respuestaCorrecta),
      'remotoId': serializer.toJson<int?>(remotoId),
    };
  }

  PreguntaRow copyWith(
          {int? id,
          String? temaId,
          String? texto,
          String? opciones,
          int? respuestaCorrecta,
          Value<int?> remotoId = const Value.absent()}) =>
      PreguntaRow(
        id: id ?? this.id,
        temaId: temaId ?? this.temaId,
        texto: texto ?? this.texto,
        opciones: opciones ?? this.opciones,
        respuestaCorrecta: respuestaCorrecta ?? this.respuestaCorrecta,
        remotoId: remotoId.present ? remotoId.value : this.remotoId,
      );
  PreguntaRow copyWithCompanion(PreguntasCompanion data) {
    return PreguntaRow(
      id: data.id.present ? data.id.value : this.id,
      temaId: data.temaId.present ? data.temaId.value : this.temaId,
      texto: data.texto.present ? data.texto.value : this.texto,
      opciones: data.opciones.present ? data.opciones.value : this.opciones,
      respuestaCorrecta: data.respuestaCorrecta.present
          ? data.respuestaCorrecta.value
          : this.respuestaCorrecta,
      remotoId: data.remotoId.present ? data.remotoId.value : this.remotoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PreguntaRow(')
          ..write('id: $id, ')
          ..write('temaId: $temaId, ')
          ..write('texto: $texto, ')
          ..write('opciones: $opciones, ')
          ..write('respuestaCorrecta: $respuestaCorrecta, ')
          ..write('remotoId: $remotoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, temaId, texto, opciones, respuestaCorrecta, remotoId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PreguntaRow &&
          other.id == this.id &&
          other.temaId == this.temaId &&
          other.texto == this.texto &&
          other.opciones == this.opciones &&
          other.respuestaCorrecta == this.respuestaCorrecta &&
          other.remotoId == this.remotoId);
}

class PreguntasCompanion extends UpdateCompanion<PreguntaRow> {
  final Value<int> id;
  final Value<String> temaId;
  final Value<String> texto;
  final Value<String> opciones;
  final Value<int> respuestaCorrecta;
  final Value<int?> remotoId;
  const PreguntasCompanion({
    this.id = const Value.absent(),
    this.temaId = const Value.absent(),
    this.texto = const Value.absent(),
    this.opciones = const Value.absent(),
    this.respuestaCorrecta = const Value.absent(),
    this.remotoId = const Value.absent(),
  });
  PreguntasCompanion.insert({
    this.id = const Value.absent(),
    required String temaId,
    required String texto,
    required String opciones,
    required int respuestaCorrecta,
    this.remotoId = const Value.absent(),
  })  : temaId = Value(temaId),
        texto = Value(texto),
        opciones = Value(opciones),
        respuestaCorrecta = Value(respuestaCorrecta);
  static Insertable<PreguntaRow> custom({
    Expression<int>? id,
    Expression<String>? temaId,
    Expression<String>? texto,
    Expression<String>? opciones,
    Expression<int>? respuestaCorrecta,
    Expression<int>? remotoId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (temaId != null) 'tema_id': temaId,
      if (texto != null) 'texto': texto,
      if (opciones != null) 'opciones': opciones,
      if (respuestaCorrecta != null) 'respuesta_correcta': respuestaCorrecta,
      if (remotoId != null) 'remoto_id': remotoId,
    });
  }

  PreguntasCompanion copyWith(
      {Value<int>? id,
      Value<String>? temaId,
      Value<String>? texto,
      Value<String>? opciones,
      Value<int>? respuestaCorrecta,
      Value<int?>? remotoId}) {
    return PreguntasCompanion(
      id: id ?? this.id,
      temaId: temaId ?? this.temaId,
      texto: texto ?? this.texto,
      opciones: opciones ?? this.opciones,
      respuestaCorrecta: respuestaCorrecta ?? this.respuestaCorrecta,
      remotoId: remotoId ?? this.remotoId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (temaId.present) {
      map['tema_id'] = Variable<String>(temaId.value);
    }
    if (texto.present) {
      map['texto'] = Variable<String>(texto.value);
    }
    if (opciones.present) {
      map['opciones'] = Variable<String>(opciones.value);
    }
    if (respuestaCorrecta.present) {
      map['respuesta_correcta'] = Variable<int>(respuestaCorrecta.value);
    }
    if (remotoId.present) {
      map['remoto_id'] = Variable<int>(remotoId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PreguntasCompanion(')
          ..write('id: $id, ')
          ..write('temaId: $temaId, ')
          ..write('texto: $texto, ')
          ..write('opciones: $opciones, ')
          ..write('respuestaCorrecta: $respuestaCorrecta, ')
          ..write('remotoId: $remotoId')
          ..write(')'))
        .toString();
  }
}

class $DuelosTable extends Duelos with TableInfo<$DuelosTable, DueloRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DuelosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _temaIdMeta = const VerificationMeta('temaId');
  @override
  late final GeneratedColumn<String> temaId = GeneratedColumn<String>(
      'tema_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _puntajeMeta =
      const VerificationMeta('puntaje');
  @override
  late final GeneratedColumn<int> puntaje = GeneratedColumn<int>(
      'puntaje', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<int> total = GeneratedColumn<int>(
      'total', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
      'fecha', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _rivalMeta = const VerificationMeta('rival');
  @override
  late final GeneratedColumn<String> rival = GeneratedColumn<String>(
      'rival', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, temaId, puntaje, total, fecha, rival];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'duelos';
  @override
  VerificationContext validateIntegrity(Insertable<DueloRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tema_id')) {
      context.handle(_temaIdMeta,
          temaId.isAcceptableOrUnknown(data['tema_id']!, _temaIdMeta));
    } else if (isInserting) {
      context.missing(_temaIdMeta);
    }
    if (data.containsKey('puntaje')) {
      context.handle(_puntajeMeta,
          puntaje.isAcceptableOrUnknown(data['puntaje']!, _puntajeMeta));
    } else if (isInserting) {
      context.missing(_puntajeMeta);
    }
    if (data.containsKey('total')) {
      context.handle(
          _totalMeta, total.isAcceptableOrUnknown(data['total']!, _totalMeta));
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
          _fechaMeta, fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta));
    }
    if (data.containsKey('rival')) {
      context.handle(
          _rivalMeta, rival.isAcceptableOrUnknown(data['rival']!, _rivalMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DueloRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DueloRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      temaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tema_id'])!,
      puntaje: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}puntaje'])!,
      total: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total'])!,
      fecha: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}fecha'])!,
      rival: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rival']),
    );
  }

  @override
  $DuelosTable createAlias(String alias) {
    return $DuelosTable(attachedDatabase, alias);
  }
}

class DueloRow extends DataClass implements Insertable<DueloRow> {
  final int id;
  final String temaId;
  final int puntaje;
  final int total;
  final DateTime fecha;

  /// Agregada en la versión 2 del esquema (MIGRACIÓN): contra quién se jugó.
  final String? rival;
  const DueloRow(
      {required this.id,
      required this.temaId,
      required this.puntaje,
      required this.total,
      required this.fecha,
      this.rival});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tema_id'] = Variable<String>(temaId);
    map['puntaje'] = Variable<int>(puntaje);
    map['total'] = Variable<int>(total);
    map['fecha'] = Variable<DateTime>(fecha);
    if (!nullToAbsent || rival != null) {
      map['rival'] = Variable<String>(rival);
    }
    return map;
  }

  DuelosCompanion toCompanion(bool nullToAbsent) {
    return DuelosCompanion(
      id: Value(id),
      temaId: Value(temaId),
      puntaje: Value(puntaje),
      total: Value(total),
      fecha: Value(fecha),
      rival:
          rival == null && nullToAbsent ? const Value.absent() : Value(rival),
    );
  }

  factory DueloRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DueloRow(
      id: serializer.fromJson<int>(json['id']),
      temaId: serializer.fromJson<String>(json['temaId']),
      puntaje: serializer.fromJson<int>(json['puntaje']),
      total: serializer.fromJson<int>(json['total']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      rival: serializer.fromJson<String?>(json['rival']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'temaId': serializer.toJson<String>(temaId),
      'puntaje': serializer.toJson<int>(puntaje),
      'total': serializer.toJson<int>(total),
      'fecha': serializer.toJson<DateTime>(fecha),
      'rival': serializer.toJson<String?>(rival),
    };
  }

  DueloRow copyWith(
          {int? id,
          String? temaId,
          int? puntaje,
          int? total,
          DateTime? fecha,
          Value<String?> rival = const Value.absent()}) =>
      DueloRow(
        id: id ?? this.id,
        temaId: temaId ?? this.temaId,
        puntaje: puntaje ?? this.puntaje,
        total: total ?? this.total,
        fecha: fecha ?? this.fecha,
        rival: rival.present ? rival.value : this.rival,
      );
  DueloRow copyWithCompanion(DuelosCompanion data) {
    return DueloRow(
      id: data.id.present ? data.id.value : this.id,
      temaId: data.temaId.present ? data.temaId.value : this.temaId,
      puntaje: data.puntaje.present ? data.puntaje.value : this.puntaje,
      total: data.total.present ? data.total.value : this.total,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      rival: data.rival.present ? data.rival.value : this.rival,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DueloRow(')
          ..write('id: $id, ')
          ..write('temaId: $temaId, ')
          ..write('puntaje: $puntaje, ')
          ..write('total: $total, ')
          ..write('fecha: $fecha, ')
          ..write('rival: $rival')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, temaId, puntaje, total, fecha, rival);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DueloRow &&
          other.id == this.id &&
          other.temaId == this.temaId &&
          other.puntaje == this.puntaje &&
          other.total == this.total &&
          other.fecha == this.fecha &&
          other.rival == this.rival);
}

class DuelosCompanion extends UpdateCompanion<DueloRow> {
  final Value<int> id;
  final Value<String> temaId;
  final Value<int> puntaje;
  final Value<int> total;
  final Value<DateTime> fecha;
  final Value<String?> rival;
  const DuelosCompanion({
    this.id = const Value.absent(),
    this.temaId = const Value.absent(),
    this.puntaje = const Value.absent(),
    this.total = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rival = const Value.absent(),
  });
  DuelosCompanion.insert({
    this.id = const Value.absent(),
    required String temaId,
    required int puntaje,
    required int total,
    this.fecha = const Value.absent(),
    this.rival = const Value.absent(),
  })  : temaId = Value(temaId),
        puntaje = Value(puntaje),
        total = Value(total);
  static Insertable<DueloRow> custom({
    Expression<int>? id,
    Expression<String>? temaId,
    Expression<int>? puntaje,
    Expression<int>? total,
    Expression<DateTime>? fecha,
    Expression<String>? rival,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (temaId != null) 'tema_id': temaId,
      if (puntaje != null) 'puntaje': puntaje,
      if (total != null) 'total': total,
      if (fecha != null) 'fecha': fecha,
      if (rival != null) 'rival': rival,
    });
  }

  DuelosCompanion copyWith(
      {Value<int>? id,
      Value<String>? temaId,
      Value<int>? puntaje,
      Value<int>? total,
      Value<DateTime>? fecha,
      Value<String?>? rival}) {
    return DuelosCompanion(
      id: id ?? this.id,
      temaId: temaId ?? this.temaId,
      puntaje: puntaje ?? this.puntaje,
      total: total ?? this.total,
      fecha: fecha ?? this.fecha,
      rival: rival ?? this.rival,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (temaId.present) {
      map['tema_id'] = Variable<String>(temaId.value);
    }
    if (puntaje.present) {
      map['puntaje'] = Variable<int>(puntaje.value);
    }
    if (total.present) {
      map['total'] = Variable<int>(total.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (rival.present) {
      map['rival'] = Variable<String>(rival.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DuelosCompanion(')
          ..write('id: $id, ')
          ..write('temaId: $temaId, ')
          ..write('puntaje: $puntaje, ')
          ..write('total: $total, ')
          ..write('fecha: $fecha, ')
          ..write('rival: $rival')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TemasTable temas = $TemasTable(this);
  late final $PreguntasTable preguntas = $PreguntasTable(this);
  late final $DuelosTable duelos = $DuelosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [temas, preguntas, duelos];
}

typedef $$TemasTableCreateCompanionBuilder = TemasCompanion Function({
  required String id,
  required String nombre,
  required String icono,
  Value<int> rowid,
});
typedef $$TemasTableUpdateCompanionBuilder = TemasCompanion Function({
  Value<String> id,
  Value<String> nombre,
  Value<String> icono,
  Value<int> rowid,
});

class $$TemasTableFilterComposer extends Composer<_$AppDatabase, $TemasTable> {
  $$TemasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icono => $composableBuilder(
      column: $table.icono, builder: (column) => ColumnFilters(column));
}

class $$TemasTableOrderingComposer
    extends Composer<_$AppDatabase, $TemasTable> {
  $$TemasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icono => $composableBuilder(
      column: $table.icono, builder: (column) => ColumnOrderings(column));
}

class $$TemasTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemasTable> {
  $$TemasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);
}

class $$TemasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TemasTable,
    TemaRow,
    $$TemasTableFilterComposer,
    $$TemasTableOrderingComposer,
    $$TemasTableAnnotationComposer,
    $$TemasTableCreateCompanionBuilder,
    $$TemasTableUpdateCompanionBuilder,
    (TemaRow, BaseReferences<_$AppDatabase, $TemasTable, TemaRow>),
    TemaRow,
    PrefetchHooks Function()> {
  $$TemasTableTableManager(_$AppDatabase db, $TemasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<String> icono = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TemasCompanion(
            id: id,
            nombre: nombre,
            icono: icono,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String nombre,
            required String icono,
            Value<int> rowid = const Value.absent(),
          }) =>
              TemasCompanion.insert(
            id: id,
            nombre: nombre,
            icono: icono,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TemasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TemasTable,
    TemaRow,
    $$TemasTableFilterComposer,
    $$TemasTableOrderingComposer,
    $$TemasTableAnnotationComposer,
    $$TemasTableCreateCompanionBuilder,
    $$TemasTableUpdateCompanionBuilder,
    (TemaRow, BaseReferences<_$AppDatabase, $TemasTable, TemaRow>),
    TemaRow,
    PrefetchHooks Function()>;
typedef $$PreguntasTableCreateCompanionBuilder = PreguntasCompanion Function({
  Value<int> id,
  required String temaId,
  required String texto,
  required String opciones,
  required int respuestaCorrecta,
  Value<int?> remotoId,
});
typedef $$PreguntasTableUpdateCompanionBuilder = PreguntasCompanion Function({
  Value<int> id,
  Value<String> temaId,
  Value<String> texto,
  Value<String> opciones,
  Value<int> respuestaCorrecta,
  Value<int?> remotoId,
});

class $$PreguntasTableFilterComposer
    extends Composer<_$AppDatabase, $PreguntasTable> {
  $$PreguntasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get temaId => $composableBuilder(
      column: $table.temaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get texto => $composableBuilder(
      column: $table.texto, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get opciones => $composableBuilder(
      column: $table.opciones, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get respuestaCorrecta => $composableBuilder(
      column: $table.respuestaCorrecta,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get remotoId => $composableBuilder(
      column: $table.remotoId, builder: (column) => ColumnFilters(column));
}

class $$PreguntasTableOrderingComposer
    extends Composer<_$AppDatabase, $PreguntasTable> {
  $$PreguntasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get temaId => $composableBuilder(
      column: $table.temaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get texto => $composableBuilder(
      column: $table.texto, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get opciones => $composableBuilder(
      column: $table.opciones, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get respuestaCorrecta => $composableBuilder(
      column: $table.respuestaCorrecta,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get remotoId => $composableBuilder(
      column: $table.remotoId, builder: (column) => ColumnOrderings(column));
}

class $$PreguntasTableAnnotationComposer
    extends Composer<_$AppDatabase, $PreguntasTable> {
  $$PreguntasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get temaId =>
      $composableBuilder(column: $table.temaId, builder: (column) => column);

  GeneratedColumn<String> get texto =>
      $composableBuilder(column: $table.texto, builder: (column) => column);

  GeneratedColumn<String> get opciones =>
      $composableBuilder(column: $table.opciones, builder: (column) => column);

  GeneratedColumn<int> get respuestaCorrecta => $composableBuilder(
      column: $table.respuestaCorrecta, builder: (column) => column);

  GeneratedColumn<int> get remotoId =>
      $composableBuilder(column: $table.remotoId, builder: (column) => column);
}

class $$PreguntasTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PreguntasTable,
    PreguntaRow,
    $$PreguntasTableFilterComposer,
    $$PreguntasTableOrderingComposer,
    $$PreguntasTableAnnotationComposer,
    $$PreguntasTableCreateCompanionBuilder,
    $$PreguntasTableUpdateCompanionBuilder,
    (PreguntaRow, BaseReferences<_$AppDatabase, $PreguntasTable, PreguntaRow>),
    PreguntaRow,
    PrefetchHooks Function()> {
  $$PreguntasTableTableManager(_$AppDatabase db, $PreguntasTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PreguntasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PreguntasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PreguntasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> temaId = const Value.absent(),
            Value<String> texto = const Value.absent(),
            Value<String> opciones = const Value.absent(),
            Value<int> respuestaCorrecta = const Value.absent(),
            Value<int?> remotoId = const Value.absent(),
          }) =>
              PreguntasCompanion(
            id: id,
            temaId: temaId,
            texto: texto,
            opciones: opciones,
            respuestaCorrecta: respuestaCorrecta,
            remotoId: remotoId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String temaId,
            required String texto,
            required String opciones,
            required int respuestaCorrecta,
            Value<int?> remotoId = const Value.absent(),
          }) =>
              PreguntasCompanion.insert(
            id: id,
            temaId: temaId,
            texto: texto,
            opciones: opciones,
            respuestaCorrecta: respuestaCorrecta,
            remotoId: remotoId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PreguntasTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PreguntasTable,
    PreguntaRow,
    $$PreguntasTableFilterComposer,
    $$PreguntasTableOrderingComposer,
    $$PreguntasTableAnnotationComposer,
    $$PreguntasTableCreateCompanionBuilder,
    $$PreguntasTableUpdateCompanionBuilder,
    (PreguntaRow, BaseReferences<_$AppDatabase, $PreguntasTable, PreguntaRow>),
    PreguntaRow,
    PrefetchHooks Function()>;
typedef $$DuelosTableCreateCompanionBuilder = DuelosCompanion Function({
  Value<int> id,
  required String temaId,
  required int puntaje,
  required int total,
  Value<DateTime> fecha,
  Value<String?> rival,
});
typedef $$DuelosTableUpdateCompanionBuilder = DuelosCompanion Function({
  Value<int> id,
  Value<String> temaId,
  Value<int> puntaje,
  Value<int> total,
  Value<DateTime> fecha,
  Value<String?> rival,
});

class $$DuelosTableFilterComposer
    extends Composer<_$AppDatabase, $DuelosTable> {
  $$DuelosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get temaId => $composableBuilder(
      column: $table.temaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get puntaje => $composableBuilder(
      column: $table.puntaje, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get total => $composableBuilder(
      column: $table.total, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rival => $composableBuilder(
      column: $table.rival, builder: (column) => ColumnFilters(column));
}

class $$DuelosTableOrderingComposer
    extends Composer<_$AppDatabase, $DuelosTable> {
  $$DuelosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get temaId => $composableBuilder(
      column: $table.temaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get puntaje => $composableBuilder(
      column: $table.puntaje, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get total => $composableBuilder(
      column: $table.total, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
      column: $table.fecha, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rival => $composableBuilder(
      column: $table.rival, builder: (column) => ColumnOrderings(column));
}

class $$DuelosTableAnnotationComposer
    extends Composer<_$AppDatabase, $DuelosTable> {
  $$DuelosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get temaId =>
      $composableBuilder(column: $table.temaId, builder: (column) => column);

  GeneratedColumn<int> get puntaje =>
      $composableBuilder(column: $table.puntaje, builder: (column) => column);

  GeneratedColumn<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get rival =>
      $composableBuilder(column: $table.rival, builder: (column) => column);
}

class $$DuelosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DuelosTable,
    DueloRow,
    $$DuelosTableFilterComposer,
    $$DuelosTableOrderingComposer,
    $$DuelosTableAnnotationComposer,
    $$DuelosTableCreateCompanionBuilder,
    $$DuelosTableUpdateCompanionBuilder,
    (DueloRow, BaseReferences<_$AppDatabase, $DuelosTable, DueloRow>),
    DueloRow,
    PrefetchHooks Function()> {
  $$DuelosTableTableManager(_$AppDatabase db, $DuelosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DuelosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DuelosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DuelosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> temaId = const Value.absent(),
            Value<int> puntaje = const Value.absent(),
            Value<int> total = const Value.absent(),
            Value<DateTime> fecha = const Value.absent(),
            Value<String?> rival = const Value.absent(),
          }) =>
              DuelosCompanion(
            id: id,
            temaId: temaId,
            puntaje: puntaje,
            total: total,
            fecha: fecha,
            rival: rival,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String temaId,
            required int puntaje,
            required int total,
            Value<DateTime> fecha = const Value.absent(),
            Value<String?> rival = const Value.absent(),
          }) =>
              DuelosCompanion.insert(
            id: id,
            temaId: temaId,
            puntaje: puntaje,
            total: total,
            fecha: fecha,
            rival: rival,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DuelosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DuelosTable,
    DueloRow,
    $$DuelosTableFilterComposer,
    $$DuelosTableOrderingComposer,
    $$DuelosTableAnnotationComposer,
    $$DuelosTableCreateCompanionBuilder,
    $$DuelosTableUpdateCompanionBuilder,
    (DueloRow, BaseReferences<_$AppDatabase, $DuelosTable, DueloRow>),
    DueloRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TemasTableTableManager get temas =>
      $$TemasTableTableManager(_db, _db.temas);
  $$PreguntasTableTableManager get preguntas =>
      $$PreguntasTableTableManager(_db, _db.preguntas);
  $$DuelosTableTableManager get duelos =>
      $$DuelosTableTableManager(_db, _db.duelos);
}
