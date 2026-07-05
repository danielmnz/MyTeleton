import 'package:cloud_firestore/cloud_firestore.dart';

enum EstadoInscripcion { inscrito, asistio, noAsistio, cancelado }

extension EstadoInscripcionExtension on EstadoInscripcion {
  String get valor {
    switch (this) {
      case EstadoInscripcion.inscrito:
        return 'inscrito';
      case EstadoInscripcion.asistio:
        return 'asistio';
      case EstadoInscripcion.noAsistio:
        return 'noAsistio';
      case EstadoInscripcion.cancelado:
        return 'cancelado';
    }
  }

  static EstadoInscripcion desdeTexto(String texto) {
    switch (texto) {
      case 'asistio':
        return EstadoInscripcion.asistio;
      case 'noAsistio':
        return EstadoInscripcion.noAsistio;
      case 'cancelado':
        return EstadoInscripcion.cancelado;
      default:
        return EstadoInscripcion.inscrito;
    }
  }
}

class InscripcionModel {
  String idVoluntario;
  EstadoInscripcion estado;
  DateTime? fechaInscrito;
  DateTime? fechaMarcado;

  InscripcionModel({
    required this.idVoluntario,
    this.estado = EstadoInscripcion.inscrito,
    this.fechaInscrito,
    this.fechaMarcado,
  });

  factory InscripcionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return InscripcionModel(
      idVoluntario: doc.id,
      estado: EstadoInscripcionExtension.desdeTexto(
        data['estado'] ?? 'inscrito',
      ),
      fechaInscrito: (data['fechaInscrito'] as Timestamp?)?.toDate(),
      fechaMarcado: (data['fechaMarcado'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idVoluntario': idVoluntario,
      'estado': estado.valor,
      'fechaInscrito': fechaInscrito != null
          ? Timestamp.fromDate(fechaInscrito!)
          : FieldValue.serverTimestamp(),
      'fechaMarcado': fechaMarcado != null
          ? Timestamp.fromDate(fechaMarcado!)
          : null,
    };
  }

  InscripcionModel copyWith({
    EstadoInscripcion? estado,
    DateTime? fechaMarcado,
  }) {
    return InscripcionModel(
      idVoluntario: idVoluntario,
      estado: estado ?? this.estado,
      fechaInscrito: fechaInscrito,
      fechaMarcado: fechaMarcado ?? this.fechaMarcado,
    );
  }
}
