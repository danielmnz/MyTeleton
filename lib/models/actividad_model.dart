import 'package:cloud_firestore/cloud_firestore.dart';

enum EstadoActividad { activa, cancelada, finalizada }

extension EstadoActividadExtension on EstadoActividad {
  String get valor {
    switch (this) {
      case EstadoActividad.activa:
        return 'activa';
      case EstadoActividad.cancelada:
        return 'cancelada';
      case EstadoActividad.finalizada:
        return 'finalizada';
    }
  }

  static EstadoActividad desdeTexto(String texto) {
    switch (texto) {
      case 'cancelada':
        return EstadoActividad.cancelada;
      case 'finalizada':
        return EstadoActividad.finalizada;
      default:
        return EstadoActividad.activa;
    }
  }
}

class ActividadModel {
  String id;
  String idPrograma;
  String nombre;
  String descripcion;
  DateTime? fecha;
  String ubicacion;
  int cupoMaximo;
  int inscritosActuales;
  String creadoPor;
  EstadoActividad estado;

  ActividadModel({
    required this.id,
    required this.idPrograma,
    required this.nombre,
    this.descripcion = '',
    this.fecha,
    this.ubicacion = '',
    this.cupoMaximo = 0,
    this.inscritosActuales = 0,
    required this.creadoPor,
    this.estado = EstadoActividad.activa,
  });

  factory ActividadModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ActividadModel(
      id: doc.id,
      idPrograma: data['idPrograma'] ?? '',
      nombre: data['nombre'] ?? '',
      descripcion: data['descripcion'] ?? '',
      fecha: (data['fecha'] as Timestamp?)?.toDate(),
      ubicacion: data['ubicacion'] ?? '',
      cupoMaximo: data['cupoMaximo'] ?? 0,
      inscritosActuales: data['inscritosActuales'] ?? 0,
      creadoPor: data['creadoPor'] ?? '',
      estado: EstadoActividadExtension.desdeTexto(data['estado'] ?? 'activa'),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idPrograma': idPrograma,
      'nombre': nombre,
      'descripcion': descripcion,
      'fecha': fecha != null ? Timestamp.fromDate(fecha!) : null,
      'ubicacion': ubicacion,
      'cupoMaximo': cupoMaximo,
      'inscritosActuales': inscritosActuales,
      'creadoPor': creadoPor,
      'estado': estado.valor,
    };
  }

  bool get cupoDisponible => inscritosActuales < cupoMaximo;
  int get cuposDisponibles => cupoMaximo - inscritosActuales;

  ActividadModel copyWith({
    String? nombre,
    String? descripcion,
    DateTime? fecha,
    String? ubicacion,
    int? cupoMaximo,
    int? inscritosActuales,
    EstadoActividad? estado,
  }) {
    return ActividadModel(
      id: id,
      idPrograma: idPrograma,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      fecha: fecha ?? this.fecha,
      ubicacion: ubicacion ?? this.ubicacion,
      cupoMaximo: cupoMaximo ?? this.cupoMaximo,
      inscritosActuales: inscritosActuales ?? this.inscritosActuales,
      creadoPor: creadoPor,
      estado: estado ?? this.estado,
    );
  }
}
