import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DeckModel extends Equatable {
  final String id;
  final String idUsuario;
  final String? idCategoria;
  final String nombre;
  final String? descripcion;
  final bool esPublico;
  final String? idioma;
  final DateTime fechaCreacion;
  final DateTime fechaActualizacion;
  // Stats locales (opcionales, calculadas)
  final int totalTarjetas;

  const DeckModel({
    required this.id,
    required this.idUsuario,
    this.idCategoria,
    required this.nombre,
    this.descripcion,
    this.esPublico = false,
    this.idioma,
    required this.fechaCreacion,
    required this.fechaActualizacion,
    this.totalTarjetas = 0,
  });

  factory DeckModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DeckModel(
      id:                  doc.id,
      idUsuario:           data['id_usuario']          ?? '',
      idCategoria:         data['id_categoria'],
      nombre:              data['nombre']               ?? '',
      descripcion:         data['descripcion'],
      esPublico:           data['es_publico']           ?? false,
      idioma:              data['idioma'],
      fechaCreacion:       (data['fecha_creacion'] as Timestamp?)?.toDate()       ?? DateTime.now(),
      fechaActualizacion:  (data['fecha_actualizacion'] as Timestamp?)?.toDate()  ?? DateTime.now(),
      totalTarjetas:       (data['total_tarjetas'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'id_usuario':          idUsuario,
    'id_categoria':        idCategoria,
    'nombre':              nombre,
    'descripcion':         descripcion,
    'es_publico':          esPublico,
    'idioma':              idioma,
    'fecha_creacion':      Timestamp.fromDate(fechaCreacion),
    'fecha_actualizacion': Timestamp.fromDate(fechaActualizacion),
    'total_tarjetas':      totalTarjetas,
  };

  DeckModel copyWith({
    String? idCategoria,
    String? nombre,
    String? descripcion,
    bool? esPublico,
    String? idioma,
    int? totalTarjetas,
  }) => DeckModel(
    id:                 id,
    idUsuario:          idUsuario,
    idCategoria:        idCategoria        ?? this.idCategoria,
    nombre:             nombre             ?? this.nombre,
    descripcion:        descripcion        ?? this.descripcion,
    esPublico:          esPublico          ?? this.esPublico,
    idioma:             idioma             ?? this.idioma,
    fechaCreacion:      fechaCreacion,
    fechaActualizacion: DateTime.now(),
    totalTarjetas:      totalTarjetas      ?? this.totalTarjetas,
  );

  @override
  List<Object?> get props => [id, idUsuario, nombre, esPublico];
}