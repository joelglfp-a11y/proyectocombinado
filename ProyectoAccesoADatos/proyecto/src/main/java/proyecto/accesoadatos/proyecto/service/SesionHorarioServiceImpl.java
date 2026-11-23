package proyecto.accesoadatos.proyecto.service;

import proyecto.accesoadatos.proyecto.domain.SesionHorario;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;
import java.util.Set;

@Service
public class SesionHorarioServiceImpl implements SesionHorarioService {

    @Autowired
    private proyecto.accesoadatos.proyecto.repository.SesionHorarioRepository sesionHorarioRepository;

    @Override
    public Set<SesionHorario> findAll() {
        return sesionHorarioRepository.findAll();
    }

    @Override
    public Set<SesionHorario> buscarPorGrupo(long idGrupo) {
        return sesionHorarioRepository.buscarPorGrupo(idGrupo);
    }

    @Override
    public Set<SesionHorario> buscarPorProfesor(long idProfesor) {
        return sesionHorarioRepository.buscarPorProfesor(idProfesor);
    }

    @Override
    public Set<SesionHorario> buscarPorDiaSemana(String diaSemana) {
        return sesionHorarioRepository.buscarPorDiaSemana(diaSemana);
    }

    @Override
    public Optional<SesionHorario> findById(long id) {
        return sesionHorarioRepository.findById(id);
    }

    @Override
    public SesionHorario addSesionHorario(SesionHorario sesionHorario) {
        return sesionHorarioRepository.save(sesionHorario);
    }

    @Override
    public SesionHorario modifySesionHorario(long id, SesionHorario newSesionHorario) {
        SesionHorario sesionHorario = sesionHorarioRepository.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.SesionHorarioNotFoundException(id));
        newSesionHorario.setId_sesionHorario(sesionHorario.getId_sesionHorario());
        return sesionHorarioRepository.save(newSesionHorario);
    }

    @Override
    public void deleteSesionHorario(long id) {
        sesionHorarioRepository.deleteById(id);
    }

}