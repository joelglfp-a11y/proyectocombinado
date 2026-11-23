package proyecto.accesoadatos.proyecto.repository;

import proyecto.accesoadatos.proyecto.domain.GruposAlumnado;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;

import java.util.Set;

public interface GruposAlumnadoRepository extends CrudRepository<GruposAlumnado, Long> {

    Set<GruposAlumnado> findAll();

    @Query("SELECT g FROM GruposAlumnado g WHERE g.id_profesor = :idProfesor")
    Set<GruposAlumnado> buscarPorProfesor(@Param("idProfesor") long idProfesor);
}