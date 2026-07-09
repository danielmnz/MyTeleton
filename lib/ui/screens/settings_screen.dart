import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myteleton/models/usuario_model.dart';
import 'package:myteleton/core/services/usuario_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _usuarioService = UsuarioService();

  UsuarioModel? _usuario;
  bool _isLoading = true;
  String? _errorMessage;

  bool _notificationsEnabled = true;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    _cargarUsuario();
  }

  Future<void> _cargarUsuario() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final usuario = await _usuarioService.obtenerUsuarioActual();
      if (!mounted) return;
      setState(() {
        _usuario = usuario;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'No se pudo cargar tu información. Intenta de nuevo.';
        _isLoading = false;
      });
    }
  }

  void _mostrarMensaje(String mensaje) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  String _nombreRol(RolUsuario rol) {
    switch (rol) {
      case RolUsuario.jefeGestion:
        return 'Jefe de gestión';
      case RolUsuario.coordinador:
        return 'Coordinador';
      case RolUsuario.voluntario:
        return 'Voluntario';
    }
  }

  Future<void> _guardarNombre(String nuevoNombre) async {
    final usuario = _usuario;
    if (usuario == null) return;

    setState(() => _guardando = true);
    try {
      await _usuarioService
          .actualizarNombre(uid: usuario.uid, nombre: nuevoNombre)
          .timeout(
            const Duration(seconds: 15),
            onTimeout: () {
              throw Exception('timeout');
            },
          );
      if (!mounted) return;
      setState(() {
        _usuario = usuario.copyWith(nombre: nuevoNombre);
      });
      _mostrarMensaje('Nombre actualizado.');
    } catch (e) {
      final esTimeout = e.toString().contains('timeout');
      _mostrarMensaje(
        esTimeout
            ? 'La conexión está tardando más de lo normal. Verifica tu internet e intenta de nuevo.'
            : 'No se pudo actualizar el nombre.',
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  void _showEditDialog({
    required String title,
    required String initialValue,
    required Future<void> Function(String) onSave,
    TextInputType keyboardType = TextInputType.text,
  }) {
    final TextEditingController controller = TextEditingController(
      text: initialValue,
    );

    showDialog<String>(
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
                FocusScope.of(context).unfocus();
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                final String value = controller.text.trim();
                if (value.isEmpty) return;

                FocusScope.of(context).unfocus();
                Navigator.pop(context, value);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    ).then((value) {
      Future.delayed(const Duration(milliseconds: 300), () {
        controller.dispose();
      });

      if (value == null || value.isEmpty) return;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        onSave(value);
      });
    });
  }

  Future<void> _cerrarSesion() async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Seguro que quieres cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;
    if (!mounted) return;

    await FirebaseAuth.instance.signOut();

    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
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
      body: RefreshIndicator(onRefresh: _cargarUsuario, child: _buildBody()),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return ListView(
        children: [
          const SizedBox(height: 100),
          Center(
            child: Column(
              children: [
                Text(_errorMessage!),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _cargarUsuario,
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          ),
        ],
      );
    }

    if (_usuario == null) {
      return ListView(
        children: const [
          SizedBox(height: 100),
          Center(child: Text('No se encontró tu perfil en la base de datos.')),
        ],
      );
    }

    final usuario = _usuario!;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          "Configuración",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        _sectionTitle('Cuenta'),

        _settingsCard(
          children: [
            ListTile(
              leading: const Icon(Icons.badge),
              title: const Text('Nombre'),
              subtitle: Text(usuario.nombre),
              trailing: _guardando
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: _guardando
                  ? null
                  : () {
                      _showEditDialog(
                        title: 'Cambiar nombre',
                        initialValue: usuario.nombre,
                        onSave: _guardarNombre,
                      );
                    },
            ),
            _divider(),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Correo'),
              subtitle: Text(usuario.email),
            ),
            _divider(),
            ListTile(
              leading: const Icon(Icons.volunteer_activism),
              title: const Text('Rol'),
              subtitle: Text(_nombreRol(usuario.rol)),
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
                setState(() => _notificationsEnabled = value);
              },
            ),
          ],
        ),

        _sectionTitle('Aplicación'),

        _settingsCard(
          children: [
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Cerrar sesión',
                style: TextStyle(color: Colors.red),
              ),
              onTap: _cerrarSesion,
            ),
          ],
        ),
      ],
    );
  }
}
