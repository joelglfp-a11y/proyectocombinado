import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class RangoBloqueo {
  final DateTime inicio;
  final DateTime fin;

  RangoBloqueo(this.inicio, this.fin);

  RangoBloqueo.dia(DateTime fecha) : inicio = fecha, fin = fecha;
}

class SolicitudDiaScreen extends StatefulWidget {
  @override
  State<SolicitudDiaScreen> createState() => _SolicitudDiaScreenState();
}

class _SolicitudDiaScreenState extends State<SolicitudDiaScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final List<RangoBloqueo> _bloqueos = [
    RangoBloqueo(DateTime.utc(2026, 12, 24), DateTime.utc(2027, 1, 6)), // rango
    RangoBloqueo.dia(DateTime.utc(2026, 12, 31)), // día suelto
    RangoBloqueo.dia(DateTime.utc(2027, 2, 14)), // día suelto
  ];

  bool _estaBloqueado(DateTime dia) {
    return _bloqueos.any((r) => !dia.isBefore(r.inicio) && !dia.isAfter(r.fin));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text(
            _selectedDay == null
                ? 'Elige un día'
                : 'Día elegido: ${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}',
          ),
          TableCalendar(
            focusedDay: _focusedDay,
            firstDay: DateTime(2025),
            lastDay: DateTime(2030),
            locale: 'es_ES',
            onDaySelected: (selectedDay, focusedDay) {
              //Deja pulsar dia de calendario y lo selecciona
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            selectedDayPredicate: (dia) => isSameDay(_selectedDay, dia),
            enabledDayPredicate: (dia) => !_estaBloqueado(dia),
            calendarFormat: CalendarFormat.month,
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
            ),
            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
            // estilo de los bloqueos por claude cambiar
            calendarBuilders: CalendarBuilders(
              disabledBuilder: (context, dia, focusedDay) {
                if (!_estaBloqueado(dia)) return null;
                return Container(
                  margin: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${dia.day}',
                    style: const TextStyle(
                      color: Colors.red,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 30),
        ],
      ),
    );
  }
}
