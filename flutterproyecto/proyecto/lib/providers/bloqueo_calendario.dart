import 'package:flutter/material.dart';

class SolicitudDiaProvider extends ChangeNotifier {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  DateTime get focusedDay => _focusedDay;
  DateTime? get selectedDay => _selectedDay;

  void seleccionarDia(DateTime selectedDay, DateTime focusedDay) {
    _selectedDay = selectedDay;
    _focusedDay = focusedDay;
    notifyListeners();
  }

  void limpiarSeleccion() {
    _selectedDay = null;
    notifyListeners();
  }
}
