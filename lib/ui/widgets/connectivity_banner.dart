import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class ConnectivityBanner extends StatefulWidget {
  final Widget child;

  const ConnectivityBanner({super.key, required this.child});

  @override
  State<ConnectivityBanner> createState() => _ConnectivityBannerState();
}

class _ConnectivityBannerState extends State<ConnectivityBanner> {
  bool _sinConexion = false;
  late final StreamSubscription<List<ConnectivityResult>> _subscription;

  @override
  void initState() {
    super.initState();
    _verificarConexionInicial();

    // Escucha cambios de conexión mientras la app está abierta
    _subscription = Connectivity().onConnectivityChanged.listen(
      _actualizarEstado,
    );
  }

  Future<void> _verificarConexionInicial() async {
    final resultado = await Connectivity().checkConnectivity();
    _actualizarEstado(resultado);
  }

  void _actualizarEstado(List<ConnectivityResult> resultado) {
    // Si TODOS los resultados son "none", significa que no hay ningún
    // tipo de red disponible (ni wifi, ni datos móviles, ni ethernet).
    final sinConexion = resultado.every((r) => r == ConnectivityResult.none);

    if (mounted && sinConexion != _sinConexion) {
      setState(() {
        _sinConexion = sinConexion;
      });
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,

        // Banner "Sin conexión" flotando sobre todo lo demás
        if (_sinConexion)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Material(
              child: SafeArea(
                bottom: false,
                child: Container(
                  width: double.infinity,
                  color: Colors.red.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.wifi_off, color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Sin conexión a internet',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
