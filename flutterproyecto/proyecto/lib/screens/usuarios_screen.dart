import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:proyecto/services/auth_service.dart';
import 'package:proyecto/widgets/app_navigation_bar.dart';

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
          Container(
            padding: const EdgeInsets.all(6.5),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, 'infoUsuario');
              },
              child: ValueListenableBuilder(
                valueListenable: AuthService.fotoPerfil,
                builder: (context, foto, _) {
                  return CircleAvatar(
                    backgroundImage: foto != null
                        ? MemoryImage(foto)
                        : const AssetImage('assets/usuario.jpg')
                              as ImageProvider,
                    radius: 25,
                  );
                },
              ),
            ),
          ),
        ],
      ),

      body: Column(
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
            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
          ),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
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
                    Navigator.pushNamed(context, 'horarioProfesor');
                  },
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.person, size: 30),
                      SizedBox(height: 5),
                      Text('Horario profesor'),
                    ],
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'horarioCurso');
                  },
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.school, size: 30),
                      SizedBox(height: 5),
                      Text('Horario curso'),
                    ],
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'diasMoscosos');
                  },
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_available, size: 30),
                      SizedBox(height: 5),
                      Text('Días moscosos'),
                    ],
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'solicitudDia');
                  },
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_circle, size: 30),
                      SizedBox(height: 5),
                      Text('Solicitar día moscoso'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: const AppNavigationBar(indiceActual: 0),
    );
  }
}
