package proyecto.accesoadatos.proyecto.service;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import org.springframework.security.crypto.password.PasswordEncoder;
import proyecto.accesoadatos.proyecto.domain.Profesor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Base64;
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
        Query query = manager.createNativeQuery("SELECT id_profesor,usuario,contrasenya,nombre,apellidos,dni,cp,localidad,telefono,direccion,cuerpo,especialidad,departamento,foto_perfil,foto_content_type FROM Profesor WHERE nombre = ? AND apellidos = ?", Profesor.class);
        query.setParameter(1, nombre);
        query.setParameter(2, apellidos);
        return new LinkedHashSet<Profesor>(query.getResultList());
    }

    @Override
    public Set<Profesor> buscarPorNombreOApellidos(String nombre, String apellidos) {
        Query query = manager.createNativeQuery("SELECT id_profesor,usuario,contrasenya,nombre,apellidos,dni,cp,localidad,telefono,direccion,cuerpo,especialidad,departamento,foto_perfil,foto_content_type FROM Profesor WHERE nombre = ? OR apellidos = ?", Profesor.class);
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
        profesor.setAdministrador(false); // nadie se hace admin desde el registro
        profesor.setContrasenya(passwordEncoder.encode(profesor.getContrasenya()));
        return profesorRepository.save(profesor);
    }

    @Override
    public Profesor modifyProfesor(long id, Profesor newProfesor) {
        Profesor profesor = profesorRepository.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException(id));
        newProfesor.setId_profesor(profesor.getId_profesor());
        newProfesor.setFotoPerfil(profesor.getFotoPerfil());
        newProfesor.setFotoContentType(profesor.getFotoContentType());
        newProfesor.setAdministrador(profesor.isAdministrador()); // se conserva el valor que ya tenía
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

    // decodifica el Base64 recibido y guarda los bytes en la columna foto_perfil
    @Override
    public void guardarFoto(long id, String imagenBase64, String contentType) {
        Profesor profesor = profesorRepository.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException(id));
        if (imagenBase64 == null || imagenBase64.isBlank()) {
            throw new IllegalArgumentException("Falta el campo 'imagen' con la foto en Base64");
        }

        // Si llega como data URI ("data:image/png;base64,AAAA...") se quita el prefijo
        String base64 = imagenBase64.trim();
        int coma = base64.indexOf(',');
        if (base64.startsWith("data:") && coma != -1) {
            base64 = base64.substring(coma + 1);
        }

        byte[] bytes;
        try {
            bytes = Base64.getMimeDecoder().decode(base64);
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("La imagen no es un Base64 válido");
        }
        if (bytes.length == 0) {
            throw new IllegalArgumentException("La imagen está vacía");
        }

        String tipo = (contentType == null || contentType.isBlank()) ? "image/jpeg" : contentType.trim();
        if (!tipo.startsWith("image/")) {
            throw new IllegalArgumentException("El tipo debe ser de imagen (image/jpeg, image/png...)");
        }

        profesor.setFotoPerfil(bytes);
        profesor.setFotoContentType(tipo);
        profesorRepository.save(profesor);
    }

    @Override
    public void eliminarFoto(long id) {
        Profesor profesor = profesorRepository.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.ProfesorNotFoundException(id));
        profesor.setFotoPerfil(null);
        profesor.setFotoContentType(null);
        profesorRepository.save(profesor);
    }
}