import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:proyecto/models/dia_asuntos_propios.dart';
import 'package:proyecto/providers/bloqueo_calendario.dart';
import 'package:proyecto/providers/calendario_provider.dart';
import 'package:proyecto/providers/dia_asuntos_propios_provider.dart';
import 'package:proyecto/widgets/app_navigation_bar.dart';
import 'package:proyecto/widgets/estado_carga.dart';

class SolicitudDiaScreen extends StatefulWidget {
  const SolicitudDiaScreen({super.key});

  @override
  State<SolicitudDiaScreen> createState() => _SolicitudDiaScreenState();
}

class _SolicitudDiaScreenState extends State<SolicitudDiaScreen> {
  final TextEditingController motivoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CalendarioProvider>().cargarBloqueos();
    });
  }

  @override
  void dispose() {
    motivoController.dispose();
    super.dispose();
  }

  void _mensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> _enviar() async {
    final seleccion = context.read<SolicitudDiaProvider>();
    final solicitudes = context.read<DiaAsuntosPropiosProvider>();
    final dia = seleccion.selectedDay;
    final motivo = motivoController.text.trim();

    if (dia == null) {
      _mensaje('Elige un día en el calendario');
      return;
    }
    if (motivo.isEmpty) {
      _mensaje('Escribe el motivo de la solicitud');
      return;
    }

    try {
      await solicitudes.enviar(DiaAsuntosPropios(fecha: dia, motivo: motivo));
      if (!mounted) return;
      motivoController.clear();
      seleccion.limpiarSeleccion();
      _mensaje('Solicitud enviada');
    } catch (e) {
      if (!mounted) return;
      _mensaje('Error al enviar: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final seleccion = context.watch<SolicitudDiaProvider>();
    final calendario = context.watch<CalendarioProvider>();
    final enviando = context.watch<DiaAsuntosPropiosProvider>().enviando;
    final colores = Theme.of(context).colorScheme;
    final selectedDay = seleccion.selectedDay;

    return Scaffold(
      appBar: AppBar(title: const Text('Solicitar día')),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.only(bottom: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    'Elegir día',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                    child: EstadoCarga(
                      cargando: calendario.cargando,
                      error: calendario.error,
                      onReintentar: calendario.cargarBloqueos,
                      child: TableCalendar(
                        focusedDay: seleccion.focusedDay,
                        firstDay: DateTime(2025),
                        lastDay: DateTime(2030),
                        locale: 'es_ES',
                        startingDayOfWeek: StartingDayOfWeek.monday,
                        onDaySelected: seleccion.seleccionarDia,
                        selectedDayPredicate: (dia) =>
                            isSameDay(seleccion.selectedDay, dia),
                        enabledDayPredicate: (dia) =>
                            !calendario.estaBloqueado(dia),
                        calendarFormat: CalendarFormat.month,
                        headerStyle: const HeaderStyle(
                          formatButtonVisible: false,
                          titleCentered: true,
                        ),
                        calendarStyle: CalendarStyle(
                          todayDecoration: BoxDecoration(
                            color: colores.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        calendarBuilders: CalendarBuilders(
                          disabledBuilder: (context, dia, focusedDay) {
                            if (!calendario.estaBloqueado(dia)) return null;
                            return Container(
                              margin: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: colores.errorContainer,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${dia.day}',
                                style: TextStyle(
                                  color: colores.onErrorContainer,
                                ),
                              ),
                            );
                          },
                        ),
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
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: enviando ? null : _enviar,
                        icon: enviando
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.send),
                        label: const Text('Solicitar día'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: const AppNavigationBar(indiceActual: 1),
    );
  }
}
