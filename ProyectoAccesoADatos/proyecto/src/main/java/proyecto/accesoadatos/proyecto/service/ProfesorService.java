package proyecto.accesoadatos.proyecto.service;

import proyecto.accesoadatos.proyecto.domain.Profesor;

import java.util.Optional;
import java.util.Set;

public interface ProfesorService {



    Set<Profesor> findAll();
    Optional<Profesor> findById(long id);
    Profesor addProfesor(Profesor profesor);
    Profesor modifyProfesor(long id, Profesor newProfesor);
    void deleteProfesor(String usuario);
    Set<Profesor> buscarPorUsuario(String usuario);
    Set<Profesor> buscarPorNombre(String nombre);
    Set<Profesor> buscarPorApellidos(String apellidos);
    Set<Profesor> buscarPorNombreYApellidos(String nombre, String apellidos);
    Set<Profesor> buscarPorNombreOApellidos(String nombre, String apellidos);
    Optional<Profesor> login(String usuario, String contrasenya);
    void guardarFoto(long id, String imagenBase64, String contentType);
    void eliminarFoto(long id);
}