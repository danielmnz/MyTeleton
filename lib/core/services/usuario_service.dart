import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myteleton/models/usuario_model.dart';

class UsuarioService {
  final _db = FirebaseFirestore.instance;

  Future<UsuarioModel?> obtenerUsuarioActual() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;

    final doc = await _db.collection('usuarios').doc(user.uid).get();
    if (!doc.exists) return null;

    return UsuarioModel.fromFirestore(doc);
  }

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

      await _db.collection('usuarios').doc(nuevoUid).set(nuevoUsuario.toMap());

      await tempAuth.signOut();
    } finally {
      await tempApp?.delete();
    }
  }

  Future<void> actualizarNombre({
    required String uid,
    required String nombre,
  }) async {
    await _db.collection('usuarios').doc(uid).update({'nombre': nombre});
  }

  // Future<void> actualizarEmail({
  //   required String uid,
  //   required String nuevoEmail,
  // }) async {
  //   final user = FirebaseAuth.instance.currentUser;
  //   if (user == null) {
  //     throw Exception('No hay una sesión activa.');
  //   }
  //
  //   await user.verifyBeforeUpdateEmail(nuevoEmail.trim());
  //   await _db.collection('usuarios').doc(uid).update({
  //     'email': nuevoEmail.trim(),
  //   });
  // }
}
