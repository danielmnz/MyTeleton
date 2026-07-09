import 'package:flutter/material.dart';
import 'package:myteleton/models/usuario_model.dart';
import 'package:myteleton/core/services/usuario_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _usuarioService = UsuarioService();

  UsuarioModel? _usuario;
  bool _isLoading = true;
  String? _errorMessage;
  bool _guardandoNombre = false;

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
      final usuario = await _usuarioService.obtenerUsuarioActual().timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw Exception('timeout');
        },
      );

      if (!mounted) return;

      setState(() {
        _usuario = usuario;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      final esTimeout = e.toString().contains('timeout');

      setState(() {
        _errorMessage = esTimeout
            ? 'La conexión está tardando más de lo normal. Verifica tu internet e intenta de nuevo.'
            : 'No se pudo cargar el perfil. Intenta de nuevo.';
        _isLoading = false;
      });
    }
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

  void _mostrarMensaje(String mensaje) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  Future<void> _guardarNombre(String nuevoNombre) async {
    final usuario = _usuario;
    if (usuario == null) return;

    setState(() {
      _guardandoNombre = true;
    });

    try {
      await _usuarioService
          .actualizarNombre(
            uid: usuario.uid,
            nombre: nuevoNombre,
          )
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

      _mostrarMensaje('Nombre actualizado correctamente.');
    } catch (e) {
      final esTimeout = e.toString().contains('timeout');

      _mostrarMensaje(
        esTimeout
            ? 'La conexión está tardando más de lo normal. Verifica tu internet e intenta de nuevo.'
            : 'No se pudo actualizar el nombre.',
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardandoNombre = false;
        });
      }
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
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/volu4.png',
              fit: BoxFit.cover,
            ),
          ],
        ),
        toolbarHeight: 80,
      ),
      body: RefreshIndicator(
        onRefresh: _cargarUsuario,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Cargando tu perfil...',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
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
          Center(
            child: Text('No se encontró tu perfil en la base de datos.'),
          ),
        ],
      );
    }

    final usuario = _usuario!;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/images/usuario_emty.png'),
          ),

          const SizedBox(height: 15),

          Text(
            usuario.nombre,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            usuario.email,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            _nombreRol(usuario.rol),
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 30),

          ListTile(
            leading: const Icon(Icons.badge, color: Colors.white),
            title: const Text(
              "Cambiar nombre de usuario",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            trailing: _guardandoNombre
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                  ),
            tileColor: Theme.of(context).colorScheme.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onTap: _guardandoNombre
                ? null
                : () {
                    _showEditDialog(
                      title: 'Cambiar nombre',
                      initialValue: usuario.nombre,
                      onSave: _guardarNombre,
                    );
                  },
          ),

          const SizedBox(height: 12),

          ListTile(
            leading: const Icon(Icons.photo, color: Colors.white),
            title: const Text(
              "Cambiar foto de perfil",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
            ),
            tileColor: Theme.of(context).colorScheme.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onTap: () {},
          ),

          const SizedBox(height: 12),

          ListTile(
            leading: const Icon(Icons.email, color: Colors.white),
            title: const Text(
              "Cambiar correo",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
            ),
            tileColor: Theme.of(context).colorScheme.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}