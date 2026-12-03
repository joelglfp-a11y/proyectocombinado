import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode =
      ThemeMode.system; // modo actual (por defecto, el del móvil)
  ThemeMode get themeMode => _themeMode; // lo que lee el MaterialApp

  ThemeProvider() {
    _cargar(); // al crearse, recupera lo guardado
  }

  Future<void> _cargar() async {
    final prefs = await SharedPreferences.getInstance();
    final valor = prefs.getString('themeMode'); // "light", "dark" o null
    _themeMode = ThemeMode.values.firstWhere(
      (m) => m.name == valor,
      orElse: () => ThemeMode.system, // si no había nada guardado
    );
    notifyListeners(); // avisa a la UI para redibujar
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners(); // cambia el tema al instante
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'themeMode',
      mode.name,
    ); // lo guarda para la próxima vez
  }
}
