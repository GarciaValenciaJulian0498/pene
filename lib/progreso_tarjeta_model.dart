import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Estado SM-2 mutable por usuario/tarjeta.
/// Campos clave del algoritmo SuperMemo 2:
///   - factorFacilidad (EF): arranca en 2.5, mínimo 1.3
///   - intervaloDias:  días hasta la próxima revisión
///   - repeticiones:   racha de respuestas correctas consecutivas
class ProgresoTarjetaModel extends Equatable {
  final String id;
  final String idUsuario;
  final String idFlashcard;
  final int nivelDominio;           // 0=nueva | 1-4=aprendiendo | 5=dominada
  final double factorFacilidad;     // EF, default 2.5
  final int intervaloDias;          // días hasta próxima revisión
  final int repeticiones;           // respuestas correctas consecutivas
  final DateTime? fechaUltimaRevision;
  final DateTime fechaProximaRevision;

  const ProgresoTarjetaModel({
    required this.id,
    required this.idUsuario,
    required this.idFlashcard,
    this.nivelDominio = 0,
    this.factorFacilidad = 2.5,
    this.intervaloDias = 1,
    this.repeticiones = 0,
    this.fechaUltimaRevision,
    required this.fechaProximaRevision,
  });

  factory ProgresoTarjetaModel.nuevo({
    required String id,
    required String idUsuario,
    required String idFlashcard,
  }) => ProgresoTarjetaModel(
    id:                   id,
    idUsuario:            idUsuario,
    idFlashcard:          idFlashcard,
    fechaProximaRevision: DateTime.now(),
  );

  factory ProgresoTarjetaModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ProgresoTarjetaModel(
      id:                   doc.id,
      idUsuario:            data['id_usuario']               ?? '',
      idFlashcard:          data['id_flashcard']             ?? '',
      nivelDominio:         (data['nivel_dominio']   as int?) ?? 0,
      factorFacilidad:      (data['factor_facilidad'] as num?)?.toDouble() ?? 2.5,
      intervaloDias:        (data['intervalo_dias']   as int?) ?? 1,
      repeticiones:         (data['repeticiones']     as int?) ?? 0,
      fechaUltimaRevision:  (data['fecha_ultima_revision']  as Timestamp?)?.toDate(),
      fechaProximaRevision: (data['fecha_proxima_revision'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'id_usuario':             idUsuario,
    'id_flashcard':           idFlashcard,
    'nivel_dominio':          nivelDominio,
    'factor_facilidad':       factorFacilidad,
    'intervalo_dias':         intervaloDias,
    'repeticiones':           repeticiones,
    'fecha_ultima_revision':  fechaUltimaRevision  != null ? Timestamp.fromDate(fechaUltimaRevision!) : null,
    'fecha_proxima_revision': Timestamp.fromDate(fechaProximaRevision),
  };

  /// Aplica el algoritmo SM-2 y devuelve el progreso actualizado.
  /// [calificacion] entre 1 (pésimo) y 5 (perfecto).
  ProgresoTarjetaModel aplicarSM2(int calificacion) {
    assert(calificacion >= 1 && calificacion <= 5);

    double nuevoEF = factorFacilidad + (0.1 - (5 - calificacion) * (0.08 + (5 - calificacion) * 0.02));
    if (nuevoEF < 1.3) nuevoEF = 1.3;

    int nuevasRepeticiones;
    int nuevoIntervalo;

    if (calificacion < 3) {
      // Respuesta incorrecta: reiniciar
      nuevasRepeticiones = 0;
      nuevoIntervalo     = 1;
    } else {
      nuevasRepeticiones = repeticiones + 1;
      if (repeticiones == 0) {
        nuevoIntervalo = 1;
      } else if (repeticiones == 1) {
        nuevoIntervalo = 6;
      } else {
        nuevoIntervalo = (intervaloDias * nuevoEF).round();
      }
    }

    final ahora              = DateTime.now();
    final proximaRevision    = ahora.add(Duration(days: nuevoIntervalo));
    final nuevoNivelDominio  = _calcularNivel(nuevasRepeticiones);

    return copyWith(
      nivelDominio:          nuevoNivelDominio,
      factorFacilidad:       nuevoEF,
      intervaloDias:         nuevoIntervalo,
      repeticiones:          nuevasRepeticiones,
      fechaUltimaRevision:   ahora,
      fechaProximaRevision:  proximaRevision,
    );
  }

  static int _calcularNivel(int repeticiones) {
    if (repeticiones == 0) return 0;
    if (repeticiones <= 2) return 1;
    if (repeticiones <= 4) return 2;
    if (repeticiones <= 6) return 3;
    if (repeticiones <= 9) return 4;
    return 5;
  }

  bool get estaDominada       => nivelDominio == 5;
  bool get necesitaRevision   => DateTime.now().isAfter(fechaProximaRevision) || DateTime.now().isAtSameMomentAs(fechaProximaRevision);

  ProgresoTarjetaModel copyWith({
    int? nivelDominio,
    double? factorFacilidad,
    int? intervaloDias,
    int? repeticiones,
    DateTime? fechaUltimaRevision,
    DateTime? fechaProximaRevision,
  }) => ProgresoTarjetaModel(
    id:                   id,
    idUsuario:            idUsuario,
    idFlashcard:          idFlashcard,
    nivelDominio:         nivelDominio         ?? this.nivelDominio,
    factorFacilidad:      factorFacilidad      ?? this.factorFacilidad,
    intervaloDias:        intervaloDias        ?? this.intervaloDias,
    repeticiones:         repeticiones         ?? this.repeticiones,
    fechaUltimaRevision:  fechaUltimaRevision  ?? this.fechaUltimaRevision,
    fechaProximaRevision: fechaProximaRevision ?? this.fechaProximaRevision,
  );

  @override
  List<Object?> get props => [id, idUsuario, idFlashcard, nivelDominio, repeticiones];
}