package proyecto.accesoadatos.proyecto.exception;

public class ProfesorNotFoundException extends RuntimeException {

    public ProfesorNotFoundException(long id) {
        super("Profesor no encontrado: " + id);
    }

    public ProfesorNotFoundException(String dato) {
        super("Profesor no encontrado: " + dato);
    }

}