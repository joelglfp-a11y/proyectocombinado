package proyecto.accesoadatos.proyecto.service;

import proyecto.accesoadatos.proyecto.domain.GruposAlumnado;

import java.util.Optional;
import java.util.Set;

public interface GruposAlumnadoService {

    Set<GruposAlumnado> findAll();
    Optional<GruposAlumnado> findById(long id);
    GruposAlumnado addGruposAlumnado(GruposAlumnado gruposAlumnado);
    GruposAlumnado modifyGruposAlumnado(long id, GruposAlumnado newGruposAlumnado);
    void deleteGruposAlumnado(long id);
    Set<GruposAlumnado> buscarPorProfesor(long idProfesor);
}