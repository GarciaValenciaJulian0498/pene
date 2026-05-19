import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel extends Equatable {
  final String id;
  final String nombre;
  final String email;
  final DateTime fechaRegistro;
  final String idioma;
  final bool activo;
  final Map<String, dynamic> configuracion;

  const UserModel({
    required this.id,
    required this.nombre,
    required this.email,
    required this.fechaRegistro,
    this.idioma = 'es',
    this.activo = true,
    this.configuracion = const {},
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id:            doc.id,
      nombre:        data['nombre']        ?? '',
      email:         data['email']         ?? '',
      fechaRegistro: (data['fecha_registro'] as Timestamp?)?.toDate() ?? DateTime.now(),
      idioma:        data['idioma']        ?? 'es',
      activo:        data['activo']        ?? true,
      configuracion: Map<String, dynamic>.from(data['configuracion'] ?? {}),
    );
  }

  Map<String, dynamic> toFirestore() => {
    'nombre':         nombre,
    'email':          email,
    'fecha_registro': Timestamp.fromDate(fechaRegistro),
    'idioma':         idioma,
    'activo':         activo,
    'configuracion':  configuracion,
  };

  UserModel copyWith({
    String? nombre,
    String? email,
    String? idioma,
    bool? activo,
    Map<String, dynamic>? configuracion,
  }) => UserModel(
    id:            id,
    nombre:        nombre        ?? this.nombre,
    email:         email         ?? this.email,
    fechaRegistro: fechaRegistro,
    idioma:        idioma        ?? this.idioma,
    activo:        activo        ?? this.activo,
    configuracion: configuracion ?? this.configuracion,
  );

  @override
  List<Object?> get props => [id, nombre, email, idioma, activo];
}