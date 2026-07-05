import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:myteleton/models/actividad_model.dart';
import 'package:myteleton/core/services/actividad_service.dart';

class CalendarioActividades extends StatefulWidget {
  final String uid;

  const CalendarioActividades({super.key, required this.uid});

  @override
  State<CalendarioActividades> createState() => _CalendarioActividadesState();
}

class _CalendarioActividadesState extends State<CalendarioActividades> {
  final _actividadService = ActividadService();

  DateTime _diaEnfocado = DateTime.now();
  late DateTime _diaSeleccionado;

  @override
  void initState() {
    super.initState();
    _diaSeleccionado = _soloFecha(DateTime.now());
  }

  DateTime _soloFecha(DateTime fecha) =>
      DateTime(fecha.year, fecha.month, fecha.day);

  Map<DateTime, List<ActividadModel>> _agruparPorDia(
    List<ActividadModel> actividades,
  ) {
    final mapa = <DateTime, List<ActividadModel>>{};

    for (final actividad in actividades) {
      if (actividad.fecha == null) continue;
      final dia = _soloFecha(actividad.fecha!);
      mapa.putIfAbsent(dia, () => []).add(actividad);
    }

    for (final lista in mapa.values) {
      lista.sort((a, b) => a.fecha!.compareTo(b.fecha!));
    }

    return mapa;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ActividadModel>>(
      stream: _actividadService.obtenerActividadesInscrito(widget.uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'No se pudieron cargar tus actividades: ${snapshot.error}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        final actividades = snapshot.data ?? [];
        final actividadesPorDia = _agruparPorDia(actividades);
        final actividadesDelDia = actividadesPorDia[_diaSeleccionado] ?? [];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mi calendario',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 3,
              clipBehavior: Clip.hardEdge,
              child: TableCalendar<ActividadModel>(
                locale: 'es_ES',
                firstDay: DateTime.now().subtract(const Duration(days: 365)),
                lastDay: DateTime.now().add(const Duration(days: 365)),
                focusedDay: _diaEnfocado,
                selectedDayPredicate: (day) => isSameDay(_diaSeleccionado, day),
                eventLoader: (day) => actividadesPorDia[_soloFecha(day)] ?? [],
                onDaySelected: (diaSeleccionado, diaEnfocado) {
                  setState(() {
                    _diaSeleccionado = _soloFecha(diaSeleccionado);
                    _diaEnfocado = diaEnfocado;
                  });
                },
                onPageChanged: (diaEnfocado) {
                  _diaEnfocado = diaEnfocado;
                },
                calendarStyle: const CalendarStyle(
                  markerDecoration: BoxDecoration(
                    color: Colors.deepOrange,
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: Colors.blueGrey,
                    shape: BoxShape.circle,
                  ),
                ),
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Actividades del ${_diaSeleccionado.day}/${_diaSeleccionado.month}/${_diaSeleccionado.year}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (actividadesDelDia.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Text('No tienes actividades ese día.'),
              )
            else
              ...actividadesDelDia.map(
                (actividad) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.event_available),
                    title: Text(actividad.nombre),
                    subtitle: Text(
                      '${actividad.fecha!.hour.toString().padLeft(2, '0')}:'
                      '${actividad.fecha!.minute.toString().padLeft(2, '0')}'
                      '${actividad.ubicacion.isNotEmpty ? ' · ${actividad.ubicacion}' : ''}',
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
