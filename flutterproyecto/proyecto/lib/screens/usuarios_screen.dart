import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:proyecto/widgets/app_navigation_bar.dart';

class UsuariosScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Usuarios'),
        actions: [
          Container(
            padding: EdgeInsets.all(6.5),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, 'infoUsuario');
              },
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/usuario.jpg'),
                radius: 25,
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
          ),

          SizedBox(height: 30),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              childAspectRatio: 1.8,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'horarioProfesor');
                  },
                  child: Column(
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
                  child: Column(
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
                  child: Column(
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
                  child: Column(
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
<<<<<<< HEAD
      bottomNavigationBar: const AppNavigationBar(indiceActual: 0), // home
=======
      bottomNavigationBar: const AppNavigationBar(indiceActual: 0),
>>>>>>> a2f797d60690e2375be4f2ac69c75ef00419906b
    );
  }
}
