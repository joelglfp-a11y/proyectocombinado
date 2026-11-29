import 'package:flutter/material.dart';
import 'package:proyecto/pages/alert_page.dart';
import 'package:proyecto/pages/home.dart';
import 'package:proyecto/pages/input_page.dart';
import 'package:proyecto/screens/login_screen.dart';
import 'package:proyecto/screens/usuarios_screen.dart';
import 'package:proyecto/screens/info_usuario.dart';
import 'package:proyecto/screens/solicitud_dia.dart';
import 'package:proyecto/screens/splash_lottie.dart';

//import 'package:componentes/src/pages/input_page.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    '/': (BuildContext context) => HomePage(),
    'alert': (BuildContext context) => AlertPage(),
    'inputs': (BuildContext context) => InputPage(),
    'login': (BuildContext context) => LoginScreen(),
    'users': (BuildContext context) => UsuariosScreen(),
    'infoUsuario': (BuildContext context) => InfoUsuario(),
    'solicitudDia': (BuildContext context) => SolicitudDiaScreen(),
    'splash': (BuildContext context) => const SplashLottie(),
    /*'avatar': (BuildContext context) => AvatarPage(),
    'card': (BuildContext context) => CardPage(),
    'animatedContainer': (BuildContext context) => AnimatedContainerPage(),
    
    'slider': (BuildContext context) => SliderPage(),
    'list': (BuildContext context) => ListaPage(),*/
  };
}
