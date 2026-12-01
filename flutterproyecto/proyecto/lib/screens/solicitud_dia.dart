import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:proyecto/providers/bloqueo_calendario.dart';
import 'package:proyecto/widgets/app_navigation_bar.dart';

class SolicitudDiaScreen extends StatefulWidget {
  const SolicitudDiaScreen({super.key});

  @override
  State<SolicitudDiaScreen> createState() => _SolicitudDiaScreenState();
}

class _SolicitudDiaScreenState extends State<SolicitudDiaScreen> {
  final TextEditingController motivoController = TextEditingController();

  @override
  void dispose() {
    motivoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SolicitudDiaProvider>();
    final selectedDay = provider.selectedDay;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              const SizedBox(height: 25),

              const Text(
                'Elegir día',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 35, 16, 0),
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

              const SizedBox(height: 15),

              Text(
                selectedDay == null
                    ? 'Día elegido: Ninguno'
                    : 'Día elegido: ${selectedDay.day}/${selectedDay.month}/${selectedDay.year}',
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: TextField(
                  controller: motivoController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Motivo de la solicitud',
                    hintText: 'Escribe el motivo...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    prefixIcon: const Icon(Icons.edit),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 20,
                ),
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
        ),
      ),
      bottomNavigationBar: const AppNavigationBar(indiceActual: 1),
    );
  }
}
