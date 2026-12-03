import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:proyecto/services/auth_service.dart';
import 'package:proyecto/widgets/app_navigation_bar.dart';
import 'package:proyecto/widgets/avatar_usuario.dart';
import 'package:proyecto/widgets/boton_menu.dart';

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuarios'),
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
                  TableCalendar(
                    focusedDay: DateTime.now(),
                    firstDay: DateTime(2025),
                    lastDay: DateTime(2030),
                    locale: 'es_ES',
                    calendarFormat: CalendarFormat.month,
                    headerStyle: const HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                    ),
                    calendarStyle: CalendarStyle(
                      todayDecoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        shape: BoxShape.circle,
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
