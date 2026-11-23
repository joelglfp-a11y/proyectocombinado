package proyecto.accesoadatos.proyecto.exception;

public class SesionHorarioNotFoundException extends RuntimeException {

    public SesionHorarioNotFoundException(long id) {
        super("Sesión de horario no encontrada: " + id);
    }

}