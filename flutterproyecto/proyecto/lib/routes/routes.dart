import 'package:flutter/material.dart';
import 'package:proyecto/pages/alert_page.dart';
import 'package:proyecto/pages/home.dart';
import 'package:proyecto/pages/input_page.dart';
import 'package:proyecto/screens/login_screen.dart';
import 'package:proyecto/screens/usuarios_screen.dart';
import 'package:proyecto/screens/info_usuario.dart';
import 'package:proyecto/screens/solicitud_dia.dart';
import 'package:proyecto/screens/splash_lottie.dart';
import 'package:proyecto/widgets/pantalla_pendiente.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    '/': (BuildContext context) => HomePage(),
    'alert': (BuildContext context) => AlertPage(),
    'inputs': (BuildContext context) => InputPage(),
    'login': (BuildContext context) => LoginScreen(),
    'users': (BuildContext context) => const UsuariosScreen(),
    'infoUsuario': (BuildContext context) => const InfoUsuario(),
    'solicitudDia': (BuildContext context) => const SolicitudDiaScreen(),
    'splash': (BuildContext context) => const SplashLottie(),
    'horarioProfesor': (BuildContext context) =>
        const PantallaPendiente(titulo: 'Horario profesor'),
    'horarioCurso': (BuildContext context) =>
        const PantallaPendiente(titulo: 'Horario curso'),
    'diasMoscosos': (BuildContext context) =>
        const PantallaPendiente(titulo: 'Días moscosos'),
  };
}
