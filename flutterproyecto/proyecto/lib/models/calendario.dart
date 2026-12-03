class Calendario {
  final int id;
  final DateTime fecha;
  final String motivo;

  Calendario({required this.id, required this.fecha, required this.motivo});

  factory Calendario.fromJson(Map<String, dynamic> json) {
    final fechaParseada = DateTime.parse(json['fecha'].toString());

    return Calendario(
      id: (json['id_calendario'] as num).toInt(),
      fecha: DateTime(
        fechaParseada.year,
        fechaParseada.month,
        fechaParseada.day,
      ),
      motivo: json['motivo']?.toString() ?? '',
    );
  }
}
