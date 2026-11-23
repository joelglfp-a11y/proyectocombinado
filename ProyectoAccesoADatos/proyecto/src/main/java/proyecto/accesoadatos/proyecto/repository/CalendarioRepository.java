package proyecto.accesoadatos.proyecto.repository;

import org.springframework.transaction.annotation.Transactional;
import proyecto.accesoadatos.proyecto.domain.Calendario;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;

import java.time.LocalDate;
import java.util.Set;

public interface CalendarioRepository extends CrudRepository<Calendario, Long> {

    Set<Calendario> findAll();

    @Transactional
    void deleteByFecha(LocalDate fecha);

    @Query("SELECT c FROM Calendario c WHERE c.fecha = :fecha")
    Set<Calendario> buscarPorFecha(@Param("fecha") LocalDate fecha);

    @Query("SELECT c FROM Calendario c WHERE c.fecha BETWEEN :inicio AND :fin")
    Set<Calendario> buscarPorFechas(@Param("inicio") LocalDate inicio, @Param("fin") LocalDate fin);
}