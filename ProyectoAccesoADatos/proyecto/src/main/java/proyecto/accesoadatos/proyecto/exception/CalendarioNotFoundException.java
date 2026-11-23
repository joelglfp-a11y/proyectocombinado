package proyecto.accesoadatos.proyecto.exception;

import java.time.LocalDate;

public class CalendarioNotFoundException extends RuntimeException {

    public CalendarioNotFoundException(long id) {
        super("Bloqueo de calendario no encontrado: " + id);
    }

    public CalendarioNotFoundException(LocalDate fecha) {
        super("Bloqueo de calendario no encontrado: " + fecha);
    }

}

