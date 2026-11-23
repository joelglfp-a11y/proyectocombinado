package proyecto.accesoadatos.proyecto.service;

import proyecto.accesoadatos.proyecto.domain.GruposAlumnado;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;
import java.util.Set;

@Service
public class GruposAlumnadoServiceImpl implements GruposAlumnadoService {

    @Autowired
    private proyecto.accesoadatos.proyecto.repository.GruposAlumnadoRepository gruposAlumnadoRepository;

    @Override
    public Set<GruposAlumnado> findAll() {
        return gruposAlumnadoRepository.findAll();
    }

    @Override
    public Set<GruposAlumnado> buscarPorProfesor(long idProfesor) {
        return gruposAlumnadoRepository.buscarPorProfesor(idProfesor);
    }

    @Override
    public Optional<GruposAlumnado> findById(long id) {
        return gruposAlumnadoRepository.findById(id);
    }

    @Override
    public GruposAlumnado addGruposAlumnado(GruposAlumnado gruposAlumnado) {
        return gruposAlumnadoRepository.save(gruposAlumnado);
    }

    @Override
    public GruposAlumnado modifyGruposAlumnado(long id, GruposAlumnado newGruposAlumnado) {
        GruposAlumnado gruposAlumnado = gruposAlumnadoRepository.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.GruposAlumnadoNotFoundException(id));
        newGruposAlumnado.setId_gruposAlumnado(gruposAlumnado.getId_gruposAlumnado());
        return gruposAlumnadoRepository.save(newGruposAlumnado);
    }

    @Override
    public void deleteGruposAlumnado(long id) {
        gruposAlumnadoRepository.deleteById(id);
    }

}