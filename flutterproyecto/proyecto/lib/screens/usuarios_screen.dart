import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:proyecto/services/auth_service.dart';
import 'package:proyecto/providers/calendario_provider.dart';
import 'package:proyecto/widgets/app_navigation_bar.dart';
import 'package:proyecto/widgets/avatar_usuario.dart';
import 'package:proyecto/widgets/boton_menu.dart';
import 'package:proyecto/widgets/estado_carga.dart';

class UsuariosScreen extends StatefulWidget {
  const UsuariosScreen({super.key});

  @override
  State<UsuariosScreen> createState() => _UsuariosScreenState();
}

class _UsuariosScreenState extends State<UsuariosScreen> {
  @override
  void initState() {
    super.initState();
    AuthService.cargarFotoPerfil();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CalendarioProvider>().cargarBloqueos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final calendario = context.watch<CalendarioProvider>();
    final colores = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestor de dias'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(6.5),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.pushNamed(context, 'infoUsuario'),
              child: ValueListenableBuilder(
                valueListenable: AuthService.fotoPerfil,
                builder: (context, foto, _) =>
                    AvatarUsuario(foto: foto, radio: 25),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                children: [
                  EstadoCarga(
                    cargando: calendario.cargando,
                    error: calendario.error,
                    onReintentar: calendario.cargarBloqueos,
                    child: TableCalendar(
                      focusedDay: DateTime.now(),
                      firstDay: DateTime(2025),
                      lastDay: DateTime(2030),
                      locale: 'es_ES',
                      startingDayOfWeek: StartingDayOfWeek.monday,
                      calendarFormat: CalendarFormat.month,
                      enabledDayPredicate: (dia) =>
                          !calendario.estaBloqueado(dia),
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
                          if (!calendario.estaBloqueado(dia)) {
                            return null;
                          }

                          return Container(
                            margin: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: colores.errorContainer,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${dia.day}',
                              style: TextStyle(color: colores.onErrorContainer),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 10,
                    ),
                    child: LayoutBuilder(
                      builder: (context, c) => GridView.count(
                        crossAxisCount: c.maxWidth > 560 ? 4 : 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 1.8,
                        children: const [
                          BotonMenu(
                            icono: Icons.person,
                            texto: 'Horario profesor',
                            ruta: 'horarioProfesor',
                          ),
                          BotonMenu(
                            icono: Icons.school,
                            texto: 'Horario curso',
                            ruta: 'horarioCurso',
                          ),
                          BotonMenu(
                            icono: Icons.event_available,
                            texto: 'Días moscosos',
                            ruta: 'diasMoscosos',
                          ),
                          BotonMenu(
                            icono: Icons.add_circle,
                            texto: 'Solicitar día moscoso',
                            ruta: 'solicitudDia',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: const AppNavigationBar(indiceActual: 0),
    );
  }
}
