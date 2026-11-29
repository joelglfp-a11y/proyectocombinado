import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:proyecto/providers/bloqueo_calendario.dart';

class SolicitudDiaScreen extends StatelessWidget {
  const SolicitudDiaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SolicitudDiaProvider>();
    final selectedDay = provider.selectedDay;

    return Scaffold(
      body: Column(
        children: [
          Text(
            selectedDay == null
                ? 'Elige un día'
                : 'Día elegido: ${selectedDay.day}/${selectedDay.month}/${selectedDay.year}',
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 0),
            child: TableCalendar(
              focusedDay: provider.focusedDay,
              firstDay: DateTime(2025),
              lastDay: DateTime(2030),
              locale: 'es_ES',
              onDaySelected: provider.seleccionarDia,
              selectedDayPredicate: (dia) =>
                  isSameDay(provider.selectedDay, dia),
              enabledDayPredicate: (dia) => !provider.estaBloqueado(dia),
              calendarFormat: CalendarFormat.month,
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
              ),
              calendarStyle: const CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
              calendarBuilders: CalendarBuilders(
                disabledBuilder: (context, dia, focusedDay) {
                  if (!provider.estaBloqueado(dia)) return null;
                  return Container(
                    margin: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${dia.day}',
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.8,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'solicitar dia');
                  },
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calendar_month_sharp, size: 30),
                      SizedBox(height: 5),
                      Text('solicitar dia'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
