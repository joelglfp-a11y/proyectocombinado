import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:proyecto/routes/routes.dart';
import 'package:proyecto/pages/alert_page.dart';
import 'package:proyecto/providers/bloqueo_calendario.dart';
import 'package:proyecto/providers/calendario_provider.dart';
import 'package:proyecto/providers/dia_asuntos_propios_provider.dart';
import 'package:proyecto/providers/theme_provider.dart';
import 'package:proyecto/theme/app_theme.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SolicitudDiaProvider()),
        ChangeNotifierProvider(create: (_) => CalendarioProvider()),
        ChangeNotifierProvider(create: (_) => DiaAsuntosPropiosProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    initializeDateFormatting();
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Componentes APP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeProvider.themeMode,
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
