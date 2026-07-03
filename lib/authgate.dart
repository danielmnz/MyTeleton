import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myteleton/ui/screens/home_screen.dart';
import 'package:myteleton/ui/screens/login_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Mientras Firebase verifica si hay sesión guardada
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Si el snapshot tiene datos -> hay un usuario logeado
        if (snapshot.hasData) {
          return const HomeScreen();
        }

        // No hay usuario -> mostrar login
        return const LoginScreen();
      },
    );
  }
}
