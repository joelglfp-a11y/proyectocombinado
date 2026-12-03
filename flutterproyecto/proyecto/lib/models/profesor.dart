class Profesor {
  final int id;
  final String usuario;
  final String? nombre;
  final String? apellidos;
  final String? dni;
  final String? cp;
  final String? localidad;
  final String? telefono;
  final String? direccion;
  final String? cuerpo;
  final String? especialidad;
  final String? departamento;
  final bool administrador;

  Profesor({
    required this.id,
    required this.usuario,
    this.nombre,
    this.apellidos,
    this.dni,
    this.cp,
    this.localidad,
    this.telefono,
    this.direccion,
    this.cuerpo,
    this.especialidad,
    this.departamento,
    this.administrador = false,
  });

  String get nombreCompleto =>
      [nombre, apellidos].where((e) => e != null && e.isNotEmpty).join(' ');

  // Las claves son las de la entidad Profesor de la API (id_profesor, ...).
  // La contraseña nunca viaja de vuelta (WRITE_ONLY en el servidor).
  factory Profesor.fromJson(Map<String, dynamic> json) => Profesor(
    id: (json['id_profesor'] as num).toInt(),
    usuario: json['usuario'] as String? ?? '',
    nombre: json['nombre'] as String?,
    apellidos: json['apellidos'] as String?,
    dni: json['dni'] as String?,
    cp: json['cp'] as String?,
    localidad: json['localidad'] as String?,
    telefono: json['telefono'] as String?,
    direccion: json['direccion'] as String?,
    cuerpo: json['cuerpo'] as String?,
    especialidad: json['especialidad'] as String?,
    departamento: json['departamento'] as String?,
    administrador: json['administrador'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id_profesor': id,
    'usuario': usuario,
    'nombre': nombre,
    'apellidos': apellidos,
    'dni': dni,
    'cp': cp,
    'localidad': localidad,
    'telefono': telefono,
    'direccion': direccion,
    'cuerpo': cuerpo,
    'especialidad': especialidad,
    'departamento': departamento,
    'administrador': administrador,
  };
}
