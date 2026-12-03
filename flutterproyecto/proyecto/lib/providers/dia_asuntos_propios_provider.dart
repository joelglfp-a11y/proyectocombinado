import 'package:flutter/material.dart';
import 'package:proyecto/models/dia_asuntos_propios.dart';

class DiaAsuntosPropiosProvider extends ChangeNotifier {
  final List<DiaAsuntosPropios> _solicitudes = [];
  bool enviando = false;

  List<DiaAsuntosPropios> get solicitudes => List.unmodifiable(_solicitudes);

  Future<void> enviar(DiaAsuntosPropios dia) async {
    enviando = true;
    notifyListeners();
    try {
      // Aquí irá el POST a la API. De momento se simula.
      await Future.delayed(const Duration(milliseconds: 600));
      _solicitudes.add(dia);
    } finally {
      enviando = false;
      notifyListeners();
    }
  }
}
