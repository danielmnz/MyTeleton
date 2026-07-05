import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myteleton/models/actividad_model.dart';
import 'package:myteleton/core/services/actividad_service.dart';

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
    if (!_formKey.currentState!.validate()) return;
    if (_fechaSeleccionada == null) {
      setState(
        () => _errorMessage = 'Selecciona la fecha y hora de la actividad.',
      );
      return;
    }

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      setState(
        () => _errorMessage = 'No se pudo identificar al usuario actual.',
      );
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
        _errorMessage = 'No se pudo crear la actividad. Intenta de nuevo.';
      });
    } finally {
      if (mounted) {
        setState(() => _guardando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva actividad')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre de la actividad',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Ingresa un nombre'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descripcionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ubicacionController,
                decoration: const InputDecoration(
                  labelText: 'Ubicación',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _idProgramaController,
                decoration: const InputDecoration(
                  labelText: 'ID del programa',
                  border: OutlineInputBorder(),
                  helperText:
                      'Reemplázalo por un selector cuando tengas el modelo de Programa',
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Ingresa el programa'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cupoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Cupo máximo',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final numero = int.tryParse(value?.trim() ?? '');
                  if (numero == null || numero <= 0) {
                    return 'Ingresa un número mayor a 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  _fechaSeleccionada == null
                      ? 'Selecciona fecha y hora'
                      : 'Fecha: ${_fechaSeleccionada!.day}/${_fechaSeleccionada!.month}/${_fechaSeleccionada!.year} '
                            '${_fechaSeleccionada!.hour.toString().padLeft(2, '0')}:${_fechaSeleccionada!.minute.toString().padLeft(2, '0')}',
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
                    : const Text('Crear actividad'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
