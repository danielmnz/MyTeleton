import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myteleton/models/usuario_model.dart';
import 'package:myteleton/core/services/usuario_service.dart';
import 'package:myteleton/l10n/app_localizations.dart';
import 'package:myteleton/ui/screens/about_screen.dart';
import 'package:myteleton/ui/screens/activity_screen.dart';
import 'package:myteleton/ui/screens/attendance_screen.dart';
import 'package:myteleton/ui/screens/crear_usuario_screen.dart';
import 'package:myteleton/ui/screens/profile_screen.dart';
import 'package:myteleton/ui/screens/programs_screen.dart';
import 'package:myteleton/ui/screens/settings_screen.dart';
import 'package:myteleton/ui/widgets/calendario_actividades.dart';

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
    final l10n = AppLocalizations.of(context)!;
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
              l10n.appTitle,
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
          ],
        ),
        toolbarHeight: 80,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.welcomeVolunteer,
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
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
                            width: 200,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              l10n.programs,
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
                              l10n.activities,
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
                              l10n.pendingFeature,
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

            const SizedBox(height: 20),

            if (user != null) CalendarioActividades(uid: user.uid),

            const SizedBox(height: 80),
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
                  InkWell(
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {
                      Navigator.pop(context); // cierra el drawer
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfileScreen(),
                        ),
                      );
                    },
                    child: Container(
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
                  ),

                  Text(
                    _usuarioActual?.nombre ??
                        user?.email ??
                        l10n.defaultUserName,
                    style: TextStyle(color: Colors.white, fontSize: 20),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.notifications),
              title: Text(l10n.notifications),
              onTap: () {
                //futura pantalla
              },
            ),

            Divider(indent: 15, endIndent: 15),

            ListTile(
              leading: const Icon(Icons.settings),
              title: Text(l10n.settings),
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
              title: Text(l10n.about),
              onTap: () {
                //futura pantalla
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
            ),

            if (!_cargandoUsuario && esJefeGestion) ...[
              Divider(indent: 15, endIndent: 15),
              ListTile(
                leading: const Icon(Icons.person_add_alt_1),
                title: Text(l10n.createUser),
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
              title: Text(l10n.logout),
              onTap: _cerrarSesion,
            ),
          ],
        ),
      ),
    );
  }
}
