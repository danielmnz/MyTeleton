import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myteleton/models/usuario_model.dart';
import 'package:myteleton/core/services/usuario_service.dart';
import 'package:myteleton/ui/screens/about_screen.dart';
import 'package:myteleton/ui/screens/activity_screen.dart';
import 'package:myteleton/ui/screens/attendance_screen.dart';
import 'package:myteleton/ui/screens/crear_usuario_screen.dart';
import 'package:myteleton/ui/screens/profile_screen.dart';
import 'package:myteleton/ui/screens/programs_screen.dart';
import 'package:myteleton/ui/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _usuarioService = UsuarioService();
  UsuarioModel? _usuarioActual;
  bool _cargandoUsuario = true;

  @override
  void initState() {
    super.initState();
    _cargarUsuarioActual();
  }

  Future<void> _cargarUsuarioActual() async {
    final usuario = await _usuarioService.obtenerUsuarioActual();
    if (!mounted) return;
    setState(() {
      _usuarioActual = usuario;
      _cargandoUsuario = false;
    });
  }

  Future<void> _cerrarSesion() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final esJefeGestion = _usuarioActual?.esJefeDeGestion ?? false;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Row(
          children: [
            Image.asset(
              'assets/images/MyVolunteerLogo.png',
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            SizedBox(width: 10),
            Text(
              "MyVolunteer",
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
          ],
        ),
        toolbarHeight: 80, //tamaño de la barra
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bienvenid@ voluntari@ :)",
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Card(
                    elevation: 6,
                    color: Colors.orange,
                    clipBehavior: Clip.hardEdge,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/volu1.png',
                            width: 150,
                            height: 150,
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              "Perfil",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Card(
                    elevation: 6,
                    color: Colors.blue,
                    clipBehavior: Clip.hardEdge,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProgramsScreen(),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/equipo.jpg',
                            //width: 200,
                            //height: 150,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              "Programas",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Card(
                    elevation: 6,
                    color: Colors.green,
                    clipBehavior: Clip.hardEdge,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ActivityScreen(),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/volu3.png',
                            width: 150,
                            height: 150,
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              "Actividades",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Card(
                    elevation: 6,
                    color: Colors.purple,
                    clipBehavior: Clip.hardEdge,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AttendanceScreen(),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/volu4.png',
                            width: 150,
                            height: 150,
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              "Funcion pendiente",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/volu3.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Text(
                    _usuarioActual?.nombre ?? user?.email ?? "nombre_usuario",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Notificaciones"),
              onTap: () {
                //futura pantalla
              },
            ),

            Divider(indent: 15, endIndent: 15),

            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Configuración"),
              onTap: () {
                //futura pantalla
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                );
              },
            ),

            Divider(indent: 15, endIndent: 15),

            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("Acerca de"),
              onTap: () {
                //futura pantalla
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
            ),

            //solo para jefe de gestion
            if (!_cargandoUsuario && esJefeGestion) ...[
              Divider(indent: 15, endIndent: 15),
              ListTile(
                leading: const Icon(Icons.person_add_alt_1),
                title: const Text("Crear usuario"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CrearUsuarioScreen(),
                    ),
                  );
                },
              ),
            ],

            Divider(indent: 15, endIndent: 15),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Cerrar sesión"),
              onTap: _cerrarSesion,
            ),
          ],
        ),
      ),
    );
  }
}
