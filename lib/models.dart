import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// ─── CATEGORÍA ────────────────────────────────────────────────────────────────
class CategoriaModel extends Equatable {
  final String id;
  final String nombre;
  final String? descripcion;
  final String? idPadre;
  final String? icono;
  final int orden;

  const CategoriaModel({
    required this.id,
    required this.nombre,
    this.descripcion,
    this.idPadre,
    this.icono,
    this.orden = 0,
  });

  factory CategoriaModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CategoriaModel(
      id:          doc.id,
      nombre:      data['nombre']      ?? '',
      descripcion: data['descripcion'],
      idPadre:     data['id_padre'],
      icono:       data['icono'],
      orden:       (data['orden'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'nombre':      nombre,
    'descripcion': descripcion,
    'id_padre':    idPadre,
    'icono':       icono,
    'orden':       orden,
  };

  @override
  List<Object?> get props => [id, nombre, idPadre];
}

// ─── SESIÓN DE ESTUDIO ────────────────────────────────────────────────────────
enum ModoSesion { normal, examen, repaso }

class SesionEstudioModel extends Equatable {
  final String id;
  final String idUsuario;
  final String idMazo;
  final DateTime fechaInicio;
  final DateTime? fechaFin;
  final int totalTarjetas;
  final ModoSesion modo;

  const SesionEstudioModel({
    required this.id,
    required this.idUsuario,
    required this.idMazo,
    required this.fechaInicio,
    this.fechaFin,
    this.totalTarjetas = 0,
    this.modo = ModoSesion.normal,
  });

  factory SesionEstudioModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SesionEstudioModel(
      id:             doc.id,
      idUsuario:      data['id_usuario']     ?? '',
      idMazo:         data['id_mazo']        ?? '',
      fechaInicio:    (data['fecha_inicio'] as Timestamp?)?.toDate()  ?? DateTime.now(),
      fechaFin:       (data['fecha_fin']    as Timestamp?)?.toDate(),
      totalTarjetas:  (data['total_tarjetas'] as int?) ?? 0,
      modo:           _modoFromString(data['modo']),
    );
  }

  static ModoSesion _modoFromString(String? s) {
    switch (s) {
      case 'examen': return ModoSesion.examen;
      case 'repaso': return ModoSesion.repaso;
      default:       return ModoSesion.normal;
    }
  }

  Map<String, dynamic> toFirestore() => {
    'id_usuario':    idUsuario,
    'id_mazo':       idMazo,
    'fecha_inicio':  Timestamp.fromDate(fechaInicio),
    'fecha_fin':     fechaFin != null ? Timestamp.fromDate(fechaFin!) : null,
    'total_tarjetas':totalTarjetas,
    'modo':          modo.name,
  };

  Duration? get duracion => fechaFin != null ? fechaFin!.difference(fechaInicio) : null;

  @override
  List<Object?> get props => [id, idUsuario, idMazo, fechaInicio];
}

// ─── REVISIÓN DE TARJETA (historial inmutable) ───────────────────────────────
class RevisionTarjetaModel extends Equatable {
  final String id;
  final String idSesion;
  final String idFlashcard;
  final int calificacion;       // 1–5
  final int? tiempoRespuestaMs;
  final bool fueCorreecto;
  final DateTime revisadoEn;

  const RevisionTarjetaModel({
    required this.id,
    required this.idSesion,
    required this.idFlashcard,
    required this.calificacion,
    this.tiempoRespuestaMs,
    required this.fueCorreecto,
    required this.revisadoEn,
  });

  factory RevisionTarjetaModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RevisionTarjetaModel(
      id:                doc.id,
      idSesion:          data['id_sesion']            ?? '',
      idFlashcard:       data['id_flashcard']          ?? '',
      calificacion:      (data['calificacion']     as int?) ?? 1,
      tiempoRespuestaMs: data['tiempo_respuesta_ms'] as int?,
      fueCorreecto:      data['fue_correcto']          ?? false,
      revisadoEn:        (data['revisado_en'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'id_sesion':           idSesion,
    'id_flashcard':        idFlashcard,
    'calificacion':        calificacion,
    'tiempo_respuesta_ms': tiempoRespuestaMs,
    'fue_correcto':        fueCorreecto,
    'revisado_en':         Timestamp.fromDate(revisadoEn),
  };

  @override
  List<Object?> get props => [id, idSesion, idFlashcard, calificacion];
}

// ─── ETIQUETA ─────────────────────────────────────────────────────────────────
class EtiquetaModel extends Equatable {
  final String id;
  final String nombre;
  final String? colorHex;

  const EtiquetaModel({
    required this.id,
    required this.nombre,
    this.colorHex,
  });

  factory EtiquetaModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EtiquetaModel(
      id:       doc.id,
      nombre:   data['nombre']    ?? '',
      colorHex: data['color_hex'],
    );
  }

  Map<String, dynamic> toFirestore() => {
    'nombre':    nombre,
    'color_hex': colorHex,
  };

  @override
  List<Object?> get props => [id, nombre];
}