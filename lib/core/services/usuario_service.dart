import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myteleton/models/usuario_model.dart';

class UsuarioService {
  final _db = FirebaseFirestore.instance;

  /// Obtiene el UsuarioModel (con su rol) del usuario actualmente logeado.
  /// Devuelve null si no hay sesión o si el documento aún no existe en Firestore.
  Future<UsuarioModel?> obtenerUsuarioActual() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;

    final doc = await _db.collection('usuarios').doc(user.uid).get();
    if (!doc.exists) return null;

    return UsuarioModel.fromFirestore(doc);
  }

  /// Crea un usuario nuevo (Auth + Firestore) SIN cerrar la sesión de quien
  /// lo está creando (normalmente el jefe de gestión).
  ///
  /// Truco: usamos una instancia secundaria de Firebase ("app temporal")
  /// solo para el alta. Como esa instancia tiene su propio FirebaseAuth,
  /// no toca la sesión principal de la app.
  Future<void> crearUsuario({
    required String nombre,
    required String email,
    required String password,
    required RolUsuario rol,
    String? programaId,
    String telefono = '',
  }) async {
    FirebaseApp? tempApp;

    try {
      tempApp = await Firebase.initializeApp(
        name: 'tempApp-${DateTime.now().millisecondsSinceEpoch}',
        options: Firebase.app().options,
      );

      final tempAuth = FirebaseAuth.instanceFor(app: tempApp);

      final credenciales = await tempAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final nuevoUid = credenciales.user!.uid;

      final nuevoUsuario = UsuarioModel(
        uid: nuevoUid,
        nombre: nombre.trim(),
        email: email.trim(),
        rol: rol,
        programaId: rol == RolUsuario.jefeGestion ? null : programaId,
        telefono: telefono.trim(),
        creadoEn: DateTime.now(),
      );

      // Guardamos el documento del usuario en la colección "usuarios"
      await _db.collection('usuarios').doc(nuevoUid).set(nuevoUsuario.toMap());

      // Cerramos sesión en la app temporal (no afecta la sesión principal)
      await tempAuth.signOut();
    } finally {
      // Muy importante: eliminar la app temporal para no dejarla colgada
      await tempApp?.delete();
    }
  }
}
