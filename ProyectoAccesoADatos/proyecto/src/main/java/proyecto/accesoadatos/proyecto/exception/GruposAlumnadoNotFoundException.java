package proyecto.accesoadatos.proyecto.exception;

public class GruposAlumnadoNotFoundException extends RuntimeException {

    public GruposAlumnadoNotFoundException(long id) {
        super("Grupo de alumnado no encontrado: " + id);
    }

}