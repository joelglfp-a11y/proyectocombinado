class RangoBloqueo {
  final DateTime inicio;
  final DateTime fin;

  RangoBloqueo(this.inicio, this.fin);

  RangoBloqueo.dia(DateTime fecha) : inicio = fecha, fin = fecha;
}
