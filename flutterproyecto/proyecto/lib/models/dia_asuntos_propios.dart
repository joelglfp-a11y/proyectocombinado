class DiaAsuntosPropios {
  final int? id;
  final DateTime fecha;
  final String motivo;
  final String estado; // pendiente, aprobado, rechazado

  DiaAsuntosPropios({
    this.id,
    required this.fecha,
    required this.motivo,
    this.estado = 'pendiente',
  });

  factory DiaAsuntosPropios.fromJson(Map<String, dynamic> json) =>
      DiaAsuntosPropios(
        id: (json['id'] as num?)?.toInt(),
        fecha: DateTime.parse(json['fecha'] as String),
        motivo: json['motivo'] as String? ?? '',
        estado: json['estado'] as String? ?? 'pendiente',
      );

  Map<String, dynamic> toJson() => {
    'fecha': fecha.toIso8601String().substring(0, 10),
    'motivo': motivo,
  };
}
