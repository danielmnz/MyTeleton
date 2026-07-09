import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myteleton/models/usuario_model.dart';
import 'package:myteleton/core/services/usuario_service.dart';
import 'package:myteleton/core/locale_controller.dart';
import 'package:myteleton/l10n/app_localizations.dart';
import 'package:myteleton/ui/screens/profile_screen.dart';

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
        _errorMessage = AppLocalizations.of(context)!.errorLoadProfile;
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

  String _nombreRol(AppLocalizations l10n, RolUsuario rol) {
    switch (rol) {
      case RolUsuario.jefeGestion:
        return l10n.roleJefeGestion;
      case RolUsuario.coordinador:
        return l10n.roleCoordinador;
      case RolUsuario.voluntario:
        return l10n.roleVoluntario;
    }
  }

  Future<void> _guardarNombre(String nuevoNombre) async {
    final usuario = _usuario;
    if (usuario == null) return;

    final l10n = AppLocalizations.of(context)!;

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
      _mostrarMensaje(l10n.nameUpdatedMessage);
    } catch (e) {
      final esTimeout = e.toString().contains('timeout');
      _mostrarMensaje(
        esTimeout ? l10n.connectionSlowMessage : l10n.errorUpdateNameMessage,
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
    final l10n = AppLocalizations.of(context)!;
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
              child: Text(l10n.cancelButton),
            ),
            ElevatedButton(
              onPressed: () {
                final String value = controller.text.trim();
                if (value.isEmpty) return;

                FocusScope.of(context).unfocus();
                Navigator.pop(context, value);
              },
              child: Text(l10n.saveButton),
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
    final l10n = AppLocalizations.of(context)!;
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logoutConfirmTitle),
        content: Text(l10n.logoutConfirmContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.logoutConfirmTitle),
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

  // ---- Selector de idioma ----

  String _nombreIdioma(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      default:
        return 'Español';
    }
  }

  void _mostrarSelectorIdioma() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ValueListenableBuilder<Locale>(
          valueListenable: localeController,
          builder: (context, localeActual, _) {
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      l10n.selectLanguageTitle,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  RadioListTile<Locale>(
                    title: const Text('Español'),
                    value: const Locale('es'),
                    // ignore: deprecated_member_use
                    groupValue: localeActual,
                    // ignore: deprecated_member_use
                    onChanged: (nuevoLocale) {
                      if (nuevoLocale == null) return;
                      localeController.cambiarIdioma(nuevoLocale);
                      Navigator.pop(context);
                    },
                  ),
                  RadioListTile<Locale>(
                    title: const Text('English'),
                    value: const Locale('en'),
                    // ignore: deprecated_member_use
                    groupValue: localeActual,
                    // ignore: deprecated_member_use
                    onChanged: (nuevoLocale) {
                      if (nuevoLocale == null) return;
                      localeController.cambiarIdioma(nuevoLocale);
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        );
      },
    );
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
    final l10n = AppLocalizations.of(context)!;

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
                  child: Text(l10n.retryButton),
                ),
              ],
            ),
          ),
        ],
      );
    }

    if (_usuario == null) {
      return ListView(
        children: [
          const SizedBox(height: 100),
          Center(child: Text(l10n.profileNotFound)),
        ],
      );
    }

    final usuario = _usuario!;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          l10n.settings,
          style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        _sectionTitle(l10n.accountSection),

        _settingsCard(
          children: [
            ListTile(
              leading: const Icon(Icons.badge),
              title: Text("Perfil"),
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
                     Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfileScreen(),
                        ),
                      );
                    },
            ),
            _divider(),
            /*ListTile(
              leading: const Icon(Icons.email),
              title: Text(l10n.emailLabel),
              subtitle: Text(usuario.email),
            ),
            _divider(),
            */
            ListTile(
              leading: const Icon(Icons.volunteer_activism),
              title: Text(l10n.roleLabel),
              subtitle: Text(_nombreRol(l10n, usuario.rol)),
            ),
          ],
        ),

        _sectionTitle(l10n.preferencesSection),

        _settingsCard(
          children: [
            SwitchListTile(
              secondary: const Icon(Icons.notifications),
              title: Text(l10n.notifications),
              subtitle: Text(
                _notificationsEnabled
                    ? l10n.notificationsEnabledLabel
                    : l10n.notificationsDisabledLabel,
              ),
              value: _notificationsEnabled,
              onChanged: (value) {
                setState(() => _notificationsEnabled = value);
              },
            ),
            _divider(),
            ValueListenableBuilder<Locale>(
              valueListenable: localeController,
              builder: (context, localeActual, _) {
                return ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(l10n.languageLabel),
                  subtitle: Text(_nombreIdioma(localeActual)),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _mostrarSelectorIdioma,
                );
              },
            ),
          ],
        ),

        _sectionTitle(l10n.appSection),

        _settingsCard(
          children: [
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: Text(
                l10n.logout,
                style: const TextStyle(color: Colors.red),
              ),
              onTap: _cerrarSesion,
            ),
          ],
        ),
      ],
    );
  }
}
