import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _name = 'nombre_voluntario';
  String _email = 'correo@teleton.cl';
  String _role = 'Voluntario permanente';

  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  final List<String> _roles = [
    'Coordinador',
    'Voluntario permanente',
    'Jefe de cuadrilla',
    'Voluntario campaña',
  ];

  void _showEditDialog({
    required String title,
    required String initialValue,
    required Function(String) onSave,
    TextInputType keyboardType = TextInputType.text,
  }) {
    final TextEditingController controller = TextEditingController(
      text: initialValue,
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                final String value = controller.text.trim();

                if (value.isEmpty) return;

                setState(() {
                  onSave(value);
                });

                Navigator.pop(context);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    ).then((_) {
      controller.dispose();
    });
  }

  void _showRoleOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: _roles.map((role) {
              return RadioListTile<String>(
                title: Text(role),
                value: role,
                groupValue: _role,
                onChanged: (value) {
                  if (value == null) return;

                  setState(() {
                    _role = value;
                  });

                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8, left: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _settingsCard({required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Column(children: children),
    );
  }

  Divider _divider() {
    return const Divider(height: 1, indent: 16, endIndent: 16);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [Image.asset('assets/images/volu4.png', fit: BoxFit.cover)],
        ),
        toolbarHeight: 80,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
              "Configuración",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

          _sectionTitle('Cuenta'),

          _settingsCard(
            children: [
              ListTile(
                leading: const Icon(Icons.badge),
                title: const Text('Nombre'),
                subtitle: Text(_name),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  _showEditDialog(
                    title: 'Cambiar nombre',
                    initialValue: _name,
                    onSave: (value) {
                      _name = value;
                    },
                  );
                },
              ),
              _divider(),
              ListTile(
                leading: const Icon(Icons.email),
                title: const Text('Correo'),
                subtitle: Text(_email),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  _showEditDialog(
                    title: 'Cambiar correo',
                    initialValue: _email,
                    keyboardType: TextInputType.emailAddress,
                    onSave: (value) {
                      _email = value;
                    },
                  );
                },
              ),
              _divider(),
              ListTile(
                leading: const Icon(Icons.volunteer_activism),
                title: const Text('Rol'),
                subtitle: Text(_role),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: _showRoleOptions,
              ),
            ],
          ),

          _sectionTitle('Preferencias'),

          _settingsCard(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.notifications),
                title: const Text('Notificaciones'),
                subtitle: Text(
                  _notificationsEnabled ? 'Activadas' : 'Desactivadas',
                ),
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
              ),
              _divider(),
              SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: const Text('Modo oscuro'),
                subtitle: Text(_darkModeEnabled ? 'Activado' : 'Desactivado'),
                value: _darkModeEnabled,
                onChanged: (value) {
                  setState(() {
                    _darkModeEnabled = value;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'El cambio de tema real se puede conectar después al ThemeMode de la app.',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),

          _sectionTitle('Aplicación'),

          _settingsCard(
            children: [
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('Acerca de la app'),
                subtitle: const Text('Voluntariado Teletón'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'Voluntariado Teletón',
                    applicationVersion: '1.0.0',
                    applicationLegalese: 'App de apoyo para voluntarios.',
                  );
                },
              ),
              _divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  'Cerrar sesión',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Función de cerrar sesión pendiente.'),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
