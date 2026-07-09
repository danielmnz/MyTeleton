import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myteleton/models/actividad_model.dart';
import 'package:myteleton/models/inscripcion_model.dart';
import 'package:myteleton/models/usuario_model.dart';
import 'package:myteleton/core/services/actividad_service.dart';
import 'package:myteleton/core/services/usuario_service.dart';
import 'package:myteleton/l10n/app_localizations.dart';
import 'package:myteleton/ui/screens/crear_actividad_screen.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  final _actividadService = ActividadService();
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

  String _formatearFecha(DateTime? fecha) {
    final l10n = AppLocalizations.of(context)!;
    if (fecha == null) return l10n.noDateLabel;
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    final hora = fecha.hour.toString().padLeft(2, '0');
    final minuto = fecha.minute.toString().padLeft(2, '0');
    return '$dia/$mes/${fecha.year} - $hora:$minuto';
  }

  void _mostrarMensaje(String mensaje) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  Future<void> _inscribirse(String actividadId, String uid) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await _actividadService.inscribirse(actividadId, uid);
      _mostrarMensaje(l10n.enrolledSuccessMessage);
    } catch (e) {
      _mostrarMensaje(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  Future<void> _cancelarInscripcion(String actividadId, String uid) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await _actividadService.cancelarInscripcion(actividadId, uid);
      _mostrarMensaje(l10n.enrollmentCancelledMessage);
    } catch (e) {
      _mostrarMensaje(l10n.errorCancelEnrollment);
    }
  }

  Future<void> _confirmarEliminar(String actividadId, String nombre) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteActivityTitle),
        content: Text(l10n.deleteActivityContent(nombre)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.deleteButton),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      await _actividadService.eliminarActividad(actividadId);
      _mostrarMensaje(l10n.activityDeletedMessage);
    } catch (e) {
      _mostrarMensaje(l10n.errorDeleteActivity);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final esJefeGestion = _usuarioActual?.esJefeDeGestion ?? false;

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [Image.asset('assets/images/volu4.png', fit: BoxFit.cover)],
        ),
        toolbarHeight: 80,
      ),
      floatingActionButton: (!_cargandoUsuario && esJefeGestion)
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CrearActividadScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: Text(l10n.newActivityButton),
            )
          : null,
      body: StreamBuilder<List<ActividadModel>>(
        stream: _actividadService.obtenerActividadesActivas(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(l10n.errorOccurred(snapshot.error.toString())),
            );
          }

          final actividades = snapshot.data ?? [];

          if (actividades.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.noActivitiesAvailable,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: actividades.length,
            itemBuilder: (context, index) {
              final actividad = actividades[index];
              return _ActividadCard(
                actividad: actividad,
                uid: uid,
                actividadService: _actividadService,
                formatearFecha: _formatearFecha,
                esJefeGestion: esJefeGestion,
                onInscribirse: uid == null
                    ? null
                    : () => _inscribirse(actividad.id, uid),
                onCancelar: uid == null
                    ? null
                    : () => _cancelarInscripcion(actividad.id, uid),
                onEliminar: () =>
                    _confirmarEliminar(actividad.id, actividad.nombre),
              );
            },
          );
        },
      ),
    );
  }
}

class _ActividadCard extends StatelessWidget {
  final ActividadModel actividad;
  final String? uid;
  final ActividadService actividadService;
  final String Function(DateTime?) formatearFecha;
  final bool esJefeGestion;
  final VoidCallback? onInscribirse;
  final VoidCallback? onCancelar;
  final VoidCallback? onEliminar;

  const _ActividadCard({
    required this.actividad,
    required this.uid,
    required this.actividadService,
    required this.formatearFecha,
    required this.esJefeGestion,
    required this.onInscribirse,
    required this.onCancelar,
    required this.onEliminar,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    actividad.nombre,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (esJefeGestion)
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    tooltip: l10n.deleteActivityTitle,
                    onPressed: onEliminar,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            if (actividad.descripcion.isNotEmpty) ...[
              Text(actividad.descripcion),
              const SizedBox(height: 6),
            ],
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),
                const SizedBox(width: 6),
                Text(formatearFecha(actividad.fecha)),
              ],
            ),
            if (actividad.ubicacion.isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16),
                  const SizedBox(width: 6),
                  Expanded(child: Text(actividad.ubicacion)),
                ],
              ),
            ],
            const SizedBox(height: 4),
            Text(
              l10n.slotsLabel(
                actividad.inscritosActuales,
                actividad.cupoMaximo,
              ),
              style: TextStyle(
                color: actividad.cupoDisponible
                    ? Colors.green[700]
                    : Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            if (uid != null)
              StreamBuilder<InscripcionModel?>(
                stream: actividadService.obtenerInscripcion(actividad.id, uid!),
                builder: (context, snapshot) {
                  final inscripcion = snapshot.data;
                  final estaInscrito =
                      inscripcion != null &&
                      inscripcion.estado != EstadoInscripcion.cancelado;

                  if (estaInscrito) {
                    return SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: onCancelar,
                        child: Text(l10n.cancelEnrollmentButton),
                      ),
                    );
                  }

                  final hayCupo = actividad.cupoDisponible;
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: hayCupo ? onInscribirse : null,
                      child: Text(
                        hayCupo ? l10n.enrollButton : l10n.noSlotsButton,
                      ),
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
