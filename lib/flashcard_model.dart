import 'package:equatable/equatable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

enum FlashcardTipo { basica, cloze, imagen, opcionMultiple }

class FlashcardModel extends Equatable {
  final String id;
  final String idMazo;
  final String frente;
  final String reverso;
  final String? pista;
  final String? imagenFrenteUrl;
  final String? imagenReversoUrl;
  final FlashcardTipo tipo;
  final bool activa;
  final DateTime fechaCreacion;

  const FlashcardModel({
    required this.id,
    required this.idMazo,
    required this.frente,
    required this.reverso,
    this.pista,
    this.imagenFrenteUrl,
    this.imagenReversoUrl,
    this.tipo = FlashcardTipo.basica,
    this.activa = true,
    required this.fechaCreacion,
  });

  factory FlashcardModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FlashcardModel(
      id:                doc.id,
      idMazo:            data['id_mazo']              ?? '',
      frente:            data['frente']               ?? '',
      reverso:           data['reverso']              ?? '',
      pista:             data['pista'],
      imagenFrenteUrl:   data['imagen_frente_url'],
      imagenReversoUrl:  data['imagen_reverso_url'],
      tipo:              _tipoFromString(data['tipo']),
      activa:            data['activa']               ?? true,
      fechaCreacion:     (data['fecha_creacion'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  static FlashcardTipo _tipoFromString(String? s) {
    switch (s) {
      case 'cloze':           return FlashcardTipo.cloze;
      case 'imagen':          return FlashcardTipo.imagen;
      case 'opcion_multiple': return FlashcardTipo.opcionMultiple;
      default:                return FlashcardTipo.basica;
    }
  }

  String get tipoString {
    switch (tipo) {
      case FlashcardTipo.cloze:          return 'cloze';
      case FlashcardTipo.imagen:         return 'imagen';
      case FlashcardTipo.opcionMultiple: return 'opcion_multiple';
      default:                           return 'basica';
    }
  }

  Map<String, dynamic> toFirestore() => {
    'id_mazo':           idMazo,
    'frente':            frente,
    'reverso':           reverso,
    'pista':             pista,
    'imagen_frente_url': imagenFrenteUrl,
    'imagen_reverso_url':imagenReversoUrl,
    'tipo':              tipoString,
    'activa':            activa,
    'fecha_creacion':    Timestamp.fromDate(fechaCreacion),
  };

  FlashcardModel copyWith({
    String? frente,
    String? reverso,
    String? pista,
    String? imagenFrenteUrl,
    String? imagenReversoUrl,
    FlashcardTipo? tipo,
    bool? activa,
  }) => FlashcardModel(
    id:               id,
    idMazo:           idMazo,
    frente:           frente            ?? this.frente,
    reverso:          reverso           ?? this.reverso,
    pista:            pista             ?? this.pista,
    imagenFrenteUrl:  imagenFrenteUrl   ?? this.imagenFrenteUrl,
    imagenReversoUrl: imagenReversoUrl  ?? this.imagenReversoUrl,
    tipo:             tipo              ?? this.tipo,
    activa:           activa            ?? this.activa,
    fechaCreacion:    fechaCreacion,
  );

  @override
  List<Object?> get props => [id, idMazo, frente, reverso, activa];
}