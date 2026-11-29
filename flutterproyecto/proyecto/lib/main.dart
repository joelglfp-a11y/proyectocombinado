import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:proyecto/routes/routes.dart';
import 'package:proyecto/pages/alert_page.dart';
import 'package:proyecto/providers/bloqueo_calendario.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SolicitudDiaProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    initializeDateFormatting();
    return MaterialApp(
      title: 'Componentes APP',
      debugShowCheckedModeBanner: false,
      initialRoute: 'splash',
      routes: getApplicationRoutes(),
      onGenerateRoute: (RouteSettings settings) {
        print('Ruta llamada: ${settings.name}');
        return MaterialPageRoute(
          builder: (BuildContext context) => AlertPage(),
        );
      },
    );
  }
}
