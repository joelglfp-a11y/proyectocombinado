package proyecto.accesoadatos.proyecto.service;

import proyecto.accesoadatos.proyecto.domain.SesionHorario;

import java.util.Optional;
import java.util.Set;

public interface SesionHorarioService {

    Set<SesionHorario> findAll();
    Optional<SesionHorario> findById(long id);
    SesionHorario addSesionHorario(SesionHorario sesionHorario);
    SesionHorario modifySesionHorario(long id, SesionHorario newSesionHorario);
    void deleteSesionHorario(long id);
    Set<SesionHorario> buscarPorGrupo(long idGrupo);
    Set<SesionHorario> buscarPorProfesor(long idProfesor);
    Set<SesionHorario> buscarPorDiaSemana(String diaSemana);
}