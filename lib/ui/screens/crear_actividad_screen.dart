import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myteleton/models/actividad_model.dart';
import 'package:myteleton/core/services/actividad_service.dart';
import 'package:myteleton/l10n/app_localizations.dart';

class CrearActividadScreen extends StatefulWidget {
  const CrearActividadScreen({super.key});

  @override
  State<CrearActividadScreen> createState() => _CrearActividadScreenState();
}

class _CrearActividadScreenState extends State<CrearActividadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _actividadService = ActividadService();

  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _ubicacionController = TextEditingController();
  final _cupoController = TextEditingController();
  final _idProgramaController = TextEditingController();

  DateTime? _fechaSeleccionada;
  bool _guardando = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _ubicacionController.dispose();
    _cupoController.dispose();
    _idProgramaController.dispose();
    super.dispose();
  }

  Future<void> _seleccionarFecha() async {
    final ahora = DateTime.now();
    final fecha = await showDatePicker(
      context: context,
      initialDate: ahora,
      firstDate: ahora,
      lastDate: DateTime(ahora.year + 2),
    );
    if (fecha == null || !mounted) return;

    final hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (hora == null) return;

    setState(() {
      _fechaSeleccionada = DateTime(
        fecha.year,
        fecha.month,
        fecha.day,
        hora.hour,
        hora.minute,
      );
    });
  }

  Future<void> _guardar() async {
    final l10n = AppLocalizations.of(context)!;

    if (!_formKey.currentState!.validate()) return;
    if (_fechaSeleccionada == null) {
      setState(() => _errorMessage = l10n.errorSelectDate);
      return;
    }

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      setState(() => _errorMessage = l10n.errorIdentifyUser);
      return;
    }

    setState(() {
      _guardando = true;
      _errorMessage = null;
    });

    try {
      final nuevaActividad = ActividadModel(
        id: '',
        idPrograma: _idProgramaController.text.trim(),
        nombre: _nombreController.text.trim(),
        descripcion: _descripcionController.text.trim(),
        fecha: _fechaSeleccionada,
        ubicacion: _ubicacionController.text.trim(),
        cupoMaximo: int.tryParse(_cupoController.text.trim()) ?? 0,
        creadoPor: uid,
      );

      await _actividadService.crearActividad(nuevaActividad);

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      setState(() {
        _errorMessage = l10n.errorCreateActivity;
      });
    } finally {
      if (mounted) {
        setState(() => _guardando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.newActivityButton)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: l10n.activityNameLabel,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? l10n.errorEnterName
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descripcionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.descriptionLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ubicacionController,
                decoration: InputDecoration(
                  labelText: l10n.locationLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _idProgramaController,
                decoration: InputDecoration(
                  labelText: l10n.programIdLabel,
                  border: const OutlineInputBorder(),
                  helperText: l10n.programIdHelper,
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? l10n.errorEnterProgram
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cupoController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.maxCapacityLabel,
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  final numero = int.tryParse(value?.trim() ?? '');
                  if (numero == null || numero <= 0) {
                    return l10n.errorEnterValidNumber;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  _fechaSeleccionada == null
                      ? l10n.selectDateTimeLabel
                      : l10n.dateTimeSelectedLabel(
                          '${_fechaSeleccionada!.day}/${_fechaSeleccionada!.month}/${_fechaSeleccionada!.year} '
                          '${_fechaSeleccionada!.hour.toString().padLeft(2, '0')}:${_fechaSeleccionada!.minute.toString().padLeft(2, '0')}',
                        ),
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: _seleccionarFecha,
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 8),
                Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
              ],
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _guardando ? null : _guardar,
                child: _guardando
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.createActivityButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
