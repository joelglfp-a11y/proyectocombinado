package proyecto.accesoadatos.proyecto.repository;

import proyecto.accesoadatos.proyecto.domain.SesionHorario;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;

import java.util.Set;

public interface SesionHorarioRepository extends CrudRepository<SesionHorario, Long> {

    Set<SesionHorario> findAll();

    @Query("SELECT s FROM SesionHorario s WHERE s.id_grupo = :idGrupo")
    Set<SesionHorario> buscarPorGrupo(@Param("idGrupo") long idGrupo);

    @Query("SELECT s FROM SesionHorario s WHERE s.id_profesor = :idProfesor")
    Set<SesionHorario> buscarPorProfesor(@Param("idProfesor") long idProfesor);

    @Query("SELECT s FROM SesionHorario s WHERE LOWER(s.dia_semana) = LOWER(:diaSemana)")
    Set<SesionHorario> buscarPorDiaSemana(@Param("diaSemana") String diaSemana);
}