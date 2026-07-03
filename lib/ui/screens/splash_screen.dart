import 'package:flutter/material.dart';
import 'package:myteleton/authgate.dart';
import 'dart:async';
import 'package:myteleton/ui/screens/home_screen.dart'; //pubdev

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _startSplash();
  }

  Future<void> _startSplash() async {
    await Future.delayed(const Duration(seconds: 3));

    //cambio de pantalla
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AuthGate(),)
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/images/MyVolunteerLogo.png',
          width: 200,
          height: 200,
          fit: BoxFit.contain,
          color: colorScheme.primary,
        ),
      ),
    );
  }
}