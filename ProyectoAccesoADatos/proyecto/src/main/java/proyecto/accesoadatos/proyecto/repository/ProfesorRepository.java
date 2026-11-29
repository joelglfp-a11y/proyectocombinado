package proyecto.accesoadatos.proyecto.repository;

import org.springframework.transaction.annotation.Transactional;
import proyecto.accesoadatos.proyecto.domain.Profesor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;

import java.util.Optional;
import java.util.Set;

public interface ProfesorRepository extends CrudRepository<Profesor, Long> {

    Optional<Profesor> findByUsuario(String usuario);

    Set<Profesor> findAll();

    @Transactional
    void deleteByUsuario(String usuario);

    @Query("SELECT p FROM Profesor p WHERE p.usuario = :usuario")
    Set<Profesor> buscarPorUsuario(@Param("usuario") String usuario);

    @Query("SELECT p FROM Profesor p WHERE LOWER(p.nombre) LIKE LOWER(CONCAT('%', :nombre, '%'))")
    Set<Profesor> buscarPorNombre(@Param("nombre") String nombre);

    @Query("SELECT p FROM Profesor p WHERE LOWER(p.apellidos) LIKE LOWER(CONCAT('%', :apellidos, '%'))")
    Set<Profesor> buscarPorApellidos(@Param("apellidos") String apellidos);
}