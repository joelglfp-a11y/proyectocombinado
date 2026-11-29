package proyecto.accesoadatos.proyecto.service;

import proyecto.accesoadatos.proyecto.domain.Calendario;

import java.time.LocalDate;
import java.util.Optional;
import java.util.Set;

public interface CalendarioService {

    Set<Calendario> findAll();
    Optional<Calendario> findById(long id);
    Calendario addCalendario(Calendario calendario);
    Calendario modifyCalendario(long id, Calendario newCalendario);
    void deleteCalendario(LocalDate fecha);
    Set<Calendario> buscarPorFecha(LocalDate fecha);
    Set<Calendario> buscarPorFechas(LocalDate inicio, LocalDate fin);
    Set<Calendario> addCalendarioRango(LocalDate inicio, LocalDate fin, String motivo);
    void deleteCalendarioRango(LocalDate inicio, LocalDate fin);
    }
