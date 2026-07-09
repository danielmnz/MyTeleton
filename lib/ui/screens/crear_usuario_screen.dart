import 'package:flutter/material.dart';
import 'package:myteleton/models/usuario_model.dart';
import 'package:myteleton/core/services/usuario_service.dart';
import 'package:myteleton/l10n/app_localizations.dart';

class CrearUsuarioScreen extends StatefulWidget {
  const CrearUsuarioScreen({super.key});

  @override
  State<CrearUsuarioScreen> createState() => _CrearUsuarioScreenState();
}

class _CrearUsuarioScreenState extends State<CrearUsuarioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usuarioService = UsuarioService();

  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _programaIdController = TextEditingController();

  RolUsuario _rolSeleccionado = RolUsuario.voluntario;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _telefonoController.dispose();
    _programaIdController.dispose();
    super.dispose();
  }

  Future<void> _crearUsuario() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await _usuarioService.crearUsuario(
        nombre: _nombreController.text,
        email: _emailController.text,
        password: _passwordController.text,
        rol: _rolSeleccionado,
        programaId: _programaIdController.text.trim().isEmpty
            ? null
            : _programaIdController.text.trim(),
        telefono: _telefonoController.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.createUserSuccessMessage(_nombreController.text)),
        ),
      );

      _formKey.currentState!.reset();
      _nombreController.clear();
      _emailController.clear();
      _passwordController.clear();
      _telefonoController.clear();
      _programaIdController.clear();
      setState(() {
        _rolSeleccionado = RolUsuario.voluntario;
      });
    } on Exception catch (e) {
      setState(() {
        _errorMessage = _traducirError(l10n, e.toString());
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String _traducirError(AppLocalizations l10n, String error) {
    if (error.contains('email-already-in-use')) {
      return l10n.errorEmailInUse;
    }
    if (error.contains('invalid-email')) {
      return l10n.errorInvalidEmailAuth;
    }
    if (error.contains('weak-password')) {
      return l10n.errorWeakPassword;
    }
    return l10n.errorCreateUserGeneric;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        title: Text(
          l10n.createUser,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nombreController,
                  decoration: InputDecoration(
                    labelText: l10n.fullNameLabel,
                    prefixIcon: const Icon(Icons.person_outline),
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.errorEnterFullName;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: l10n.emailLabel,
                    prefixIcon: const Icon(Icons.email_outlined),
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.errorEnterEmailField;
                    }
                    if (!value.contains('@')) {
                      return l10n.errorInvalidEmail;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: l10n.temporaryPasswordLabel,
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: const OutlineInputBorder(),
                    helperText: l10n.temporaryPasswordHelper,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.errorEnterPasswordField;
                    }
                    if (value.length < 6) {
                      return l10n.errorMinPassword;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _telefonoController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: l10n.phoneOptionalLabel,
                    prefixIcon: const Icon(Icons.phone_outlined),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                DropdownButtonFormField<RolUsuario>(
                  initialValue: _rolSeleccionado,
                  decoration: InputDecoration(
                    labelText: l10n.roleLabel,
                    prefixIcon: const Icon(Icons.badge_outlined),
                    border: const OutlineInputBorder(),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: RolUsuario.voluntario,
                      child: Text(l10n.roleVoluntario),
                    ),
                    DropdownMenuItem(
                      value: RolUsuario.coordinador,
                      child: Text(l10n.roleCoordinador),
                    ),
                    DropdownMenuItem(
                      value: RolUsuario.jefeGestion,
                      child: Text(l10n.roleJefeGestion),
                    ),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _rolSeleccionado = value;
                    });
                  },
                ),
                const SizedBox(height: 16),

                if (_rolSeleccionado != RolUsuario.jefeGestion)
                  TextFormField(
                    controller: _programaIdController,
                    decoration: InputDecoration(
                      labelText: l10n.programIdOptionalLabel,
                      prefixIcon: const Icon(Icons.groups_outlined),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                const SizedBox(height: 12),

                if (_errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _isLoading ? null : _crearUsuario,
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(l10n.createUser),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
