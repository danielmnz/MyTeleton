import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myteleton/models/actividad_model.dart';
import 'package:myteleton/models/inscripcion_model.dart';

class ActividadService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _actividades =>
      _db.collection('actividades');

  Stream<List<ActividadModel>> obtenerActividadesActivas() {
    return _actividades
        .where('estado', isEqualTo: 'activa')
        .orderBy('fecha')
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => ActividadModel.fromFirestore(doc))
              .toList(),
        );
  }

  Stream<InscripcionModel?> obtenerInscripcion(String actividadId, String uid) {
    return _actividades
        .doc(actividadId)
        .collection('inscripciones')
        .doc(uid)
        .snapshots()
        .map((doc) => doc.exists ? InscripcionModel.fromFirestore(doc) : null);
  }

  Future<void> inscribirse(String actividadId, String uid) async {
    final actividadRef = _actividades.doc(actividadId);
    final inscripcionRef = actividadRef.collection('inscripciones').doc(uid);

    await _db.runTransaction((tx) async {
      final actividadSnap = await tx.get(actividadRef);
      if (!actividadSnap.exists) {
        throw Exception('La actividad ya no existe.');
      }

      final data = actividadSnap.data() as Map<String, dynamic>;
      final cupoMaximo = (data['cupoMaximo'] ?? 0) as int;
      final inscritosActuales = (data['inscritosActuales'] ?? 0) as int;

      final inscripcionSnap = await tx.get(inscripcionRef);
      final estadoActual = inscripcionSnap.data()?['estado'];
      final yaInscrito = inscripcionSnap.exists && estadoActual != 'cancelado';

      if (yaInscrito) {
        return;
      }

      if (inscritosActuales >= cupoMaximo) {
        throw Exception('No hay cupo disponible para esta actividad.');
      }

      tx.set(inscripcionRef, {
        'idVoluntario': uid,
        'estado': 'inscrito',
        'fechaInscrito': FieldValue.serverTimestamp(),
        'fechaMarcado': null,
      });

      tx.update(actividadRef, {'inscritosActuales': FieldValue.increment(1)});
    });
  }

  Stream<List<ActividadModel>> obtenerActividadesInscrito(String uid) {
    return _db
        .collectionGroup('inscripciones')
        .where('idVoluntario', isEqualTo: uid)
        .snapshots()
        .asyncMap((snap) async {
          final actividades = <ActividadModel>[];

          for (final doc in snap.docs) {
            final estado = doc.data()['estado'];
            if (estado == 'cancelado') continue;

            // El padre de "inscripciones" es el documento de la actividad.
            final actividadRef = doc.reference.parent.parent;
            if (actividadRef == null) continue;

            final actividadSnap = await actividadRef.get();
            if (actividadSnap.exists) {
              actividades.add(ActividadModel.fromFirestore(actividadSnap));
            }
          }

          return actividades;
        });
  }

  Future<void> cancelarInscripcion(String actividadId, String uid) async {
    final actividadRef = _actividades.doc(actividadId);
    final inscripcionRef = actividadRef.collection('inscripciones').doc(uid);

    await _db.runTransaction((tx) async {
      final inscripcionSnap = await tx.get(inscripcionRef);
      if (!inscripcionSnap.exists) return;

      final estadoActual = inscripcionSnap.data()?['estado'];
      if (estadoActual == 'cancelado') return;

      tx.update(inscripcionRef, {
        'estado': 'cancelado',
        'fechaMarcado': FieldValue.serverTimestamp(),
      });

      tx.update(actividadRef, {'inscritosActuales': FieldValue.increment(-1)});
    });
  }

  Future<void> crearActividad(ActividadModel actividad) async {
    await _actividades.add(actividad.toMap());
  }

  /// Elimina una actividad y toda su subcolección de inscripciones.
  /// Firestore no borra subcolecciones automáticamente al eliminar el
  /// documento padre, así que hay que hacerlo a mano.
  Future<void> eliminarActividad(String actividadId) async {
    final actividadRef = _actividades.doc(actividadId);
    final inscripcionesRef = actividadRef.collection('inscripciones');

    // Borramos en tandas de 500 (límite de un batch de Firestore).
    const tamanoLote = 500;
    while (true) {
      final snap = await inscripcionesRef.limit(tamanoLote).get();
      if (snap.docs.isEmpty) break;

      final batch = _db.batch();
      for (final doc in snap.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();

      if (snap.docs.length < tamanoLote) break;
    }

    await actividadRef.delete();
  }
}
