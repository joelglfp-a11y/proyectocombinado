package proyecto.accesoadatos.proyecto.service;

import proyecto.accesoadatos.proyecto.domain.Calendario;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.LinkedHashSet;
import java.util.Optional;
import java.util.Set;

@Service
public class CalendarioServiceImpl implements CalendarioService {

    @Autowired
    private proyecto.accesoadatos.proyecto.repository.CalendarioRepository calendarioRepository;

    @Override
    public Set<Calendario> findAll() {
        return calendarioRepository.findAll();
    }

    @Override
    public Set<Calendario> buscarPorFecha(LocalDate fecha) {
        return calendarioRepository.buscarPorFecha(fecha);
    }

    @Override
    public Set<Calendario> buscarPorFechas(LocalDate inicio, LocalDate fin) {
        return calendarioRepository.buscarPorFechas(inicio, fin);
    }

    @Override
    public Set<Calendario> addCalendarioRango(LocalDate inicio, LocalDate fin, String motivo) {
        LocalDate[] fechas;
        fechas = inicio.datesUntil(fin.plusDays(1)).toArray(LocalDate[]::new);

        Set<Calendario> anadidos = new LinkedHashSet<>();
        for (LocalDate fecha : fechas) {
            anadidos.add(addCalendario(new Calendario(fecha,motivo)));
        }
        return anadidos;
    }

    @Override
    public void deleteCalendarioRango(LocalDate inicio, LocalDate fin) {
        LocalDate[] fechas;
        fechas = inicio.datesUntil(fin.plusDays(1)).toArray(LocalDate[]::new);

        for (LocalDate fecha:fechas) {
            deleteCalendario(fecha);
        }
    }

    @Override
    public Optional<Calendario> findById(long id) {
        return calendarioRepository.findById(id);
    }

    @Override
    public Calendario addCalendario(Calendario calendario) {
        return calendarioRepository.save(calendario);
    }

    @Override
    public Calendario modifyCalendario(long id, Calendario newCalendario) {
        Calendario calendario = calendarioRepository.findById(id)
                .orElseThrow(() -> new proyecto.accesoadatos.proyecto.exception.CalendarioNotFoundException(id));
        newCalendario.setId_calendario(calendario.getId_calendario());
        return calendarioRepository.save(newCalendario);
    }

    @Override
    public void deleteCalendario(LocalDate fecha) {
        calendarioRepository.deleteByFecha(fecha);

    }

}
