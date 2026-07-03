import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myteleton/ui/screens/about_screen.dart';
import 'package:myteleton/ui/screens/activity_screen.dart';
import 'package:myteleton/ui/screens/attendance_screen.dart';
import 'package:myteleton/ui/screens/profile_screen.dart';
import 'package:myteleton/ui/screens/programs_screen.dart';
import 'package:myteleton/ui/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String mensajesLeidos = '';

  Future<void> crearMensajePoc() async {
    await FirebaseFirestore.instance.collection('mensajes_poc').add({
      'texto': 'Hola desde MyTeleton',
      'creadoEn': FieldValue.serverTimestamp(),
    });
  }

  Future<void> leerMensajes() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('mensajes_poc')
          .get();

      String resultado = '';

      for (var doc in snapshot.docs) {
        resultado += '${doc['texto']}\n';
      }

      setState(() {
        mensajesLeidos = resultado;
      });
    } catch (e) {
      setState(() {
        mensajesLeidos = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                //fontStyle: FontStyle.italic,
              ),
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
                      }, //agregar funcionalidad despues
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/perfil.jpg',
                            //width: 200,
                            //height: 150,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              "Perfil",
                              style: TextStyle(
                                fontSize: 18,
                                //fontStyle: FontStyle.italic,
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
                      }, //agregar funcionalidad despues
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
                                //fontStyle: FontStyle.italic,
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
                      }, //agregar funcionalidad despues
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/volu3.png',
                            width: 150,
                            height: 150,
                            //fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              "Actividades",
                              style: TextStyle(
                                fontSize: 18,
                                //fontStyle: FontStyle.italic,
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
                      }, //agregar funcionalidad despues
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/volu4.png',
                            width: 150,
                            height: 150,
                            //fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Text(
                              "Funcion pendiente",
                              style: TextStyle(
                                fontSize: 18,
                                //fontStyle: FontStyle.italic,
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

            ElevatedButton(
              onPressed: crearMensajePoc,
              child: const Text("Crear mensaje"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: leerMensajes,
              child: const Text("Leer mensajes"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SingleChildScrollView(child: Text(mensajesLeidos)),
              ),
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
                        image: AssetImage(
                          'assets/images/volu3.png', //poner logo del voluntariado que pertence
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const Text(
                    "nombre_usuario",
                    style: TextStyle(color: Colors.white, fontSize: 20),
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
                  MaterialPageRoute(
                    builder: (context) => const AboutScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
