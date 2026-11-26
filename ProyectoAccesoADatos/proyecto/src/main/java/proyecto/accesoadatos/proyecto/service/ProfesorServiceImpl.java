package proyecto.accesoadatos.proyecto.service;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import org.springframework.security.crypto.password.PasswordEncoder;
import proyecto.accesoadatos.proyecto.domain.Profesor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.LinkedHashSet;
import java.util.Optional;
import java.util.Set;

@Service
public class ProfesorServiceImpl implements ProfesorService {

    @Autowired
    private proyecto.accesoadatos.proyecto.repository.ProfesorRepository profesorRepository;

    @Autowired
    private PasswordEncoder passwordEncoder; // NUEVO

    @PersistenceContext
    private EntityManager manager;

    @Override
    public Set<Profesor> findAll() {
        return profesorRepository.findAll();
    }

    @Override
    public Set<Profesor> buscarPorUsuario(String usuario) {
        return profesorRepository.buscarPorUsuario(usuario);
    }

    @Override
    public Set<Profesor> buscarPorNombre(String nombre) {
        return profesorRepository.buscarPorNombre(nombre);
    }

    @Override
    public Set<Profesor> buscarPorApellidos(String apellidos) {
        return profesorRepository.buscarPorApellidos(apellidos);
    }

    @Override
    public Set<Profesor> buscarPorNombreYApellidos(String nombre, String apellidos) {
        Query query = manager.createNativeQuery("SELECT id_profesor,usuario,contrasenya,nombre,apellidos,dni,cp,localidad,telefono,direccion,cuerpo,especialidad,departamento FROM Profesor WHERE nombre = ? AND apellidos = ?", Profesor.class);
        query.setParameter(1, nombre);
        query.setParameter(2, apellidos);
        return new LinkedHashSet<Profesor>(query.getResultList());
    }

    @Override
    public Set<Profesor> buscarPorNombreOApellidos(String nombre, String apellidos) {
        Query query = manager.createNativeQuery("SELECT id_profesor,usuario,contrasenya,nombre,apellidos,dni,cp,localidad,telefono,direccion,cuerpo,especialidad,departamento FROM Profesor WHERE nombre = ? OR apellidos = ?", Profesor.class);
        query.setParameter(1, nombre);
        query.setParameter(2, apellidos);
        return new LinkedHashSet<Profesor>(query.getResultList());
    }

    //compara la contraseña en claro con el hash guardado
    @Override
    public Optional<Profesor> login(String usuario, String contrasenya) {
        return profesorRepository.findByUsuario(usuario)
                .filter(p -> passwordEncoder.matches(contrasenya, p.getContrasenya()));
    }


    @Override
    public Optional<Profesor> findById(long id) {
        return profesorRepository.findById(id);
    }

    // guarda el hash, no la contraseña
    @Override
    public Profesor addProfesor(Profesor profesor) {
        profesor.setContrasenya(passwordEncoder.encode(profesor.getContrasenya()));
        return profesorRepository.save(profesor);
    }

    @Override
    public Profesor modifyProfesor(long id, Profesor newProfesor) {
        Profesor profesor = profesorRepository.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException(id));
        newProfesor.setId_profesor(profesor.getId_profesor());
        if (newProfesor.getContrasenya() == null || newProfesor.getContrasenya().isBlank()) {
            // No envían contraseña: se mantiene el hash que ya había
            newProfesor.setContrasenya(profesor.getContrasenya());
        } else {
            // Envían contraseña nueva: se encripta
            newProfesor.setContrasenya(passwordEncoder.encode(newProfesor.getContrasenya()));
        }
        return profesorRepository.save(newProfesor);
    }

    @Override
    public void deleteProfesor(String usuario) {
        profesorRepository.deleteByUsuario(usuario);
    }


    public void hashearContrasenyasAntiguas() {
        for (Profesor p : profesorRepository.findAll()) {
            String pass = p.getContrasenya();
            if (pass != null && !pass.startsWith("$2")) { // aún en claro
                p.setContrasenya(passwordEncoder.encode(pass));
                profesorRepository.save(p);
            }
        }
    }
}